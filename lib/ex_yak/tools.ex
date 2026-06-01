defmodule ExYak.Tools do
  @moduledoc """
  Client for Yaklang auxiliary tools (CVE, PortScan, ReverseShell).
  """

  alias ExYak.Generated.Ypb.Yak.Stub

  @doc "Query CVEs with filters."
  @spec list_cves(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def list_cves(channel, opts \\ []) do
    req = %ExYak.Generated.Ypb.QueryCVERequest{
      Pagination: build_pagination(opts),
      Severity: Keyword.get(opts, :severity, ""),
      Year: Keyword.get(opts, :year, ""),
      CWE: Keyword.get(opts, :cwe, ""),
      Product: Keyword.get(opts, :product, "")
    }

    Stub.query_cve(channel, req)
  end

  @doc "Get a single CVE by ID (e.g. \"CVE-2024-1234\")."
  @spec fetch_cve(GRPC.Channel.t(), String.t()) :: {:ok, struct()} | {:error, term()}
  def fetch_cve(channel, cve_id) when is_binary(cve_id) do
    req = %ExYak.Generated.Ypb.GetCVERequest{CVE: cve_id}

    Stub.get_cve(channel, req)
  end

  @doc "Run port scan (server streaming). Returns {:ok, stream} of ExecResult."
  @spec port_scan(GRPC.Channel.t(), keyword()) :: {:ok, Enumerable.t()} | {:error, term()}
  def port_scan(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.PortScanRequest{
      Targets: Keyword.get(opts, :targets, ""),
      Ports: Keyword.get(opts, :ports, "80,443"),
      Mode: Keyword.get(opts, :mode, ""),
      Concurrent: Keyword.get(opts, :concurrency, 0),
      Active: Keyword.get(opts, :active, false),
      SaveToDB: Keyword.get(opts, :save_to_db, false)
    }

    Stub.port_scan(channel, req)
  end

  @doc "Generate a reverse shell command."
  @spec generate_reverse_shell(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def generate_reverse_shell(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.GenerateReverseShellCommandRequest{
      IP: Keyword.get(opts, :ip, ""),
      port: Keyword.get(opts, :port, 0),
      System: Keyword.get(opts, :system, ""),
      ShellType: Keyword.get(opts, :shell_type, ""),
      Encode: Keyword.get(opts, :encode, "")
    }

    Stub.generate_reverse_shell_command(channel, req)
  end

  defp build_pagination(opts) do
    if kw = Keyword.get(opts, :pagination) do
      %ExYak.Generated.Ypb.Paging{
        Page: Keyword.get(kw, :page, 1),
        Limit: Keyword.get(kw, :limit, 50)
      }
    end
  end
end
