defmodule ExYak do
  @moduledoc """
  Yaklang gRPC Elixir client library.

  Connect to a Yaklang engine and interact with its gRPC APIs.
  Connections are managed automatically via an internal connection pool.

  ## Configuration (config/config.exs)

      config :ex_yak,
        host: "127.0.0.1",
        port: 9011,
        token: nil,
        pool_size: 5

  ## Quick Start

      # Query HTTP flows (no manual connection needed)
      {:ok, resp} = ExYak.HTTPFlow.list(search_url: "example.com")
      # => {:ok, %{data: [...], total: 42, ...}}

      # Query vulnerabilities
      {:ok, resp} = ExYak.Risks.list(severity: "high")
      # => {:ok, %{data: [...], ...}}

  ## Available Submodules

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
end
