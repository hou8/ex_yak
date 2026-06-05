defmodule ExYak.Integration.WebSocketTest do
  use ExYak.Integration.Case

  test "list_by_hash returns response" do
    {:ok, resp} =
      ExYak.WebSocket.list_by_hash(
        hash: "test_hash",
        pagination: [page: 1, limit: 10]
      )

    assert is_map(resp)
  end

  test "list_by_hash with empty hash" do
    assert {:error, %GRPC.RPCError{} = err} = ExYak.WebSocket.list_by_hash(hash: "")
    assert err.message =~ "empty hash"
  end

  test "list_by_hash with default opts" do
    assert {:error, %GRPC.RPCError{} = err} = ExYak.WebSocket.list_by_hash([])
    assert err.message =~ "empty hash"
  end

  test "list_by_hash with pagination only" do
    assert {:error, %GRPC.RPCError{} = err} =
             ExYak.WebSocket.list_by_hash(pagination: [page: 2, limit: 20])

    assert err.message =~ "empty hash"
  end

  test "list_by_hash with a real websocket flow hash from HTTPFlow" do
    {:ok, %{data: flows}} =
      ExYak.HTTPFlow.list(only_websocket: true, pagination: [page: 1, limit: 5])

    case flows do
      [%{websocket_hash: websocket_hash} | _] when websocket_hash != "" ->
        {:ok, resp} = ExYak.WebSocket.list_by_hash(hash: websocket_hash)
        assert is_map(resp)
        assert is_list(resp[:data])
        assert resp[:data] != []

      _ ->
        flunk("No websocket flow found in HTTPFlow history to run integration test.")
    end
  end
end
