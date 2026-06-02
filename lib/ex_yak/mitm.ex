defmodule ExYak.MITM do
  @moduledoc """
  Client for Yaklang MITM/Tamper Rules APIs.

  Manage content replacer rules used during MITM (Man-in-the-Middle) proxying.
  Rules can be queried, fetched, and set to modify HTTP traffic in transit.

  ## Examples

      # List all replacer rules
      {:ok, resp} = ExYak.MITM.list_replacer_rules(channel)

      # Search replacer rules
      {:ok, resp} = ExYak.MITM.list_replacer_rules(channel, keyword: "header")

      # Get current active rules
      {:ok, rules} = ExYak.MITM.fetch_current_rules(channel)

      # Set new active rules (pass the original struct from fetch_current_rules)
      {:ok, resp} = ExYak.MITM.put_current_rules(channel, rules)
  """

  alias ExYak.Generated.Ypb.Yak.Stub
  alias ExYak.Response

  @type query_opts :: [
          keyword: String.t()
        ]

  @doc """
  Queries MITM replacer rules with optional keyword filter.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `opts` — keyword list of query options (see `t:query_opts/0`)

  ## Options

  | Option    | Type         | Default | Description                |
  |-----------|--------------|---------|----------------------------|
  | `:keyword`| `String.t()` | `""`   | Filter rules by keyword     |

  ## Returns

    - `{:ok, map()}` — replacer rules response with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.MITM.list_replacer_rules(channel, keyword: "host")
  """
  @spec list_replacer_rules(GRPC.Channel.t(), query_opts()) :: {:ok, map()} | {:error, term()}
  def list_replacer_rules(channel, opts \\ []) do
    req = %ExYak.Generated.Ypb.QueryMITMReplacerRulesRequest{
      KeyWord: Keyword.get(opts, :keyword, "")
    }

    with {:ok, resp} <- Stub.query_mitm_replacer_rules(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  @doc """
  Gets the current active MITM content replacer rules.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`

  ## Returns

    - `{:ok, map()}` — current replacer rules with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, rules} = ExYak.MITM.fetch_current_rules(channel)
  """
  @spec fetch_current_rules(GRPC.Channel.t()) :: {:ok, map()} | {:error, term()}
  def fetch_current_rules(channel) do
    with {:ok, resp} <- Stub.get_current_rules(channel, %ExYak.Generated.Ypb.Empty{}) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  @doc """
  Sets the current MITM content replacer rules.

  Pass a rules struct (typically obtained from `fetch_current_rules/1` and modified)
  to update the active replacer rules.

  Accepts either a raw protobuf struct or a map (which will be converted back
  to a protobuf struct automatically).

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `rules` — a protobuf struct or a map with snake_case keys

  ## Returns

    - `{:ok, map()}` — general response with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, current} = ExYak.MITM.fetch_current_rules(channel)
      {:ok, resp} = ExYak.MITM.put_current_rules(channel, current)
  """
  @spec put_current_rules(GRPC.Channel.t(), struct() | map()) :: {:ok, map()} | {:error, term()}
  def put_current_rules(channel, %{__struct__: _} = rules) do
    with {:ok, resp} <- Stub.set_current_rules(channel, rules) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  def put_current_rules(channel, %{} = rules) do
    rules
    |> map_to_struct(ExYak.Generated.Ypb.MITMContentReplacers)
    |> then(fn struct ->
      with {:ok, resp} <- Stub.set_current_rules(channel, struct) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end

  defp map_to_struct(map, struct_module) do
    defaults = struct(struct_module)
    proto_fields = Map.keys(defaults) -- [:__struct__, :__pb_extensions__]

    values =
      Enum.map(proto_fields, fn k ->
        snake = k |> Atom.to_string() |> Macro.underscore() |> String.to_atom()
        Map.get(map, snake) || Map.get(map, k) || Map.get(defaults, k)
      end)

    struct!(struct_module, Enum.zip(proto_fields, values))
  end
end
