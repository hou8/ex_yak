defmodule ExYak.Integration.Case do
  @moduledoc """
  Shared setup for integration tests.

  Configure via environment variables:

      YAK_HOST=192.168.1.100 YAK_PORT=8087 YAK_TOKEN=xxx mix test --include integration

  Or in config/test.exs:

      config :ex_yak,
        host: "127.0.0.1",
        port: 8087,
        token: "your-token"
  """

  use ExUnit.CaseTemplate

  using do
    quote do
      @moduletag :integration
      @tag timeout: :infinity

      setup_all do
        case ExYak.Projects.fetch_current() do
          {:ok, %{id: id}} when id > 0 ->
            ExYak.Projects.set_current(id: id)

          _ ->
            ExYak.Projects.set_current(id: 1)
        end

        :ok
      end
    end
  end
end
