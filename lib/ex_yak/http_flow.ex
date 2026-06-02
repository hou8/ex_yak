defmodule ExYak.HTTPFlow do
  @moduledoc """
  Client for Yaklang HTTP Flow (traffic history) APIs.

  Provides access to captured HTTP traffic, including request/response details,
  filtering, tagging, and body streaming.

  ## Examples

      # List all flows
      {:ok, resp} = ExYak.HTTPFlow.list(channel)

      # Filter by URL
      {:ok, resp} = ExYak.HTTPFlow.list(channel, search_url: "api.example.com")

      # Get a single flow
      {:ok, flow} = ExYak.HTTPFlow.fetch(channel, 42)
      # => {:ok, %{url: "https://...", method: "GET", ...}}

      # Stream a large response body
      {:ok, stream} = ExYak.HTTPFlow.fetch_body(channel, 42)

      # Tag a flow
      {:ok, resp} = ExYak.HTTPFlow.set_tag(channel, id: 42, tags: ["interesting"])

      # Delete specific flows
      {:ok, resp} = ExYak.HTTPFlow.delete(channel, [1, 2, 3])

      # Delete all flows
      {:ok, resp} = ExYak.HTTPFlow.delete(channel, :all)
  """

  alias ExYak.Generated.Ypb.Yak.Stub
  alias ExYak.Response

  @type query_opts :: [
          pagination: pagination_opts(),
          search_url: String.t(),
          methods: String.t(),
          status_code: String.t(),
          keyword: String.t(),
          content_type: String.t(),
          full: boolean(),
          only_websocket: boolean()
        ]

  @type pagination_opts :: [page: pos_integer(), limit: pos_integer()]

  @type tag_opts :: [
          id: non_neg_integer(),
          hash: String.t(),
          tags: [String.t()]
        ]

  @doc """
  Queries HTTP flows with optional filters.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `opts` — keyword list of filter options (see `t:query_opts/0`)

  ## Options

  | Option            | Type              | Default | Description                          |
  |-------------------|-------------------|---------|--------------------------------------|
  | `:pagination`     | `t:pagination_opts/0` | `[page: 1, limit: 50]` | Page & limit (e.g. `[page: 1, limit: 50]`) |
  | `:search_url`     | `String.t()`      | `""`    | Filter by URL substring               |
  | `:methods`        | `String.t()`      | `""`    | Filter by HTTP methods (e.g. `"GET,POST"`) |
  | `:status_code`    | `String.t()`      | `""`    | Filter by status code (e.g. `"200"`, `"4xx"`) |
  | `:keyword`        | `String.t()`      | `""`    | Search keyword in request/response    |
  | `:content_type`   | `String.t()`      | `""`    | Filter by Content-Type                |
  | `:full`           | `boolean()`       | `false` | Include full request/response body     |
  | `:only_websocket` | `boolean()`       | `false` | Only return WebSocket flows            |

  ## Returns

    - `{:ok, %{pagination: map(), data: [map()], total: integer()}}` — paginated flow results
      - `:pagination` — paging metadata (`%{page: integer(), limit: integer()}`)
      - `:data` — list of flow maps with snake_case keys
      - `:total` — total matching flows (`integer()`)
    - `{:error, reason}` — request failure

  ## HTTPFlow key fields

  | Field           | Type       | Description                  |
  |-----------------|------------|------------------------------|
  | `:id`           | `integer()` | Flow ID                      |
  | `:hash`         | `String.t()` | Unique hash                 |
  | `:url`          | `String.t()` | Request URL                |
  | `:method`       | `String.t()` | HTTP method                |
  | `:status_code`  | `integer()` | HTTP status code            |
  | `:content_type` | `String.t()` | Response Content-Type       |
  | `:is_https`     | `boolean()` | Whether HTTPS               |
  | `:host`         | `String.t()` | Target host                 |
  | `:request`      | `binary()`  | Raw request bytes           |
  | `:response`     | `binary()`  | Raw response bytes          |
  | `:tags`         | `String.t()` | Comma-separated tags        |
  | `:created_at`   | `integer()` | Unix timestamp              |

  ## Examples

      {:ok, resp} = ExYak.HTTPFlow.list(channel, search_url: "example.com")
      Enum.each(resp.data, fn flow ->
        # flow[:method] => "GET"
        # flow[:url] => "https://example.com/api"
        # flow[:status_code] => 200
      end)
  """
  @spec list(GRPC.Channel.t(), query_opts()) :: {:ok, map()} | {:error, term()}
  def list(channel, opts \\ []) do
    req = build_query_request(opts)

    with {:ok, resp} <- Stub.query_http_flows(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  @doc """
  Gets a single HTTP flow by ID.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `id` — the HTTP flow ID

  ## Returns

    - `{:ok, map()}` — the flow record with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, flow} = ExYak.HTTPFlow.fetch(channel, 42)
      # flow[:url] => "https://example.com/page"
      # flow[:method] => "GET"
  """
  @spec fetch(GRPC.Channel.t(), integer()) :: {:ok, map()} | {:error, term()}
  def fetch(channel, id) when is_integer(id) do
    req = %ExYak.Generated.Ypb.GetHTTPFlowByIdRequest{Id: id}

    with {:ok, resp} <- Stub.get_http_flow_by_id(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  @doc """
  Streams the body of an HTTP flow (server streaming).

  Returns an `Enumerable` of body chunks. Use `Enum` or `Stream` functions
  to consume.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `id` — the HTTP flow ID

  ## Returns

    - `{:ok, stream}` — `Enumerable` of body chunks
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, stream} = ExYak.HTTPFlow.fetch_body(channel, 42)
      chunks = Enum.to_list(stream)
  """
  @spec fetch_body(GRPC.Channel.t(), integer()) :: {:ok, Enumerable.t()} | {:error, term()}
  def fetch_body(channel, id) when is_integer(id) do
    req = %ExYak.Generated.Ypb.GetHTTPFlowBodyByIdRequest{Id: id}

    with {:ok, stream} <- Stub.get_http_flow_body_by_id(channel, req) do
      {:ok, Stream.map(stream, &Response.to_snake_case/1)}
    end
  end

  @doc """
  Gets multiple HTTP flows by IDs.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `ids` — list of HTTP flow IDs

  ## Returns

    - `{:ok, response}` — response containing matching flows
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.HTTPFlow.list_by_ids(channel, [1, 2, 3])
  """
  @spec list_by_ids(GRPC.Channel.t(), [integer()]) :: {:ok, map()} | {:error, term()}
  def list_by_ids(channel, ids) when is_list(ids) do
    req = %ExYak.Generated.Ypb.GetHTTPFlowByIdsRequest{Ids: ids}

    with {:ok, resp} <- Stub.get_http_flow_by_ids(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  @doc """
  Sets tags for an HTTP flow.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `opts` — keyword list of tag options (see `t:tag_opts/0`)

  ## Options

  | Option  | Type         | Default | Description          |
  |---------|--------------|---------|----------------------|
  | `:id`   | `non_neg_integer()` | `0` | Flow ID            |
  | `:hash` | `String.t()` | `""`   | Flow hash (alternative to id) |
  | `:tags` | `[String.t()]` | `[]`  | Tags to set          |

  ## Returns

    - `{:ok, %{ok: boolean(), reason: String.t()}}` — general response
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.HTTPFlow.set_tag(channel, id: 42, tags: ["interesting", "vuln"])
      # => {:ok, %{ok: true, reason: ""}}
  """
  @spec set_tag(GRPC.Channel.t(), tag_opts()) :: {:ok, map()} | {:error, term()}
  def set_tag(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.SetTagForHTTPFlowRequest{
      Id: Keyword.get(opts, :id, 0),
      Hash: Keyword.get(opts, :hash, ""),
      Tags: Keyword.get(opts, :tags, [])
    }

    with {:ok, resp} <- Stub.set_tag_for_http_flow(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  @doc """
  Deletes HTTP flows.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `target` — either `:all` to delete all flows, or a list of flow IDs

  ## Returns

    - `{:ok, response}` — delete response
    - `{:error, reason}` — request failure

  ## Examples

      # Delete specific flows
      {:ok, resp} = ExYak.HTTPFlow.delete(channel, [1, 2, 3])

      # Delete all flows
      {:ok, resp} = ExYak.HTTPFlow.delete(channel, :all)
  """
  @spec delete(GRPC.Channel.t(), :all | [integer()]) :: {:ok, map()} | {:error, term()}
  def delete(channel, :all) do
    req = %ExYak.Generated.Ypb.DeleteHTTPFlowRequest{DeleteAll: true}

    with {:ok, resp} <- Stub.delete_http_flows(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  def delete(channel, ids) when is_list(ids) do
    req = %ExYak.Generated.Ypb.DeleteHTTPFlowRequest{Id: ids}

    with {:ok, resp} <- Stub.delete_http_flows(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  defp build_query_request(opts) do
    pagination = build_pagination(opts)

    %ExYak.Generated.Ypb.QueryHTTPFlowRequest{
      Pagination: pagination,
      SearchURL: Keyword.get(opts, :search_url, ""),
      Methods: Keyword.get(opts, :methods, ""),
      StatusCode: Keyword.get(opts, :status_code, ""),
      Keyword: Keyword.get(opts, :keyword, ""),
      SearchContentType: Keyword.get(opts, :content_type, ""),
      Full: Keyword.get(opts, :full, false),
      OnlyWebsocket: Keyword.get(opts, :only_websocket, false)
    }
  end

  defp build_pagination(opts) do
    kw = Keyword.get(opts, :pagination, [])

    %ExYak.Generated.Ypb.Paging{
      Page: Keyword.get(kw, :page, 1),
      Limit: Keyword.get(kw, :limit, 50)
    }
  end
end
