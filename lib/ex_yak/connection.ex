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
  """

  alias GRPC.Channel

  @type connection_opts :: [
          host: String.t(),
          port: non_neg_integer(),
          token: String.t() | nil
        ]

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

  @spec disconnect(Channel.t()) :: :ok
  def disconnect(%Channel{} = _channel) do
    :ok
  end

  defp config(key, default) do
    Application.get_env(:ex_yak, key, default)
  end
end
