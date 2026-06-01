defmodule ExYak.Integration.ProjectsTest do
  use ExYak.Integration.Case

  test "fetch_current returns project description", %{channel: ch} do
    {:ok, resp} = ExYak.Projects.fetch_current(ch)
    assert is_binary(Map.get(resp, :ProjectName))
  end
end
