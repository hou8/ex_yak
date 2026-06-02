defmodule ExYak.Integration.Case do
  @moduledoc """
  Shared setup for integration tests.

  Configure via mix test flags or environment variables:

      mix test --include integration
      YAK_HOST=192.168.1.100 YAK_PORT=9011 YAK_TOKEN=xxx mix test --include integration

  Or in config/test.exs:

      config :ex_yak, :integration,
        host: "127.0.0.1",
        port: 9011,
        token: "your-token"
  """

  use ExUnit.CaseTemplate

  using do
    quote do
      import ExYak.Integration.Case
      @moduletag :integration
      @tag timeout: :infinity

      setup_all do
        opts = ExYak.Integration.Case.config()
        {:ok, channel} = ExYak.Connection.connect(opts)

        case ExYak.Projects.fetch_current(channel) do
          {:ok, %{id: id}} when id > 0 ->
            ExYak.Projects.set_current(channel, id: id)

          _ ->
            ExYak.Projects.set_current(channel, id: 1)
        end

        {:ok, channel: channel}
      end
    end
  end

  def config do
    [
      host: get_env(:host, "YAK_HOST", "127.0.0.1"),
      port: get_env(:port, "YAK_PORT", "9011") |> to_int(),
      token: get_env(:token, "YAK_TOKEN", "YhTUvTgUNeQOcvhs")
    ]
  end

  defp get_env(key, env_var, default) do
    case System.get_env(env_var) do
      nil ->
        Application.get_env(:ex_yak, :integration, [])
        |> Keyword.get(key, default)

      val ->
        val
    end
  end

  defp to_int(val) when is_integer(val), do: val
  defp to_int(val) when is_binary(val), do: String.to_integer(val)
end
