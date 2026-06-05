defmodule ExYak.HTTPFlow do
  @moduledoc """
  Client for Yaklang HTTP Flow (traffic history) APIs.

  Provides access to captured HTTP traffic, including request/response details,
  filtering, tagging, and body streaming.

  ## Examples

      # List all flows
      {:ok, resp} = ExYak.HTTPFlow.list()

      # Filter by URL
      {:ok, resp} = ExYak.HTTPFlow.list(search_url: "api.example.com")

      # Get a single flow
      {:ok, flow} = ExYak.HTTPFlow.fetch(42)

      # Stream a large response body
      {:ok, stream} = ExYak.HTTPFlow.fetch_body(42)

      # Tag a flow
      {:ok, resp} = ExYak.HTTPFlow.set_tag(id: 42, tags: ["interesting"])

      # Delete specific flows
      {:ok, resp} = ExYak.HTTPFlow.delete([1, 2, 3])

      # Delete all flows
      {:ok, resp} = ExYak.HTTPFlow.delete(:all)
  """

  alias ExYak.Generated.Ypb.Yak.Stub
  alias ExYak.Pool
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
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.HTTPFlow.list(search_url: "example.com")
  """
  @spec list(query_opts()) :: {:ok, map()} | {:error, term()}
  def list(opts \\ []) do
    req = build_query_request(opts)

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.query_http_flows(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end

  @doc """
  Gets a single HTTP flow by ID.

  ## Parameters

    - `id` — the HTTP flow ID

  ## Returns

    - `{:ok, map()}` — the flow record with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, flow} = ExYak.HTTPFlow.fetch(42)
  """
  @spec fetch(integer()) :: {:ok, map()} | {:error, term()}
  def fetch(id) when is_integer(id) do
    req = %ExYak.Generated.Ypb.GetHTTPFlowByIdRequest{Id: id}

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.get_http_flow_by_id(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end

  @doc """
  Streams the body of an HTTP flow (server streaming).

  Returns an `Enumerable` of body chunks.

  ## Parameters

    - `id` — the HTTP flow ID

  ## Returns

    - `{:ok, stream}` — `Enumerable` of body chunks
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, stream} = ExYak.HTTPFlow.fetch_body(42)
      chunks = Enum.to_list(stream)
  """
  @spec fetch_body(integer()) :: {:ok, Enumerable.t()} | {:error, term()}
  def fetch_body(id) when is_integer(id) do
    req = %ExYak.Generated.Ypb.GetHTTPFlowBodyByIdRequest{Id: id}

    Pool.checkout(fn channel ->
      with {:ok, stream} <- Stub.get_http_flow_body_by_id(channel, req) do
        {:ok, Stream.map(stream, &Response.to_snake_case/1)}
      end
    end)
  end

  @doc """
  Gets multiple HTTP flows by IDs.

  ## Parameters

    - `ids` — list of HTTP flow IDs

  ## Returns

    - `{:ok, response}` — response containing matching flows
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.HTTPFlow.list_by_ids([1, 2, 3])
  """
  @spec list_by_ids([integer()]) :: {:ok, map()} | {:error, term()}
  def list_by_ids(ids) when is_list(ids) do
    req = %ExYak.Generated.Ypb.GetHTTPFlowByIdsRequest{Ids: ids}

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.get_http_flow_by_ids(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end

  @doc """
  Sets tags for an HTTP flow.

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

      {:ok, resp} = ExYak.HTTPFlow.set_tag(id: 42, tags: ["interesting", "vuln"])
  """
  @spec set_tag(tag_opts()) :: {:ok, map()} | {:error, term()}
  def set_tag(opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.SetTagForHTTPFlowRequest{
      Id: Keyword.get(opts, :id, 0),
      Hash: Keyword.get(opts, :hash, ""),
      Tags: Keyword.get(opts, :tags, [])
    }

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.set_tag_for_http_flow(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end

  @doc """
  Deletes HTTP flows.

  ## Parameters

    - `target` — either `:all` to delete all flows, or a list of flow IDs

  ## Returns

    - `{:ok, response}` — delete response
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.HTTPFlow.delete([1, 2, 3])
      {:ok, resp} = ExYak.HTTPFlow.delete(:all)
  """
  @spec delete(:all | [integer()]) :: {:ok, map()} | {:error, term()}
  def delete(:all) do
    req = %ExYak.Generated.Ypb.DeleteHTTPFlowRequest{DeleteAll: true}

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.delete_http_flows(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end

  def delete(ids) when is_list(ids) do
    req = %ExYak.Generated.Ypb.DeleteHTTPFlowRequest{Id: ids}

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.delete_http_flows(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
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
