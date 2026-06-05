defmodule ExYak.Integration.ProjectsTest do
  use ExYak.Integration.Case

  test "fetch_current returns project description" do
    {:ok, resp} = ExYak.Projects.fetch_current()
    assert is_binary(resp[:project_name])
  end

  test "fetch_current with type option" do
    {:ok, resp} = ExYak.Projects.fetch_current(type: "default")
    assert is_map(resp)
  end

  test "fetch_current with default opts" do
    {:ok, resp} = ExYak.Projects.fetch_current()
    assert is_map(resp)
  end

  test "list returns project response" do
    {:ok, resp} = ExYak.Projects.list()
    assert is_map(resp)
  end

  test "list with pagination" do
    {:ok, resp} = ExYak.Projects.list(pagination: [page: 1, limit: 10])
    assert is_map(resp)
  end

  test "list with name filter" do
    {:ok, resp} = ExYak.Projects.list(name: "test")
    assert is_map(resp)
  end

  test "set_current returns response" do
    {:ok, current} = ExYak.Projects.fetch_current()
    {:ok, resp} = ExYak.Projects.set_current(name: "default")
    assert is_map(resp)

    if current[:id] > 0 do
      ExYak.Projects.set_current(id: current[:id])
    end
  end

  test "set_current with id" do
    {:ok, current} = ExYak.Projects.fetch_current()
    {:ok, resp} = ExYak.Projects.set_current(id: 0)
    assert is_map(resp)

    if current[:id] > 0 do
      ExYak.Projects.set_current(id: current[:id])
    end
  end

  test "set_current with type" do
    {:ok, current} = ExYak.Projects.fetch_current()

    type =
      case current[:project_type] do
        t when is_binary(t) and t != "" -> t
        _ -> ""
      end

    {:ok, resp} =
      ExYak.Projects.set_current(type: type, name: "")

    assert is_map(resp)

    if current[:id] > 0 do
      ExYak.Projects.set_current(id: current[:id])
    end
  end

  test "set_current with empty opts" do
    {:ok, current} = ExYak.Projects.fetch_current()
    {:ok, resp} = ExYak.Projects.set_current([])
    assert is_map(resp)

    if current[:id] > 0 do
      ExYak.Projects.set_current(id: current[:id])
    end
  end
end
