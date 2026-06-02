defmodule ExYak.Integration.RisksTest do
  use ExYak.Integration.Case

  test "list returns risks response", %{channel: ch} do
    {:ok, resp} = ExYak.Risks.list(ch)
    assert is_list(resp[:data])
  end

  test "list with pagination", %{channel: ch} do
    {:ok, resp} = ExYak.Risks.list(ch, pagination: [page: 1, limit: 10])
    assert is_list(resp[:data])
  end

  test "list with severity filter", %{channel: ch} do
    {:ok, resp} = ExYak.Risks.list(ch, severity: "high")
    assert is_list(resp[:data])
  end

  test "list with risk_type filter", %{channel: ch} do
    {:ok, resp} = ExYak.Risks.list(ch, risk_type: "sql-injection")
    assert is_list(resp[:data])
  end

  test "list with search filter", %{channel: ch} do
    {:ok, resp} = ExYak.Risks.list(ch, search: "login")
    assert is_list(resp[:data])
  end

  test "list with tags filter", %{channel: ch} do
    {:ok, resp} = ExYak.Risks.list(ch, tags: "test")
    assert is_list(resp[:data])
  end

  test "list with title filter", %{channel: ch} do
    {:ok, resp} = ExYak.Risks.list(ch, title: "xss")
    assert is_list(resp[:data])
  end

  test "list with network filter", %{channel: ch} do
    {:ok, resp} = ExYak.Risks.list(ch, network: "127.0.0.0/24")
    assert is_list(resp[:data])
  end

  test "list with ports filter", %{channel: ch} do
    {:ok, resp} = ExYak.Risks.list(ch, ports: "80")
    assert is_list(resp[:data])
  end

  test "list with multiple filters", %{channel: ch} do
    {:ok, resp} =
      ExYak.Risks.list(ch,
        severity: "high",
        pagination: [page: 1, limit: 5]
      )

    assert is_list(resp[:data])
  end

  test "fetch by id returns risk response", %{channel: ch} do
    {:ok, risks} = ExYak.Risks.list(ch, pagination: [page: 1, limit: 1])

    case risks[:data] do
      [%{id: id} | _] ->
        {:ok, risk} = ExYak.Risks.fetch(ch, id: id)
        assert is_map(risk)

      [] ->
        assert true
    end
  end

  test "fetch by hash returns risk response", %{channel: ch} do
    {:ok, risks} = ExYak.Risks.list(ch, pagination: [page: 1, limit: 1])

    case risks[:data] do
      [%{hash: hash} | _] when hash != "" ->
        {:ok, risk} = ExYak.Risks.fetch(ch, hash: hash)
        assert is_map(risk)

      _ ->
        assert true
    end
  end

  test "fetch with non-existent id returns error", %{channel: ch} do
    {:error, %GRPC.RPCError{}} = ExYak.Risks.fetch(ch, id: 999_999)
  end

  test "fetch with empty opts returns error", %{channel: ch} do
    {:error, %GRPC.RPCError{}} = ExYak.Risks.fetch(ch, [])
  end

  test "delete with non-existent id returns response", %{channel: ch} do
    {:ok, resp} = ExYak.Risks.delete(ch, 999_999)
    assert is_map(resp)
  end

  test "set_tag with real risk id", %{channel: ch} do
    {:ok, risks} = ExYak.Risks.list(ch, pagination: [page: 1, limit: 1])

    case risks[:data] do
      [%{id: id} | _] ->
        {:ok, resp} =
          ExYak.Risks.set_tag(ch,
            id: id,
            tags: ["test-coverage"]
          )

        assert is_map(resp)

      [] ->
        assert true
    end
  end

  test "set_tag with real risk hash", %{channel: ch} do
    {:ok, risks} = ExYak.Risks.list(ch, pagination: [page: 1, limit: 1])

    case risks[:data] do
      [%{id: _id, hash: hash} | _] when hash != "" ->
        {:ok, resp} =
          ExYak.Risks.set_tag(ch,
            hash: hash,
            tags: ["test-hash-tag"]
          )

        assert is_map(resp)

      [%{id: id} | _] ->
        {:ok, resp} =
          ExYak.Risks.set_tag(ch,
            id: id,
            tags: ["test-fallback"]
          )

        assert is_map(resp)

      [] ->
        assert true
    end
  end
end
