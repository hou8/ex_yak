defmodule ExYak.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    pool_opts = [
      host: Application.get_env(:ex_yak, :host, "127.0.0.1"),
      port: Application.get_env(:ex_yak, :port, 9011),
      token: Application.get_env(:ex_yak, :token),
      pool_size: Application.get_env(:ex_yak, :pool_size, 5)
    ]

    children = [
      {GRPC.Client.Supervisor, []},
      {ExYak.Pool, pool_opts}
    ]

    Supervisor.start_link(children, strategy: :one_for_one, name: ExYak.Supervisor)
  end
end
