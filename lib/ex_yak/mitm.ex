defmodule ExYak.MITM do
  @moduledoc """
  Client for Yaklang MITM/Tamper Rules APIs.
  """

  alias ExYak.Generated.Ypb.Yak.Stub

  @doc "Query MITM replacer rules."
  @spec list_replacer_rules(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def list_replacer_rules(channel, opts \\ []) do
    req = %ExYak.Generated.Ypb.QueryMITMReplacerRulesRequest{
      KeyWord: Keyword.get(opts, :keyword, "")
    }

    Stub.query_mitm_replacer_rules(channel, req)
  end

  @doc "Get current MITM content replacer rules."
  @spec fetch_current_rules(GRPC.Channel.t()) :: {:ok, struct()} | {:error, term()}
  def fetch_current_rules(channel) do
    Stub.get_current_rules(channel, %ExYak.Generated.Ypb.Empty{})
  end

  @doc "Set current MITM content replacer rules."
  @spec put_current_rules(GRPC.Channel.t(), struct()) :: {:ok, struct()} | {:error, term()}
  def put_current_rules(channel, rules) do
    Stub.set_current_rules(channel, rules)
  end
end
