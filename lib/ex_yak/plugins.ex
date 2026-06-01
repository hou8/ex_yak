defmodule ExYak.Plugins do
  @moduledoc """
  Client for Yaklang Plugins/Scripts APIs.
  """

  alias ExYak.Generated.Ypb.Yak.Stub

  @doc "Debug a plugin (server streaming). Returns {:ok, stream} of ExecResult."
  @spec debug(GRPC.Channel.t(), keyword()) :: {:ok, Enumerable.t()} | {:error, term()}
  def debug(channel, opts) when is_list(opts) do
    exec_params =
      Enum.map(Keyword.get(opts, :params, []), fn {k, v} ->
        %ExYak.Generated.Ypb.KVPair{Key: to_string(k), Value: to_string(v)}
      end)

    req = %ExYak.Generated.Ypb.DebugPluginRequest{
      Code: Keyword.get(opts, :code, ""),
      PluginType: Keyword.get(opts, :type, ""),
      ExecParams: exec_params
    }

    Stub.debug_plugin(channel, req)
  end

  @doc "Query yak scripts with optional filters."
  @spec list(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def list(channel, opts \\ []) do
    pagination =
      if kw = Keyword.get(opts, :pagination) do
        %ExYak.Generated.Ypb.Paging{
          Page: Keyword.get(kw, :page, 1),
          Limit: Keyword.get(kw, :limit, 50)
        }
      end

    req = %ExYak.Generated.Ypb.QueryYakScriptRequest{
      Pagination: pagination,
      Keyword: Keyword.get(opts, :keyword, ""),
      Type: Keyword.get(opts, :type, ""),
      Tag: Keyword.get(opts, :tags, [])
    }

    Stub.query_yak_script(channel, req)
  end

  @doc "Set group name."
  @spec set_group(GRPC.Channel.t(), String.t()) :: {:ok, struct()} | {:error, term()}
  def set_group(channel, group_name) when is_binary(group_name) do
    req = %ExYak.Generated.Ypb.SetGroupRequest{GroupName: group_name}

    Stub.set_group(channel, req)
  end

  @doc "Download an online plugin by UUID."
  @spec download_by_uuid(GRPC.Channel.t(), String.t()) :: {:ok, struct()} | {:error, term()}
  def download_by_uuid(channel, uuid) when is_binary(uuid) do
    req = %ExYak.Generated.Ypb.DownloadOnlinePluginByUUIDRequest{UUID: uuid}

    Stub.download_online_plugin_by_uuid(channel, req)
  end
end
