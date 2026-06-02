defmodule ExYak.Integration.ConnectionTest do
  use ExYak.Integration.Case

  test "connect and disconnect round-trip", %{channel: _ch} do
    {:ok, conn} =
      ExYak.Connection.connect(host: "127.0.0.1", port: 9011, token: "YhTUvTgUNeQOcvhs")

    assert %GRPC.Channel{} = conn
    :ok = ExYak.Connection.disconnect(conn)
  end

  test "connect uses default host/port from config", %{channel: _ch} do
    {:ok, conn} = ExYak.Connection.connect(token: "YhTUvTgUNeQOcvhs")
    assert %GRPC.Channel{} = conn
    :ok = ExYak.Connection.disconnect(conn)
  end

  test "connect with empty opts uses app config defaults", %{channel: _ch} do
    {:ok, conn} = ExYak.Connection.connect([])
    assert %GRPC.Channel{} = conn
    :ok = ExYak.Connection.disconnect(conn)
  end

  test "ExYak.connect/1 delegates to Connection", %{channel: _ch} do
    {:ok, conn} = ExYak.connect(token: "YhTUvTgUNeQOcvhs")
    assert %GRPC.Channel{} = conn
    :ok = ExYak.disconnect(conn)
  end

  test "ExYak.connect/0 uses defaults", %{channel: _ch} do
    {:ok, conn} = ExYak.connect()
    assert %GRPC.Channel{} = conn
    :ok = ExYak.disconnect(conn)
  end
end
