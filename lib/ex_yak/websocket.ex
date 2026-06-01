defmodule ExYak.WebSocket do
  @moduledoc """
  Client for Yaklang WebSocket flow APIs.
  """

  alias ExYak.Generated.Ypb.Yak.Stub

  @doc "Query WebSocket flows by HTTP flow websocket hash."
  @spec list_by_hash(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def list_by_hash(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.QueryWebsocketFlowByHTTPFlowWebsocketHashRequest{
      WebsocketRequestHash: Keyword.get(opts, :hash, ""),
      Pagination: build_pagination(opts)
    }

    Stub.query_websocket_flow_by_http_flow_websocket_hash(channel, req)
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
