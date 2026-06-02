defmodule ExYak.WebSocket do
  @moduledoc """
  Client for Yaklang WebSocket flow APIs.

  Query WebSocket conversation flows associated with HTTP flows
  via their websocket hash.

  ## Examples

      # List WebSocket flows for a specific websocket hash
      {:ok, resp} = ExYak.WebSocket.list_by_hash(channel, hash: "ws_abc123")
  """

  alias ExYak.Generated.Ypb.Yak.Stub
  alias ExYak.Response

  @type pagination_opts :: [page: pos_integer(), limit: pos_integer()]

  @type query_opts :: [
          hash: String.t(),
          pagination: pagination_opts()
        ]

  @doc """
  Queries WebSocket flows by HTTP flow websocket hash.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `opts` — keyword list of query options (see `t:query_opts/0`)

  ## Options

  | Option       | Type                  | Default | Description                        |
  |--------------|-----------------------|---------|------------------------------------|
  | `:hash`      | `String.t()`          | `""`    | HTTP flow websocket hash           |
  | `:pagination`| `t:pagination_opts/0` | `[page: 1, limit: 50]`  | Page & limit                       |

  ## Returns

    - `{:ok, map()}` — WebSocket flow list response with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.WebSocket.list_by_hash(channel,
        hash: "ws_abc123",
        pagination: [page: 1, limit: 50]
      )
  """
  @spec list_by_hash(GRPC.Channel.t(), query_opts()) :: {:ok, map()} | {:error, term()}
  def list_by_hash(channel, opts) when is_list(opts) do
    req =
      %ExYak.Generated.Ypb.QueryWebsocketFlowByHTTPFlowWebsocketHashRequest{
        WebsocketRequestHash: Keyword.get(opts, :hash, ""),
        Pagination: build_pagination(opts)
      }

    with {:ok, resp} <- Stub.query_websocket_flow_by_http_flow_websocket_hash(channel, req) do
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
