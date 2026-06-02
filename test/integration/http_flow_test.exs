defmodule ExYak.Integration.HTTPFlowTest do
  use ExYak.Integration.Case

  test "list returns paginated flows", %{channel: ch} do
    {:ok, resp} = ExYak.HTTPFlow.list(ch, pagination: [page: 1, limit: 5])
    assert resp[:total] >= 0
    assert is_list(resp[:data])
  end

  test "list with default opts", %{channel: ch} do
    {:ok, resp} = ExYak.HTTPFlow.list(ch)
    assert is_list(resp[:data])
  end

  test "list with search_url filter", %{channel: ch} do
    {:ok, resp} = ExYak.HTTPFlow.list(ch, search_url: "example.com")
    assert is_list(resp[:data])
  end

  test "list with methods filter", %{channel: ch} do
    {:ok, resp} = ExYak.HTTPFlow.list(ch, methods: "GET")
    assert is_list(resp[:data])
  end

  test "list with status_code filter", %{channel: ch} do
    {:ok, resp} = ExYak.HTTPFlow.list(ch, status_code: "200")
    assert is_list(resp[:data])
  end

  test "list with keyword filter", %{channel: ch} do
    {:ok, resp} = ExYak.HTTPFlow.list(ch, keyword: "test")
    assert is_list(resp[:data])
  end

  test "list with content_type filter", %{channel: ch} do
    {:ok, resp} = ExYak.HTTPFlow.list(ch, content_type: "text/html")
    assert is_list(resp[:data])
  end

  test "list with full option", %{channel: ch} do
    {:ok, resp} = ExYak.HTTPFlow.list(ch, full: true, pagination: [page: 1, limit: 1])
    assert is_list(resp[:data])
  end

  test "list with only_websocket option", %{channel: ch} do
    {:ok, resp} = ExYak.HTTPFlow.list(ch, only_websocket: true)
    assert is_list(resp[:data])
  end

  test "fetch returns a flow by id", %{channel: ch} do
    {:ok, flows} = ExYak.HTTPFlow.list(ch, pagination: [page: 1, limit: 1])

    case flows[:data] do
      [%{id: id} | _] ->
        {:ok, flow} = ExYak.HTTPFlow.fetch(ch, id)
        assert flow[:id] == id

      [] ->
        assert true
    end
  end

  test "fetch with non-existent id returns error", %{channel: ch} do
    {:error, %GRPC.RPCError{} = err} = ExYak.HTTPFlow.fetch(ch, 999_999)
    assert err.message =~ "not found"
  end

  test "fetch_body returns a stream", %{channel: ch} do
    {:ok, flows} = ExYak.HTTPFlow.list(ch, pagination: [page: 1, limit: 1])

    case flows[:data] do
      [%{id: id} | _] ->
        {:ok, stream} = ExYak.HTTPFlow.fetch_body(ch, id)
        assert is_struct(stream, Stream) or is_function(stream, 2)

      [] ->
        assert true
    end
  end

  test "fetch_body with non-existent id returns error", %{channel: ch} do
    {:error, %GRPC.RPCError{} = err} = ExYak.HTTPFlow.fetch_body(ch, 999_999)
    assert err.message =~ "invalid" or err.message =~ "fail"
  end

  test "list_by_ids returns response", %{channel: ch} do
    {:ok, flows} = ExYak.HTTPFlow.list(ch, pagination: [page: 1, limit: 3])

    ids =
      case flows[:data] do
        fl when is_list(fl) -> Enum.map(fl, fn %{id: id} -> id end)
        _ -> []
      end

    case ids do
      [] ->
        assert true

      ids ->
        {:ok, resp} = ExYak.HTTPFlow.list_by_ids(ch, ids)
        assert is_map(resp)
    end
  end

  test "list_by_ids with empty list", %{channel: ch} do
    {:ok, resp} = ExYak.HTTPFlow.list_by_ids(ch, [])
    assert is_map(resp)
  end

  test "set_tag with real flow id", %{channel: ch} do
    {:ok, flows} = ExYak.HTTPFlow.list(ch, pagination: [page: 1, limit: 1])

    case flows[:data] do
      [%{id: id} | _] ->
        {:ok, resp} =
          ExYak.HTTPFlow.set_tag(ch,
            id: id,
            tags: ["test-tag-coverage"]
          )

        assert is_map(resp)

      [] ->
        assert true
    end
  end

  test "set_tag with real flow hash", %{channel: ch} do
    {:ok, flows} = ExYak.HTTPFlow.list(ch, pagination: [page: 1, limit: 1])

    case flows[:data] do
      [%{id: _id, hash: hash} | _] when hash != "" ->
        {:ok, resp} =
          ExYak.HTTPFlow.set_tag(ch,
            hash: hash,
            tags: ["test-tag-hash"]
          )

        assert is_map(resp)

      [%{id: id} | _] ->
        {:ok, resp} =
          ExYak.HTTPFlow.set_tag(ch,
            id: id,
            tags: ["test-tag-fallback"]
          )

        assert is_map(resp)

      [] ->
        assert true
    end
  end

  test "delete with id list returns response", %{channel: ch} do
    {:ok, resp} = ExYak.HTTPFlow.delete(ch, [999_999])
    assert is_map(resp)
  end
end
