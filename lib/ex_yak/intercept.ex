defmodule ExYak.Intercept do
  @moduledoc """
  Client for Yaklang MITM Intercept APIs.

  MITMV2 uses bidirectional (bidi) streaming gRPC. Call `start/0` to obtain
  a stream, then send requests and receive intercepted traffic through it.

  ## Bidi Streaming Usage

      {:ok, stream} = ExYak.Intercept.start()
      # Send a filter to the server
      :ok = GRPC.Stub.send_request(stream, %ExYak.Generated.Ypb.MITMRequest{...})
      # Receive intercepted request/response
      {:ok, msg, stream} = GRPC.Stub.recv(stream)
      # Continue receiving
      {:ok, msg, stream} = GRPC.Stub.recv(stream)

  ## Examples

      # Start intercept stream
      {:ok, stream} = ExYak.Intercept.start()

      # Set hijack filter to only intercept specific hosts
      {:ok, resp} = ExYak.Intercept.set_hijack_filter(
        include_hosts: ["target.example.com"],
        exclude_suffixes: [".jpg", ".png", ".css"]
      )
  """

  alias ExYak.Generated.Ypb.Yak.Stub
  alias ExYak.Pool
  alias ExYak.Response

  @type filter_opts :: [
          include_hosts: [String.t()],
          exclude_hosts: [String.t()],
          exclude_suffixes: [String.t()]
        ]

  @doc """
  Starts MITMv2 bidirectional streaming intercept.

  Returns a `GRPC.Client.Stream.t()` that can be used with
  `GRPC.Stub.send_request/3` and `GRPC.Stub.recv/1` for
  bidirectional communication.

  ## Returns

    - `stream` — a `GRPC.Client.Stream.t()` for bidi communication
    - `{:error, reason}` — stream creation failure

  ## Examples

      {:ok, stream} = ExYak.Intercept.start()
      :ok = GRPC.Stub.send_request(stream, mitm_request)
      {:ok, response, stream} = GRPC.Stub.recv(stream)
  """
  @spec start() :: GRPC.Client.Stream.t() | {:error, term()}
  def start do
    Pool.checkout(fn channel ->
      Stub.mitmv2(channel)
    end)
  end

  @doc """
  Sets the MITM hijack filter to control which traffic is intercepted.

  ## Options

  | Option             | Type          | Default | Description                      |
  |--------------------|---------------|---------|----------------------------------|
  | `:include_hosts`   | `[String.t()]` | `[]`   | Only intercept these hosts       |
  | `:exclude_hosts`   | `[String.t()]` | `[]`   | Skip these hosts                  |
  | `:exclude_suffixes`| `[String.t()]` | `[]`   | Skip URLs ending with these suffixes |

  ## Returns

    - `{:ok, map()}` — general response with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Intercept.set_hijack_filter(include_hosts: ["api.target.com"])
  """
  @spec set_hijack_filter(filter_opts()) :: {:ok, map()} | {:error, term()}
  def set_hijack_filter(opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.SetMITMFilterRequest{
      includeHostname: Keyword.get(opts, :include_hosts, []),
      excludeHostname: Keyword.get(opts, :exclude_hosts, []),
      excludeSuffix: Keyword.get(opts, :exclude_suffixes, [])
    }

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.set_mitm_hijack_filter(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end
end
