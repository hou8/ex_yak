defmodule ExYak.Projects do
  @moduledoc """
  Client for Yaklang Projects APIs.

  Manage projects on the Yaklang engine: list available projects,
  set the active project, and retrieve current project information.

  ## Examples

      # List all projects
      {:ok, resp} = ExYak.Projects.list()

      # Search projects by name
      {:ok, resp} = ExYak.Projects.list(name: "pentest")

      # Set the active project
      {:ok, resp} = ExYak.Projects.set_current(name: "my-project")

      # Get current project details
      {:ok, resp} = ExYak.Projects.fetch_current()
  """

  alias ExYak.Generated.Ypb.Yak.Stub
  alias ExYak.Pool
  alias ExYak.Response

  @type pagination_opts :: [page: pos_integer(), limit: pos_integer()]

  @type query_opts :: [
          pagination: pagination_opts(),
          name: String.t()
        ]

  @type set_current_opts :: [
          name: String.t(),
          id: non_neg_integer(),
          type: String.t()
        ]

  @type fetch_current_opts :: [
          type: String.t()
        ]

  @doc """
  Queries available projects.

  ## Options

  | Option       | Type                  | Default | Description           |
  |--------------|-----------------------|---------|-----------------------|
  | `:pagination`| `t:pagination_opts/0` | `[page: 1, limit: 50]`  | Page & limit           |
  | `:name`      | `String.t()`          | `""`   | Filter by project name |

  ## Returns

    - `{:ok, map()}` — project list response with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Projects.list(name: "pentest", pagination: [page: 1, limit: 10])
  """
  @spec list(query_opts()) :: {:ok, map()} | {:error, term()}
  def list(opts \\ []) do
    req = %ExYak.Generated.Ypb.GetProjectsRequest{
      ProjectName: Keyword.get(opts, :name, ""),
      Pagination: build_pagination(opts)
    }

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.get_projects(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end

  @doc """
  Sets the current (active) project.

  ## Options

  | Option  | Type               | Default | Description        |
  |---------|--------------------|---------|--------------------|
  | `:name`| `String.t()`       | `""`    | Project name       |
  | `:id`  | `non_neg_integer()`| `0`     | Project ID         |
  | `:type`| `String.t()`       | `""`    | Project type       |

  ## Returns

    - `{:ok, map()}` — general response with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Projects.set_current(name: "my-project")
  """
  @spec set_current(set_current_opts()) :: {:ok, map()} | {:error, term()}
  def set_current(opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.SetCurrentProjectRequest{
      ProjectName: Keyword.get(opts, :name, ""),
      Id: Keyword.get(opts, :id, 0),
      Type: Keyword.get(opts, :type, "")
    }

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.set_current_project(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end

  @doc """
  Gets the current active project information.

  ## Options

  | Option  | Type         | Default | Description      |
  |---------|--------------|---------|------------------|
  | `:type`| `String.t()` | `""`    | Project type filter |

  ## Returns

    - `{:ok, map()}` — current project response with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Projects.fetch_current()
  """
  @spec fetch_current(fetch_current_opts()) :: {:ok, map()} | {:error, term()}
  def fetch_current(opts \\ []) do
    req = %ExYak.Generated.Ypb.GetCurrentProjectExRequest{
      Type: Keyword.get(opts, :type, "")
    }

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.get_current_project_ex(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end

  defp build_pagination(opts) do
    kw = Keyword.get(opts, :pagination, [])

    %ExYak.Generated.Ypb.Paging{
      Page: Keyword.get(kw, :page, 1),
      Limit: Keyword.get(kw, :limit, 50)
    }
  end
end
