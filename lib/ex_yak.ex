defmodule ExYak do
  @moduledoc """
  Yaklang gRPC Elixir client library.

  Connect to a Yaklang engine and interact with its gRPC APIs:

      {:ok, channel} = ExYak.connect()
      {:ok, flows} = ExYak.HTTPFlow.list(channel)

  Configuration (config/config.exs):

      config :ex_yak,
        host: "127.0.0.1",
        port: 9011
  """

  alias ExYak.Connection

  @doc """
  Creates a new gRPC channel to a Yaklang engine.
  See `ExYak.Connection.connect/1` for options.
  """
  @spec connect(Connection.connection_opts()) :: {:ok, GRPC.Channel.t()} | {:error, term()}
  defdelegate connect(opts \\ []), to: Connection

  @doc """
  Disconnects a gRPC channel.
  """
  @spec disconnect(GRPC.Channel.t()) :: :ok
  defdelegate disconnect(channel), to: Connection
end
