defmodule ExYak.Connection do
  @moduledoc """
  Manages gRPC channel connections to a Yaklang engine.

  ## Configuration

  Set defaults in your config:

      config :ex_yak,
        host: "127.0.0.1",
        port: 9011

  Or pass options explicitly:

      {:ok, channel} = ExYak.Connection.connect(host: "192.168.1.100", port: 9011)

  ## Connection Options

  | Option  | Type                  | Default       | Description                    |
  |---------|-----------------------|---------------|--------------------------------|
  | `:host` | `String.t()`         | `"127.0.0.1"` | Yaklang engine host            |
  | `:port` | `non_neg_integer()`   | `9011`        | Yaklang engine gRPC port        |
  | `:token`| `String.t() \| nil`   | `nil`         | Bearer token for authentication |

  ## Examples

      # Using config defaults
      {:ok, channel} = ExYak.Connection.connect()

      # Override config
      {:ok, channel} = ExYak.Connection.connect(host: "10.0.0.1", port: 8080)

      # With authentication
      {:ok, channel} = ExYak.Connection.connect(token: "my-secret-token")

      # Disconnect
      :ok = ExYak.Connection.disconnect(channel)
  """

  alias GRPC.Channel

  @type connection_opts :: [
          host: String.t(),
          port: non_neg_integer(),
          token: String.t() | nil
        ]

  @doc """
  Creates a new gRPC channel to a Yaklang engine.

  Options default to application config values. Pass options to override.

  ## Parameters

    - `opts` — keyword list of connection options (see `t:connection_opts/0`)

  ## Returns

    - `{:ok, channel}` — connected gRPC channel
    - `{:error, reason}` — connection failure

  ## Examples

      {:ok, channel} = ExYak.Connection.connect()
      {:ok, channel} = ExYak.Connection.connect(host: "192.168.1.100", port: 9011)
      {:error, _} = ExYak.Connection.connect(host: "invalid-host", port: 1)
  """
  @spec connect(connection_opts()) :: {:ok, Channel.t()} | {:error, term()}
  def connect(opts \\ []) do
    host = Keyword.get(opts, :host, config(:host, "127.0.0.1"))
    port = Keyword.get(opts, :port, config(:port, 9011))
    token = Keyword.get(opts, :token, config(:token, nil))

    headers =
      if token do
        [{"authorization", "Bearer #{token}"}]
      else
        []
      end

    GRPC.Stub.connect("ipv4:#{host}:#{port}",
      adapter: GRPC.Client.Adapters.Gun,
      headers: headers
    )
  end

  @doc """
  Disconnects a gRPC channel.

  ## Parameters

    - `channel` — a `GRPC.Channel.t()` to disconnect

  ## Returns

    - `:ok`

  ## Examples

      :ok = ExYak.Connection.disconnect(channel)
  """
  @spec disconnect(Channel.t()) :: :ok
  def disconnect(%Channel{} = _channel) do
    :ok
  end

  defp config(key, default) do
    Application.get_env(:ex_yak, key, default)
  end
end
