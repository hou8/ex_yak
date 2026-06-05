defmodule ExYak.Integration.ToolsTest do
  use ExYak.Integration.Case

  test "list_cves returns cve response" do
    {:ok, resp} = ExYak.Tools.list_cves()
    assert is_map(resp)
  end

  test "list_cves with pagination" do
    {:ok, resp} = ExYak.Tools.list_cves(pagination: [page: 1, limit: 5])
    assert is_map(resp)
  end

  test "list_cves with severity filter" do
    {:ok, resp} = ExYak.Tools.list_cves(severity: "critical")
    assert is_map(resp)
  end

  test "list_cves with year filter" do
    {:ok, resp} = ExYak.Tools.list_cves(year: "2024")
    assert is_map(resp)
  end

  test "list_cves with cwe filter" do
    {:ok, resp} = ExYak.Tools.list_cves(cwe: "CWE-79")
    assert is_map(resp)
  end

  test "list_cves with product filter" do
    {:ok, resp} = ExYak.Tools.list_cves(product: "apache")
    assert is_map(resp)
  end

  test "list_cves with multiple filters" do
    {:ok, resp} =
      ExYak.Tools.list_cves(
        severity: "high",
        year: "2024",
        pagination: [page: 1, limit: 10]
      )

    assert is_map(resp)
  end

  test "fetch_cve returns cve detail" do
    {:ok, resp} = ExYak.Tools.fetch_cve("CVE-2024-1234")
    assert is_map(resp)
  end

  test "fetch_cve with invalid cve id" do
    assert {:error, %GRPC.RPCError{}} = ExYak.Tools.fetch_cve("CVE-0000-0000")
  end

  test "port_scan returns a stream" do
    {:ok, stream} =
      ExYak.Tools.port_scan(
        targets: "127.0.0.1",
        ports: "9011",
        concurrency: 1
      )

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "port_scan with default opts" do
    {:ok, stream} = ExYak.Tools.port_scan(targets: "127.0.0.1")

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "port_scan with active flag" do
    {:ok, stream} =
      ExYak.Tools.port_scan(
        targets: "127.0.0.1",
        ports: "80",
        active: true
      )

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "port_scan with save_to_db flag" do
    {:ok, stream} =
      ExYak.Tools.port_scan(
        targets: "127.0.0.1",
        ports: "80",
        save_to_db: true
      )

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "generate_reverse_shell returns command" do
    {:ok, resp} =
      ExYak.Tools.generate_reverse_shell(
        ip: "10.0.0.1",
        port: 4444
      )

    assert is_binary(resp[:command])
  end

  test "generate_reverse_shell with system and shell_type" do
    {:ok, resp} =
      ExYak.Tools.generate_reverse_shell(
        ip: "10.0.0.1",
        port: 4444,
        system: "linux",
        shell_type: "bash"
      )

    assert is_binary(resp[:command])
  end

  test "generate_reverse_shell with encode option" do
    {:ok, resp} =
      ExYak.Tools.generate_reverse_shell(
        ip: "10.0.0.1",
        port: 4444,
        encode: "base64"
      )

    assert is_binary(resp[:command])
  end

  test "generate_reverse_shell with default opts" do
    {:ok, resp} = ExYak.Tools.generate_reverse_shell([])
    assert is_map(resp)
  end

  test "generate_reverse_shell with windows system" do
    {:ok, resp} =
      ExYak.Tools.generate_reverse_shell(
        ip: "10.0.0.1",
        port: 4444,
        system: "windows",
        shell_type: "powershell"
      )

    assert is_binary(resp[:command])
  end
end
