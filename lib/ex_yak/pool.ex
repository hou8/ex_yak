defmodule ExYak.Pool do
  @moduledoc """
  NimblePool-based gRPC connection pool for Yaklang engine.

  Manages a pool of `GRPC.Channel` connections. All submodules use
  `checkout/1` to transparently obtain a connection.

  Because Gun uses HTTP/2 multiplexing, a single connection handles multiple
  concurrent gRPC calls (both unary and streaming). The connection is only
  checked out during call setup, then returned to the pool. Active HTTP/2
  streams continue independently.

  ## Configuration

      config :ex_yak,
        host: "127.0.0.1",
        port: 9011,
        token: nil,
        pool_size: 5

  ## Usage

  You don't use this module directly. Call submodule functions instead:

      {:ok, resp} = ExYak.HTTPFlow.list(search_url: "example.com")
  """

  @behaviour NimblePool

  alias GRPC.Channel

  @pool __MODULE__

  @type pool_opts :: [
          host: String.t(),
          port: non_neg_integer(),
          token: String.t() | nil,
          pool_size: pos_integer()
        ]

  def child_spec(opts) do
    NimblePool.child_spec(
      worker: {__MODULE__, opts},
      pool_size: Keyword.get(opts, :pool_size, 5),
      lazy: true,
      name: __MODULE__
    )
  end

  @doc """
  Checks out a connection, executes `fun`, and checks it back in.

  For all gRPC calls (unary and streaming). The connection is returned to the
  pool after `fun` completes. HTTP/2 streams started during `fun` continue to
  work because Gun multiplexes them independently on the TCP connection.
  """
  @spec checkout((Channel.t() -> result)) :: result when result: var
  def checkout(fun) when is_function(fun, 1) do
    NimblePool.checkout!(@pool, :checkout, fn _from, channel ->
      {fun.(channel), channel}
    end)
  end

  # NimblePool callbacks

  @impl NimblePool
  def init_pool(opts) do
    {:ok, opts}
  end

  @impl NimblePool
  def init_worker(pool_state) do
    {:ok, connect!(pool_state), pool_state}
  end

  @impl NimblePool
  def handle_checkout(_command, _from, channel, pool_state) do
    if alive?(channel) do
      {:ok, channel, channel, pool_state}
    else
      {:remove, :dead_connection, pool_state}
    end
  end

  @impl NimblePool
  def handle_checkin(channel, _from, _worker_state, pool_state) do
    if alive?(channel) do
      {:ok, channel, pool_state}
    else
      {:remove, :dead_connection, pool_state}
    end
  end

  @impl NimblePool
  def terminate_worker(_reason, channel, pool_state) do
    if channel do
      conn_pid = channel.adapter_payload.conn_pid

      if is_pid(conn_pid) do
        :gun.shutdown(conn_pid)
      end
    end

    {:ok, pool_state}
  end

  defp alive?(channel) do
    conn_pid = channel.adapter_payload.conn_pid
    is_pid(conn_pid) and Process.alive?(conn_pid)
  end

  defp connect!(opts) do
    host = Keyword.get(opts, :host, "127.0.0.1")
    port = Keyword.get(opts, :port, 9011)
    token = Keyword.get(opts, :token)

    headers =
      if token do
        [{"authorization", "Bearer #{token}"}]
      else
        []
      end

    case GRPC.Stub.connect("ipv4:#{host}:#{port}",
           adapter: GRPC.Client.Adapters.Gun,
           headers: headers
         ) do
      {:ok, channel} ->
        channel

      {:error, reason} ->
        raise "Failed to connect gRPC channel: #{inspect(reason)}"
    end
  end
end
