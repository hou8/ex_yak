defmodule ExYak.Integration.HTTPFlowTest do
  use ExYak.Integration.Case

  test "list returns paginated flows", %{channel: ch} do
    {:ok, resp} = ExYak.HTTPFlow.list(ch, pagination: [page: 1, limit: 5])
    assert Map.get(resp, :Total) >= 0
    assert is_list(Map.get(resp, :Data))
  end

  test "fetch returns a flow by id", %{channel: ch} do
    {:ok, flows} = ExYak.HTTPFlow.list(ch, pagination: [page: 1, limit: 1])

    case Map.get(flows, :Data) do
      [%{Id: id} | _] ->
        {:ok, flow} = ExYak.HTTPFlow.fetch(ch, id)
        assert Map.get(flow, :Id) == id

      [] ->
        assert true
    end
  end
end
