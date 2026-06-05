defmodule ExYak.Integration.HTTPFlowTest do
  use ExYak.Integration.Case

  test "list returns paginated flows" do
    {:ok, resp} = ExYak.HTTPFlow.list(pagination: [page: 1, limit: 5])
    assert resp[:total] >= 0
    assert is_list(resp[:data])
  end

  test "list with default opts" do
    {:ok, resp} = ExYak.HTTPFlow.list()
    assert is_list(resp[:data])
  end

  test "list with search_url filter" do
    {:ok, resp} = ExYak.HTTPFlow.list(search_url: "example.com")
    assert is_list(resp[:data])
  end

  test "list with methods filter" do
    {:ok, resp} = ExYak.HTTPFlow.list(methods: "GET")
    assert is_list(resp[:data])
  end

  test "list with status_code filter" do
    {:ok, resp} = ExYak.HTTPFlow.list(status_code: "200")
    assert is_list(resp[:data])
  end

  test "list with keyword filter" do
    {:ok, resp} = ExYak.HTTPFlow.list(keyword: "test")
    assert is_list(resp[:data])
  end

  test "list with content_type filter" do
    {:ok, resp} = ExYak.HTTPFlow.list(content_type: "text/html")
    assert is_list(resp[:data])
  end

  test "list with full option" do
    {:ok, resp} = ExYak.HTTPFlow.list(full: true, pagination: [page: 1, limit: 1])
    assert is_list(resp[:data])
  end

  test "list with only_websocket option" do
    {:ok, resp} = ExYak.HTTPFlow.list(only_websocket: true)
    assert is_list(resp[:data])
  end

  test "fetch returns a flow by id" do
    {:ok, flows} = ExYak.HTTPFlow.list(pagination: [page: 1, limit: 1])

    case flows[:data] do
      [%{id: id} | _] ->
        {:ok, flow} = ExYak.HTTPFlow.fetch(id)
        assert flow[:id] == id

      [] ->
        assert true
    end
  end

  test "fetch with non-existent id returns error" do
    {:error, %GRPC.RPCError{} = err} = ExYak.HTTPFlow.fetch(999_999)
    assert err.message =~ "not found"
  end

  test "fetch_body returns a stream" do
    {:ok, flows} = ExYak.HTTPFlow.list(pagination: [page: 1, limit: 1])

    case flows[:data] do
      [%{id: id} | _] ->
        {:ok, stream} = ExYak.HTTPFlow.fetch_body(id)
        assert is_struct(stream, Stream) or is_function(stream, 2)

      [] ->
        assert true
    end
  end

  test "fetch_body with non-existent id returns error" do
    {:error, %GRPC.RPCError{} = err} = ExYak.HTTPFlow.fetch_body(999_999)
    assert err.message =~ "invalid" or err.message =~ "fail"
  end

  test "list_by_ids returns response" do
    {:ok, flows} = ExYak.HTTPFlow.list(pagination: [page: 1, limit: 3])

    ids =
      case flows[:data] do
        fl when is_list(fl) -> Enum.map(fl, fn %{id: id} -> id end)
        _ -> []
      end

    case ids do
      [] ->
        assert true

      ids ->
        {:ok, resp} = ExYak.HTTPFlow.list_by_ids(ids)
        assert is_map(resp)
    end
  end

  test "list_by_ids with empty list" do
    {:ok, resp} = ExYak.HTTPFlow.list_by_ids([])
    assert is_map(resp)
  end

  test "set_tag with real flow id" do
    {:ok, flows} = ExYak.HTTPFlow.list(pagination: [page: 1, limit: 1])

    case flows[:data] do
      [%{id: id} | _] ->
        {:ok, resp} =
          ExYak.HTTPFlow.set_tag(
            id: id,
            tags: ["test-tag-coverage"]
          )

        assert is_map(resp)

      [] ->
        assert true
    end
  end

  test "set_tag with real flow hash" do
    {:ok, flows} = ExYak.HTTPFlow.list(pagination: [page: 1, limit: 1])

    case flows[:data] do
      [%{id: _id, hash: hash} | _] when hash != "" ->
        {:ok, resp} =
          ExYak.HTTPFlow.set_tag(
            hash: hash,
            tags: ["test-tag-hash"]
          )

        assert is_map(resp)

      [%{id: id} | _] ->
        {:ok, resp} =
          ExYak.HTTPFlow.set_tag(
            id: id,
            tags: ["test-tag-fallback"]
          )

        assert is_map(resp)

      [] ->
        assert true
    end
  end

  test "delete with id list returns response" do
    {:ok, resp} = ExYak.HTTPFlow.delete([999_999])
    assert is_map(resp)
  end
end
