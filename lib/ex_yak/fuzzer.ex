defmodule ExYak.Fuzzer do
  @moduledoc """
  Client for Yaklang HTTP Fuzzer APIs.
  """

  alias ExYak.Generated.Ypb.Yak.Stub

  @doc "Run HTTP fuzzer (server streaming). Returns {:ok, stream} of FuzzerResponse."
  @spec run(GRPC.Channel.t(), keyword()) :: {:ok, Enumerable.t()} | {:error, term()}
  def run(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.FuzzerRequest{
      Request: Keyword.get(opts, :request, ""),
      Concurrent: Keyword.get(opts, :concurrency, 10),
      PerRequestTimeoutSeconds: Keyword.get(opts, :timeout, 10.0)
    }

    Stub.http_fuzzer(channel, req)
  end

  @doc "Query fuzzer task history."
  @spec list_history(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def list_history(channel, opts \\ []) do
    req = %ExYak.Generated.Ypb.QueryHistoryHTTPFuzzerTaskExParams{
      Pagination: build_pagination(opts)
    }

    Stub.query_history_http_fuzzer_task_ex(channel, req)
  end

  @doc "Delete a fuzzer task by ID."
  @spec delete_history(GRPC.Channel.t(), integer()) :: {:ok, struct()} | {:error, term()}
  def delete_history(channel, id) when is_integer(id) do
    req = %ExYak.Generated.Ypb.DeleteHistoryHTTPFuzzerTaskRequest{Id: id}

    Stub.delete_history_http_fuzzer_task(channel, req)
  end

  defp build_pagination(opts) do
    if kw = Keyword.get(opts, :pagination) do
      %ExYak.Generated.Ypb.Paging{
        Page: Keyword.get(kw, :page, 1),
        Limit: Keyword.get(kw, :limit, 50)
      }
    end
  end
end
