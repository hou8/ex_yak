defmodule ExYak.Tools do
  @moduledoc """
  Client for Yaklang auxiliary tools (CVE, PortScan, ReverseShell).

  Provides access to security tools built into the Yaklang engine:
  CVE database queries, network port scanning, and reverse shell
  command generation.

  ## Examples

      # Query CVEs by severity
      {:ok, resp} = ExYak.Tools.list_cves(severity: "critical")

      # Get a specific CVE
      {:ok, cve} = ExYak.Tools.fetch_cve("CVE-2024-1234")

      # Port scan (server streaming)
      {:ok, stream} = ExYak.Tools.port_scan(targets: "192.168.1.0/24")

      # Generate a reverse shell
      {:ok, resp} = ExYak.Tools.generate_reverse_shell(
        ip: "10.0.0.1", port: 4444, system: "linux", shell_type: "bash"
      )
  """

  alias ExYak.Generated.Ypb.Yak.Stub
  alias ExYak.Pool
  alias ExYak.Response

  @type pagination_opts :: [page: pos_integer(), limit: pos_integer()]

  @type cve_query_opts :: [
          pagination: pagination_opts(),
          severity: String.t(),
          year: String.t(),
          cwe: String.t(),
          product: String.t()
        ]

  @type port_scan_opts :: [
          targets: String.t(),
          ports: String.t(),
          mode: String.t(),
          concurrency: non_neg_integer(),
          active: boolean(),
          save_to_db: boolean()
        ]

  @type reverse_shell_opts :: [
          ip: String.t(),
          port: non_neg_integer(),
          system: String.t(),
          shell_type: String.t(),
          encode: String.t()
        ]

  @doc """
  Queries CVEs with optional filters.

  ## Options

  | Option       | Type                  | Default | Description                   |
  |--------------|-----------------------|---------|-------------------------------|
  | `:pagination`| `t:pagination_opts/0` | `[page: 1, limit: 50]` | Page & limit                  |
  | `:severity`  | `String.t()`          | `""`   | Filter by severity             |
  | `:year`      | `String.t()`          | `""`   | Filter by year (e.g. `"2024"`) |
  | `:cwe`       | `String.t()`          | `""`   | Filter by CWE ID              |
  | `:product`   | `String.t()`          | `""`   | Filter by product name        |

  ## Returns

    - `{:ok, map()}` — response with snake_case keys, containing CVE records

  ## Examples

      {:ok, resp} = ExYak.Tools.list_cves(severity: "critical", year: "2024")
  """
  @spec list_cves(cve_query_opts()) :: {:ok, map()} | {:error, term()}
  def list_cves(opts \\ []) do
    req = %ExYak.Generated.Ypb.QueryCVERequest{
      Pagination: build_pagination(opts),
      Severity: Keyword.get(opts, :severity, ""),
      Year: Keyword.get(opts, :year, ""),
      CWE: Keyword.get(opts, :cwe, ""),
      Product: Keyword.get(opts, :product, "")
    }

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.query_cve(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end

  @doc """
  Gets a single CVE by ID.

  ## Parameters

    - `cve_id` — the CVE identifier (e.g. `"CVE-2024-1234"`)

  ## Returns

    - `{:ok, map()}` — the CVE record with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, cve} = ExYak.Tools.fetch_cve("CVE-2024-1234")
  """
  @spec fetch_cve(String.t()) :: {:ok, map()} | {:error, term()}
  def fetch_cve(cve_id) when is_binary(cve_id) do
    req = %ExYak.Generated.Ypb.GetCVERequest{CVE: cve_id}

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.get_cve(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end

  @doc """
  Runs a port scan (server streaming).

  ## Options

  | Option        | Type               | Default     | Description                        |
  |---------------|--------------------|-------------|------------------------------------|
  | `:targets`    | `String.t()`        | `""`        | Target hosts/CIDR |
  | `:ports`      | `String.t()`        | `"80,443"`  | Ports to scan |
  | `:mode`       | `String.t()`        | `""`        | Scan mode                          |
  | `:concurrency`| `non_neg_integer()` | `0`        | Concurrent probes (0 = auto)       |
  | `:active`     | `boolean()`         | `false`     | Active probing (vs passive)         |
  | `:save_to_db` | `boolean()`         | `false`     | Save results to database            |

  ## Returns

    - `{:ok, stream}` — server stream of maps with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, stream} = ExYak.Tools.port_scan(targets: "192.168.1.0/24", ports: "22,80,443,8080")
      results = Enum.to_list(stream)
  """
  @spec port_scan(port_scan_opts()) :: {:ok, Enumerable.t()} | {:error, term()}
  def port_scan(opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.PortScanRequest{
      Targets: Keyword.get(opts, :targets, ""),
      Ports: Keyword.get(opts, :ports, "80,443"),
      Mode: Keyword.get(opts, :mode, ""),
      Concurrent: Keyword.get(opts, :concurrency, 0),
      Active: Keyword.get(opts, :active, false),
      SaveToDB: Keyword.get(opts, :save_to_db, false)
    }

    Pool.checkout(fn channel ->
      with {:ok, stream} <- Stub.port_scan(channel, req) do
        {:ok, Stream.map(stream, &Response.to_snake_case/1)}
      end
    end)
  end

  @doc """
  Generates a reverse shell command.

  ## Options

  | Option       | Type               | Default | Description                        |
  |--------------|--------------------|---------|------------------------------------|
  | `:ip`        | `String.t()`        | `""`    | Listener IP address                 |
  | `:port`      | `non_neg_integer()` | `0`     | Listener port number                |
  | `:system`    | `String.t()`        | `""`    | Target system (e.g. `"linux"`, `"windows"`) |
  | `:shell_type`| `String.t()`        | `""`    | Shell type (e.g. `"bash"`, `"powershell"`) |
  | `:encode`    | `String.t()`        | `""`    | Encoding (e.g. `"base64"`)          |

  ## Returns

    - `{:ok, map()}` — generated reverse shell command with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Tools.generate_reverse_shell(ip: "10.0.0.1", port: 4444, system: "linux")
  """
  @spec generate_reverse_shell(reverse_shell_opts()) :: {:ok, map()} | {:error, term()}
  def generate_reverse_shell(opts) when is_list(opts) do
    system = Keyword.get(opts, :system, "linux")
    cmd_type = Keyword.get(opts, :cmd_type, "ReverseShell")

    default_program =
      case String.downcase(system) do
        "windows" -> "PowerShell #1"
        _ -> "Bash -i"
      end

    default_shell_type =
      case String.downcase(system) do
        "windows" -> "powershell"
        _ -> "bash"
      end

    encode = Keyword.get(opts, :encode, "")

    encode_mapped =
      case String.downcase(encode) do
        "base64" -> "Base64"
        "url" -> "Url"
        "doubleurl" -> "DoubleUrl"
        "double_url" -> "DoubleUrl"
        other -> other
      end

    req = %ExYak.Generated.Ypb.GenerateReverseShellCommandRequest{
      IP: Keyword.get(opts, :ip, ""),
      port: Keyword.get(opts, :port, 0),
      System: system,
      CmdType: cmd_type,
      Program: Keyword.get(opts, :program, default_program),
      ShellType: Keyword.get(opts, :shell_type, default_shell_type),
      Encode: encode_mapped
    }

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.generate_reverse_shell_command(channel, req) do
        map = Response.to_snake_case(resp)
        map = if Map.has_key?(map, :result), do: Map.put(map, :command, map[:result]), else: map
        {:ok, map}
      end
    end)
  end

  defp build_pagination(opts) do
    kw = Keyword.get(opts, :pagination, [])

    %ExYak.Generated.Ypb.Paging{
      Page: Keyword.get(kw, :page, 1),
      Limit: Keyword.get(kw, :limit, 50)
    }
  end
end
