defmodule ExYak.Risks do
  @moduledoc """
  Client for Yaklang Risks/Findings (vulnerability) APIs.
  """

  alias ExYak.Generated.Ypb.Yak.Stub

  @doc "Query risks with optional filters."
  @spec list(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def list(channel, opts \\ []) do
    pagination =
      if kw = Keyword.get(opts, :pagination) do
        %ExYak.Generated.Ypb.Paging{
          Page: Keyword.get(kw, :page, 1),
          Limit: Keyword.get(kw, :limit, 50)
        }
      end

    req = %ExYak.Generated.Ypb.QueryRisksRequest{
      Pagination: pagination,
      RiskType: Keyword.get(opts, :risk_type, ""),
      Search: Keyword.get(opts, :search, ""),
      Severity: Keyword.get(opts, :severity, ""),
      Tags: Keyword.get(opts, :tags, ""),
      Title: Keyword.get(opts, :title, ""),
      Network: Keyword.get(opts, :network, ""),
      Ports: Keyword.get(opts, :ports, "")
    }

    Stub.query_risks(channel, req)
  end

  @doc "Get a single risk by ID or hash."
  @spec fetch(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def fetch(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.QueryRiskRequest{
      Id: Keyword.get(opts, :id, 0),
      Hash: Keyword.get(opts, :hash, "")
    }

    Stub.query_risk(channel, req)
  end

  @doc "Delete a risk by ID."
  @spec delete(GRPC.Channel.t(), integer()) :: {:ok, struct()} | {:error, term()}
  def delete(channel, id) when is_integer(id) do
    req = %ExYak.Generated.Ypb.DeleteRiskRequest{Id: id}

    Stub.delete_risk(channel, req)
  end

  @doc "Set tags for a risk."
  @spec set_tag(GRPC.Channel.t(), keyword()) :: {:ok, struct()} | {:error, term()}
  def set_tag(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.SetTagForRiskRequest{
      Id: Keyword.get(opts, :id, 0),
      Hash: Keyword.get(opts, :hash, ""),
      Tags: Keyword.get(opts, :tags, [])
    }

    Stub.set_tag_for_risk(channel, req)
  end
end
