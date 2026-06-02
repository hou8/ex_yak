defmodule ExYak.Integration.ToolsTest do
  use ExYak.Integration.Case

  test "list_cves returns cve response", %{channel: ch} do
    {:ok, resp} = ExYak.Tools.list_cves(ch)
    assert is_map(resp)
  end

  test "list_cves with pagination", %{channel: ch} do
    {:ok, resp} = ExYak.Tools.list_cves(ch, pagination: [page: 1, limit: 5])
    assert is_map(resp)
  end

  test "list_cves with severity filter", %{channel: ch} do
    {:ok, resp} = ExYak.Tools.list_cves(ch, severity: "critical")
    assert is_map(resp)
  end

  test "list_cves with year filter", %{channel: ch} do
    {:ok, resp} = ExYak.Tools.list_cves(ch, year: "2024")
    assert is_map(resp)
  end

  test "list_cves with cwe filter", %{channel: ch} do
    {:ok, resp} = ExYak.Tools.list_cves(ch, cwe: "CWE-79")
    assert is_map(resp)
  end

  test "list_cves with product filter", %{channel: ch} do
    {:ok, resp} = ExYak.Tools.list_cves(ch, product: "apache")
    assert is_map(resp)
  end

  test "list_cves with multiple filters", %{channel: ch} do
    {:ok, resp} =
      ExYak.Tools.list_cves(ch,
        severity: "high",
        year: "2024",
        pagination: [page: 1, limit: 10]
      )

    assert is_map(resp)
  end

  test "fetch_cve returns cve detail", %{channel: ch} do
    {:ok, resp} = ExYak.Tools.fetch_cve(ch, "CVE-2024-1234")
    assert is_map(resp)
  end

  test "fetch_cve with invalid cve id", %{channel: ch} do
    assert {:error, %GRPC.RPCError{}} = ExYak.Tools.fetch_cve(ch, "CVE-0000-0000")
  end

  test "port_scan returns a stream", %{channel: ch} do
    {:ok, stream} =
      ExYak.Tools.port_scan(ch,
        targets: "127.0.0.1",
        ports: "9011",
        concurrency: 1
      )

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "port_scan with default opts", %{channel: ch} do
    {:ok, stream} = ExYak.Tools.port_scan(ch, targets: "127.0.0.1")

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "port_scan with active flag", %{channel: ch} do
    {:ok, stream} =
      ExYak.Tools.port_scan(ch,
        targets: "127.0.0.1",
        ports: "80",
        active: true
      )

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "port_scan with save_to_db flag", %{channel: ch} do
    {:ok, stream} =
      ExYak.Tools.port_scan(ch,
        targets: "127.0.0.1",
        ports: "80",
        save_to_db: true
      )

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "generate_reverse_shell returns command", %{channel: ch} do
    {:ok, resp} =
      ExYak.Tools.generate_reverse_shell(ch,
        ip: "10.0.0.1",
        port: 4444
      )

    assert is_binary(resp[:command])
  end

  test "generate_reverse_shell with system and shell_type", %{channel: ch} do
    {:ok, resp} =
      ExYak.Tools.generate_reverse_shell(ch,
        ip: "10.0.0.1",
        port: 4444,
        system: "linux",
        shell_type: "bash"
      )

    assert is_binary(resp[:command])
  end

  test "generate_reverse_shell with encode option", %{channel: ch} do
    {:ok, resp} =
      ExYak.Tools.generate_reverse_shell(ch,
        ip: "10.0.0.1",
        port: 4444,
        encode: "base64"
      )

    assert is_binary(resp[:command])
  end

  test "generate_reverse_shell with default opts", %{channel: ch} do
    {:ok, resp} = ExYak.Tools.generate_reverse_shell(ch, [])
    assert is_map(resp)
  end

  test "generate_reverse_shell with windows system", %{channel: ch} do
    {:ok, resp} =
      ExYak.Tools.generate_reverse_shell(ch,
        ip: "10.0.0.1",
        port: 4444,
        system: "windows",
        shell_type: "powershell"
      )

    assert is_binary(resp[:command])
  end
end
