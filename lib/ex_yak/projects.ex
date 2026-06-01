defmodule ExYak.Projects do
  @moduledoc """
  Client for Yaklang Projects APIs.
  """

  alias ExYak.Generated.Ypb.Yak.Stub

  @doc "Query projects."
  @spec list(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def list(channel, opts \\ []) do
    req = %ExYak.Generated.Ypb.GetProjectsRequest{
      ProjectName: Keyword.get(opts, :name, ""),
      Pagination: build_pagination(opts)
    }

    Stub.get_projects(channel, req)
  end

  @doc "Set the current project."
  @spec set_current(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def set_current(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.SetCurrentProjectRequest{
      ProjectName: Keyword.get(opts, :name, ""),
      Id: Keyword.get(opts, :id, 0),
      Type: Keyword.get(opts, :type, "")
    }

    Stub.set_current_project(channel, req)
  end

  @doc "Get current project info."
  @spec fetch_current(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def fetch_current(channel, opts \\ []) do
    req = %ExYak.Generated.Ypb.GetCurrentProjectExRequest{
      Type: Keyword.get(opts, :type, "")
    }

    Stub.get_current_project_ex(channel, req)
  end

  defp build_pagination(opts) do
    if kw = Keyword.get(opts, :pagination) do
      %ExYak.Generated.Ypb.Paging{
        Page: Keyword.get(kw, :page, 1),
        Limit: Keyword.get(kw, :limit, 50)
      }
    end
  end
end
