defmodule ExYak.Fuzzer do
  @moduledoc """
  Client for Yaklang HTTP Fuzzer APIs.

  Provides HTTP fuzzing capabilities via server-streaming gRPC calls.
  The fuzzer sends HTTP requests with configurable parameters and streams
  back each response as it arrives.

  ## Streaming Responses

  `run/2` returns a server-streaming `Enumerable`. Use `Enum` or `Stream`
  functions to consume results:

      {:ok, stream} = ExYak.Fuzzer.run(channel, request: raw_http_request)
      results = Enum.take(stream, 10)

  ## Examples

      # Basic fuzz
      {:ok, stream} = ExYak.Fuzzer.run(channel, request: "GET / HTTP/1.1\\r\\nHost: example.com\\r\\n\\r\\n")

      # With concurrency and timeout
      {:ok, stream} = ExYak.Fuzzer.run(channel,
        request: raw_request,
        concurrency: 20,
        timeout: 30.0
      )

      # Query fuzzer history
      {:ok, resp} = ExYak.Fuzzer.list_history(channel, pagination: [page: 1, limit: 10])
  """

  alias ExYak.Generated.Ypb.Yak.Stub
  alias ExYak.Response

  @type fuzzer_opts :: [
          request: String.t(),
          concurrency: pos_integer(),
          timeout: float()
        ]

  @type query_opts :: [
          pagination: [page: pos_integer(), limit: pos_integer()]
        ]

  @doc """
  Runs the HTTP fuzzer (server streaming).

  Sends an HTTP request through the Yaklang fuzzer and streams back each response.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `opts` — keyword list of fuzzer options (see `t:fuzzer_opts/0`)

  ## Options

  | Option        | Type            | Default | Description                       |
  |---------------|-----------------|---------|-----------------------------------|
  | `:request`    | `String.t()`    | `""`    | Raw HTTP request text             |
  | `:concurrency`| `pos_integer()` | `10`    | Number of concurrent requests     |
  | `:timeout`    | `float()`       | `10.0`  | Per-request timeout in seconds    |

  ## Returns

    - `{:ok, stream}` — server stream of maps with snake_case keys
    - `{:error, reason}` — request failure

  ## FuzzerResponse fields

    - `:method` — HTTP method (`String.t()`)
    - `:status_code` — HTTP status code (`integer()`)
    - `:host` — target host (`String.t()`)
    - `:content_type` — response content type (`String.t()`)
    - `:headers` — response headers (`[ExYak.Generated.Ypb.HTTPHeader.t()]`)
    - `:response_raw` — raw response bytes (`binary()`)
    - `:body_length` — response body length (`integer()`)
    - `:duration_ms` — response duration in milliseconds (`integer()`)

  ## Examples

      raw = "GET / HTTP/1.1\\r\\nHost: example.com\\r\\n\\r\\n"
      {:ok, stream} = ExYak.Fuzzer.run(channel, request: raw, concurrent: 5)
      results = Enum.to_list(stream)
      # Enum.each(results, fn resp -> ... end)
  """
  @spec run(GRPC.Channel.t(), fuzzer_opts()) :: {:ok, Enumerable.t()} | {:error, term()}
  def run(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.FuzzerRequest{
      Request: Keyword.get(opts, :request, ""),
      Concurrent: Keyword.get(opts, :concurrency, 10),
      PerRequestTimeoutSeconds: Keyword.get(opts, :timeout, 10.0)
    }

    with {:ok, stream} <- Stub.http_fuzzer(channel, req) do
      {:ok, Stream.map(stream, &Response.to_snake_case/1)}
    end
  end

  @doc """
  Queries fuzzer task history.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `opts` — keyword list of query options (see `t:query_opts/0`)

  ## Options

  | Option       | Type                                      | Default | Description        |
  |--------------|-------------------------------------------|---------|--------------------|
  | `:pagination`| `[page: pos_integer(), limit: pos_integer()]` | `nil`  | Page number & size |

  ## Returns

    - `{:ok, map()}` — fuzzer history response with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Fuzzer.list_history(channel, pagination: [page: 1, limit: 20])
  """
  @spec list_history(GRPC.Channel.t(), query_opts()) :: {:ok, map()} | {:error, term()}
  def list_history(channel, opts \\ []) do
    req = %ExYak.Generated.Ypb.QueryHistoryHTTPFuzzerTaskExParams{
      Pagination: build_pagination(opts)
    }

    with {:ok, resp} <- Stub.query_history_http_fuzzer_task_ex(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  @doc """
  Deletes a fuzzer task by ID.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `id` — the fuzzer task ID to delete

  ## Returns

    - `{:ok, map()}` — general response with `:ok` and `:reason` keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Fuzzer.delete_history(channel, 12345)
      # => {:ok, %{ok: true, reason: ""}}
  """
  @spec delete_history(GRPC.Channel.t(), integer()) :: {:ok, map()} | {:error, term()}
  def delete_history(channel, id) when is_integer(id) do
    req = %ExYak.Generated.Ypb.DeleteHistoryHTTPFuzzerTaskRequest{Id: id}

    with {:ok, resp} <- Stub.delete_history_http_fuzzer_task(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  defp build_pagination(opts) do
    kw = Keyword.get(opts, :pagination, [])

    %ExYak.Generated.Ypb.Paging{
      Page: Keyword.get(kw, :page, 1),
      Limit: Keyword.get(kw, :limit, 50)
    }
  end
end
