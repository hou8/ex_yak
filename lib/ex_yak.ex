defmodule ExYak do
  @moduledoc """
  Yaklang gRPC Elixir client library.

  Connect to a Yaklang engine and interact with its gRPC APIs:

      # Connect with defaults (127.0.0.1:9011)
      {:ok, channel} = ExYak.connect()

      # Connect with custom options
      {:ok, channel} = ExYak.connect(host: "192.168.1.100", port: 9011)

      # Query HTTP flows
      {:ok, resp} = ExYak.HTTPFlow.list(channel, search_url: "example.com")
      # => {:ok, %{data: [...], total: 42, ...}}

      # Query vulnerabilities
      {:ok, resp} = ExYak.Risks.list(channel, severity: "high")
      # => {:ok, %{data: [...], ...}}

      # Disconnect when done
      :ok = ExYak.disconnect(channel)

  ## Configuration (config/config.exs)

      config :ex_yak,
        host: "127.0.0.1",
        port: 9011,
        token: nil

  ## Available Submodules

  - `ExYak.Connection` — gRPC channel management
  - `ExYak.Fuzzer` — HTTP fuzzer (server streaming)
  - `ExYak.HTTPFlow` — HTTP traffic history
  - `ExYak.Intercept` — MITM intercept (bidi streaming)
  - `ExYak.MITM` — MITM tamper rules
  - `ExYak.Payloads` — File/payload management
  - `ExYak.Plugins` — Yaklang plugins/scripts
  - `ExYak.Projects` — Project management
  - `ExYak.Risks` — Vulnerability findings
  - `ExYak.Sitemap` — Website tree generation
  - `ExYak.Tools` — Auxiliary tools (CVE, port scan, reverse shell)
  - `ExYak.WebSocket` — WebSocket flow queries
  """

  alias ExYak.Connection

  @doc """
  Creates a new gRPC channel to a Yaklang engine.

  See `ExYak.Connection.connect/1` for options.

  ## Examples

      {:ok, channel} = ExYak.connect()
      {:ok, channel} = ExYak.connect(host: "192.168.1.100", port: 9011)
  """
  @spec connect(Connection.connection_opts()) :: {:ok, GRPC.Channel.t()} | {:error, term()}
  defdelegate connect(opts \\ []), to: Connection

  @doc """
  Disconnects a gRPC channel.

  ## Examples

      :ok = ExYak.disconnect(channel)
  """
  @spec disconnect(GRPC.Channel.t()) :: :ok
  defdelegate disconnect(channel), to: Connection
end
