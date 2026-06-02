defmodule ExYak.Integration.ProjectsTest do
  use ExYak.Integration.Case

  test "fetch_current returns project description", %{channel: ch} do
    {:ok, resp} = ExYak.Projects.fetch_current(ch)
    assert is_binary(resp[:project_name])
  end

  test "fetch_current with type option", %{channel: ch} do
    {:ok, resp} = ExYak.Projects.fetch_current(ch, type: "default")
    assert is_map(resp)
  end

  test "fetch_current with default opts", %{channel: ch} do
    {:ok, resp} = ExYak.Projects.fetch_current(ch)
    assert is_map(resp)
  end

  test "list returns project response", %{channel: ch} do
    {:ok, resp} = ExYak.Projects.list(ch)
    assert is_map(resp)
  end

  test "list with pagination", %{channel: ch} do
    {:ok, resp} = ExYak.Projects.list(ch, pagination: [page: 1, limit: 10])
    assert is_map(resp)
  end

  test "list with name filter", %{channel: ch} do
    {:ok, resp} = ExYak.Projects.list(ch, name: "test")
    assert is_map(resp)
  end

  test "set_current returns response", %{channel: ch} do
    {:ok, current} = ExYak.Projects.fetch_current(ch)
    {:ok, resp} = ExYak.Projects.set_current(ch, name: "default")
    assert is_map(resp)

    if current[:id] > 0 do
      ExYak.Projects.set_current(ch, id: current[:id])
    end
  end

  test "set_current with id", %{channel: ch} do
    {:ok, current} = ExYak.Projects.fetch_current(ch)
    {:ok, resp} = ExYak.Projects.set_current(ch, id: 0)
    assert is_map(resp)

    if current[:id] > 0 do
      ExYak.Projects.set_current(ch, id: current[:id])
    end
  end

  test "set_current with type", %{channel: ch} do
    {:ok, current} = ExYak.Projects.fetch_current(ch)

    type =
      case current[:project_type] do
        t when is_binary(t) and t != "" -> t
        _ -> ""
      end

    {:ok, resp} =
      ExYak.Projects.set_current(ch, type: type, name: "")

    assert is_map(resp)

    if current[:id] > 0 do
      ExYak.Projects.set_current(ch, id: current[:id])
    end
  end

  test "set_current with empty opts", %{channel: ch} do
    {:ok, current} = ExYak.Projects.fetch_current(ch)
    {:ok, resp} = ExYak.Projects.set_current(ch, [])
    assert is_map(resp)

    if current[:id] > 0 do
      ExYak.Projects.set_current(ch, id: current[:id])
    end
  end
end
