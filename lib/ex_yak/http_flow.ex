defmodule ExYak.HTTPFlow do
  @moduledoc """
  Client for Yaklang HTTP Flow (traffic history) APIs.
  """

  alias ExYak.Generated.Ypb.Yak.Stub

  @doc "Query HTTP flows with optional filters."
  @spec list(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def list(channel, opts \\ []) do
    req = build_query_request(opts)

    Stub.query_http_flows(channel, req)
  end

  @doc "Get a single HTTP flow by ID."
  @spec fetch(GRPC.Channel.t(), integer()) :: {:ok, struct()} | {:error, term()}
  def fetch(channel, id) when is_integer(id) do
    req = %ExYak.Generated.Ypb.GetHTTPFlowByIdRequest{Id: id}

    Stub.get_http_flow_by_id(channel, req)
  end

  @doc "Stream the body of an HTTP flow (server streaming). Returns {:ok, stream}."
  @spec fetch_body(GRPC.Channel.t(), integer()) :: {:ok, Enumerable.t()} | {:error, term()}
  def fetch_body(channel, id) when is_integer(id) do
    req = %ExYak.Generated.Ypb.GetHTTPFlowBodyByIdRequest{Id: id}

    Stub.get_http_flow_body_by_id(channel, req)
  end

  @doc "Get multiple HTTP flows by IDs."
  @spec list_by_ids(GRPC.Channel.t(), [integer()]) :: {:ok, struct()} | {:error, term()}
  def list_by_ids(channel, ids) when is_list(ids) do
    req = %ExYak.Generated.Ypb.GetHTTPFlowByIdsRequest{Ids: ids}

    Stub.get_http_flow_by_ids(channel, req)
  end

  @doc "Set tags for an HTTP flow."
  @spec set_tag(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def set_tag(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.SetTagForHTTPFlowRequest{
      Id: Keyword.get(opts, :id, 0),
      Hash: Keyword.get(opts, :hash, ""),
      Tags: Keyword.get(opts, :tags, [])
    }

    Stub.set_tag_for_http_flow(channel, req)
  end

  @doc "Delete HTTP flows. Pass `:all` to delete all, or a list of IDs."
  @spec delete(GRPC.Channel.t(), :all | [integer()]) :: {:ok, struct()} | {:error, term()}
  def delete(channel, :all) do
    req = %ExYak.Generated.Ypb.DeleteHTTPFlowRequest{DeleteAll: true}

    Stub.delete_http_flows(channel, req)
  end

  def delete(channel, ids) when is_list(ids) do
    req = %ExYak.Generated.Ypb.DeleteHTTPFlowRequest{Id: ids}

    Stub.delete_http_flows(channel, req)
  end

  defp build_query_request(opts) do
    pagination =
      if kw = Keyword.get(opts, :pagination) do
        %ExYak.Generated.Ypb.Paging{
          Page: Keyword.get(kw, :page, 1),
          Limit: Keyword.get(kw, :limit, 50)
        }
      end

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
end
