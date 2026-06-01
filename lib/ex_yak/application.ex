defmodule ExYak.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {GRPC.Client.Supervisor, []}
    ]

    Supervisor.start_link(children, strategy: :one_for_one, name: ExYak.Supervisor)
  end
end
