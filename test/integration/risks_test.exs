defmodule ExYak.Integration.RisksTest do
  use ExYak.Integration.Case

  test "list returns risks response", %{channel: ch} do
    {:ok, resp} = ExYak.Risks.list(ch)
    assert is_list(Map.get(resp, :Data))
  end
end
