defmodule ExYak.Integration.RisksTest do
  use ExYak.Integration.Case

  test "list returns risks response" do
    {:ok, resp} = ExYak.Risks.list()
    assert is_list(resp[:data])
  end

  test "list with pagination" do
    {:ok, resp} = ExYak.Risks.list(pagination: [page: 1, limit: 10])
    assert is_list(resp[:data])
  end

  test "list with severity filter" do
    {:ok, resp} = ExYak.Risks.list(severity: "high")
    assert is_list(resp[:data])
  end

  test "list with risk_type filter" do
    {:ok, resp} = ExYak.Risks.list(risk_type: "sql-injection")
    assert is_list(resp[:data])
  end

  test "list with search filter" do
    {:ok, resp} = ExYak.Risks.list(search: "login")
    assert is_list(resp[:data])
  end

  test "list with tags filter" do
    {:ok, resp} = ExYak.Risks.list(tags: "test")
    assert is_list(resp[:data])
  end

  test "list with title filter" do
    {:ok, resp} = ExYak.Risks.list(title: "xss")
    assert is_list(resp[:data])
  end

  test "list with network filter" do
    {:ok, resp} = ExYak.Risks.list(network: "127.0.0.0/24")
    assert is_list(resp[:data])
  end

  test "list with ports filter" do
    {:ok, resp} = ExYak.Risks.list(ports: "80")
    assert is_list(resp[:data])
  end

  test "list with multiple filters" do
    {:ok, resp} =
      ExYak.Risks.list(
        severity: "high",
        pagination: [page: 1, limit: 5]
      )

    assert is_list(resp[:data])
  end

  test "fetch by id returns risk response" do
    {:ok, risks} = ExYak.Risks.list(pagination: [page: 1, limit: 1])

    case risks[:data] do
      [%{id: id} | _] ->
        {:ok, risk} = ExYak.Risks.fetch(id: id)
        assert is_map(risk)

      [] ->
        assert true
    end
  end

  test "fetch by hash returns risk response" do
    {:ok, risks} = ExYak.Risks.list(pagination: [page: 1, limit: 1])

    case risks[:data] do
      [%{hash: hash} | _] when hash != "" ->
        {:ok, risk} = ExYak.Risks.fetch(hash: hash)
        assert is_map(risk)

      _ ->
        assert true
    end
  end

  test "fetch with non-existent id returns error" do
    {:error, %GRPC.RPCError{}} = ExYak.Risks.fetch(id: 999_999)
  end

  test "fetch with empty opts returns error" do
    {:error, %GRPC.RPCError{}} = ExYak.Risks.fetch([])
  end

  test "delete with non-existent id returns response" do
    {:ok, resp} = ExYak.Risks.delete(999_999)
    assert is_map(resp)
  end

  test "set_tag with real risk id" do
    {:ok, risks} = ExYak.Risks.list(pagination: [page: 1, limit: 1])

    case risks[:data] do
      [%{id: id} | _] ->
        {:ok, resp} =
          ExYak.Risks.set_tag(
            id: id,
            tags: ["test-coverage"]
          )

        assert is_map(resp)

      [] ->
        assert true
    end
  end

  test "set_tag with real risk hash" do
    {:ok, risks} = ExYak.Risks.list(pagination: [page: 1, limit: 1])

    case risks[:data] do
      [%{id: _id, hash: hash} | _] when hash != "" ->
        {:ok, resp} =
          ExYak.Risks.set_tag(
            hash: hash,
            tags: ["test-hash-tag"]
          )

        assert is_map(resp)

      [%{id: id} | _] ->
        {:ok, resp} =
          ExYak.Risks.set_tag(
            id: id,
            tags: ["test-fallback"]
          )

        assert is_map(resp)

      [] ->
        assert true
    end
  end
end
