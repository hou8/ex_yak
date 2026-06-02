defmodule ExYak.Plugins do
  @moduledoc """
  Client for Yaklang Plugins/Scripts APIs.

  Manage Yaklang scripts (plugins): debug/execute them, query installed scripts,
  set groups, and download from the online plugin registry.

  ## Examples

      # Debug a plugin with parameters
      {:ok, stream} = ExYak.Plugins.debug(channel,
        code: "println('hello from yak')",
        type: "yak",
        params: [{"target", "https://example.com"}]
      )

      # List installed scripts
      {:ok, resp} = ExYak.Plugins.list(channel, type: "mitm")

      # Set the current script group
      {:ok, resp} = ExYak.Plugins.set_group(channel, "my-group")

      # Download a plugin by UUID
      {:ok, resp} = ExYak.Plugins.download_by_uuid(channel, "a1b2c3d4-e5f6-7890-abcd-ef1234567890")
  """

  alias ExYak.Generated.Ypb.Yak.Stub
  alias ExYak.Response

  @type debug_opts :: [
          code: String.t(),
          type: String.t(),
          params: [{term(), term()}]
        ]

  @type query_opts :: [
          pagination: [page: pos_integer(), limit: pos_integer()],
          keyword: String.t(),
          type: String.t(),
          tags: [String.t()]
        ]

  @doc """
  Debugs a plugin (server streaming).

  Executes a Yaklang script and streams back `ExYak.Generated.Ypb.ExecResult` chunks.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `opts` — keyword list of debug options (see `t:debug_opts/0`)

  ## Options

  | Option   | Type                   | Default | Description                          |
  |----------|------------------------|---------|--------------------------------------|
  | `:code`  | `String.t()`           | `""`    | Yaklang script code to execute       |
  | `:type`  | `String.t()`           | `"yak"` | Plugin type (e.g. `"yak"`, `"mitm"`)|
  | `:params`| `[{term(), term()}]`  | `[]`    | Key-value execution parameters       |

  ## Returns

    - `{:ok, stream}` — server stream of maps with snake_case keys

  ## ExecResult fields

  | Field          | Type       | Description                      |
  |----------------|------------|----------------------------------|
  | `:hash`        | `String.t()`| Execution hash                  |
  | `:output_json` | `String.t()`| JSON-formatted output           |
  | `:raw`         | `binary()`  | Raw output bytes                |
  | `:is_message`  | `boolean()`| Whether this is a message event  |
  | `:message`     | `binary()`  | Message content                 |
  | `:id`          | `integer()` | Execution ID                   |
  | `:progress`    | `float()`  | Execution progress 0.0–1.0      |
  | `:plugin_name` | `String.t()`| Name of the executing plugin     |

  ## Examples

      {:ok, stream} = ExYak.Plugins.debug(channel,
        code: "mirror.NewMirror(`https://example.com`).Active()\\n",
        type: "yak",
        params: [{"domain", "example.com"}]
      )
      results = Enum.to_list(stream)
      # Enum.each(results, fn result -> ... end)
  """
  @spec debug(GRPC.Channel.t(), debug_opts()) :: {:ok, Enumerable.t()} | {:error, term()}
  def debug(channel, opts) when is_list(opts) do
    exec_params =
      Enum.map(Keyword.get(opts, :params, []), fn {k, v} ->
        %ExYak.Generated.Ypb.KVPair{Key: to_string(k), Value: to_string(v)}
      end)

    req = %ExYak.Generated.Ypb.DebugPluginRequest{
      Code: Keyword.get(opts, :code, ""),
      PluginType: Keyword.get(opts, :type, "yak"),
      ExecParams: exec_params
    }

    with {:ok, stream} <- Stub.debug_plugin(channel, req) do
      {:ok, Stream.map(stream, &Response.to_snake_case/1)}
    end
  end

  @doc """
  Queries installed Yaklang scripts with optional filters.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `opts` — keyword list of query options (see `t:query_opts/0`)

  ## Options

  | Option       | Type                                      | Default | Description            |
  |--------------|-------------------------------------------|---------|------------------------|
  | `:pagination` | `[page: pos_integer(), limit: pos_integer()]` | `[page: 1, limit: 50]`  | Page & limit            |
  | `:keyword`   | `String.t()`                              | `""`   | Search keyword          |
  | `:type`      | `String.t()`                              | `""`   | Script type filter      |
  | `:tags`      | `[String.t()]`                            | `[]`   | Tag filter              |

  ## Returns

    - `{:ok, map()}` — response with snake_case keys, containing script records

  ## YakScript key fields

  | Field          | Type       | Description                   |
  |----------------|------------|-------------------------------|
  | `:id`          | `integer()` | Script ID                    |
  | `:script_name` | `String.t()`| Script name                  |
  | `:type`        | `String.t()`| Script type (e.g. "yak", "mitm") |
  | `:content`     | `String.t()`| Script source code            |
  | `:help`        | `String.t()`| Help text                     |
  | `:author`      | `String.t()`| Author name                   |
  | `:tags`        | `String.t()`| Tags                         |
  | `:online_id`   | `integer()` | Online registry ID            |
  | `:uuid`        | `String.t()`| Unique identifier             |
  | `:created_at`  | `integer()` | Unix timestamp                |

  ## Examples

      {:ok, resp} = ExYak.Plugins.list(channel, type: "yak", keyword: "xss")
  """
  @spec list(GRPC.Channel.t(), query_opts()) :: {:ok, map()} | {:error, term()}
  def list(channel, opts \\ []) do
    pagination = build_pagination(opts)

    req = %ExYak.Generated.Ypb.QueryYakScriptRequest{
      Pagination: pagination,
      Keyword: Keyword.get(opts, :keyword, ""),
      Type: Keyword.get(opts, :type, ""),
      Tag: Keyword.get(opts, :tags, [])
    }

    with {:ok, resp} <- Stub.query_yak_script(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  @doc """
  Sets the current script group name.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `group_name` — the group name to set

  ## Returns

    - `{:ok, map()}` — general response with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Plugins.set_group(channel, "pentest-scripts")
  """
  @spec set_group(GRPC.Channel.t(), String.t()) :: {:ok, map()} | {:error, term()}
  def set_group(channel, group_name) when is_binary(group_name) do
    req = %ExYak.Generated.Ypb.SetGroupRequest{GroupName: group_name}

    with {:ok, resp} <- Stub.set_group(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  @doc """
  Downloads an online plugin by its UUID.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `uuid` — the plugin UUID from the online registry

  ## Returns

    - `{:ok, map()}` — download response with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Plugins.download_by_uuid(channel, "a1b2c3d4-e5f6-7890-abcd-ef1234567890")
  """
  @spec download_by_uuid(GRPC.Channel.t(), String.t()) :: {:ok, map()} | {:error, term()}
  def download_by_uuid(channel, uuid) when is_binary(uuid) do
    req = %ExYak.Generated.Ypb.DownloadOnlinePluginByUUIDRequest{UUID: uuid}

    with {:ok, resp} <- Stub.download_online_plugin_by_uuid(channel, req) do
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
