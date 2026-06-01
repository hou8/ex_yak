defmodule ExYak.Intercept do
  @moduledoc """
  Client for Yaklang MITM Intercept APIs.

  MITMV2 is a bidi streaming RPC — use `start/1` to get a stream,
  then `GRPC.Stub.send_request/3` and `GRPC.Stub.recv/1`.
  """

  alias ExYak.Generated.Ypb.Yak.Stub

  @doc "Start MITMv2 bidi streaming intercept. Returns a GRPC.Client.Stream."
  @spec start(GRPC.Channel.t()) :: GRPC.Client.Stream.t() | {:error, term()}
  def start(channel) do
    Stub.mitmv2(channel)
  end

  @doc "Set MITM hijack filter."
  @spec set_hijack_filter(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def set_hijack_filter(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.SetMITMFilterRequest{
      includeHostname: Keyword.get(opts, :include_hosts, []),
      excludeHostname: Keyword.get(opts, :exclude_hosts, []),
      excludeSuffix: Keyword.get(opts, :exclude_suffixes, [])
    }

    Stub.set_mitm_hijack_filter(channel, req)
  end
end
