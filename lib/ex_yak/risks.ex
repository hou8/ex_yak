defmodule ExYak.Risks do
  @moduledoc """
  Client for Yaklang Risks/Findings (vulnerability) APIs.

  Query, inspect, tag, and delete vulnerability findings discovered by
  the Yaklang engine during scanning and fuzzing.

  ## Examples

      # List all risks
      {:ok, resp} = ExYak.Risks.list()

      # Filter by severity
      {:ok, resp} = ExYak.Risks.list(severity: "high")

      # Filter by risk type and search
      {:ok, resp} = ExYak.Risks.list(risk_type: "sql-injection", search: "login")

      # Get a single risk by ID
      {:ok, risk} = ExYak.Risks.fetch(id: 42)

      # Get a single risk by hash
      {:ok, risk} = ExYak.Risks.fetch(hash: "abc123def456")

      # Tag a risk
      {:ok, resp} = ExYak.Risks.set_tag(id: 42, tags: ["confirmed", "critical"])

      # Delete a risk
      {:ok, resp} = ExYak.Risks.delete(42)
  """

  alias ExYak.Generated.Ypb.Yak.Stub
  alias ExYak.Pool
  alias ExYak.Response

  @type pagination_opts :: [page: pos_integer(), limit: pos_integer()]

  @type query_opts :: [
          pagination: pagination_opts(),
          risk_type: String.t(),
          search: String.t(),
          severity: String.t(),
          tags: String.t(),
          title: String.t(),
          network: String.t(),
          ports: String.t()
        ]

  @type fetch_opts :: [
          id: non_neg_integer(),
          hash: String.t()
        ]

  @type tag_opts :: [
          id: non_neg_integer(),
          hash: String.t(),
          tags: [String.t()]
        ]

  @doc """
  Queries risks/vulnerability findings with optional filters.

  ## Options

  | Option       | Type                  | Default | Description                        |
  |--------------|-----------------------|---------|------------------------------------|
  | `:pagination`| `t:pagination_opts/0` | `[page: 1, limit: 50]` | Page & limit                       |
  | `:risk_type` | `String.t()`          | `""`   | Filter by vulnerability type      |
  | `:search`    | `String.t()`          | `""`   | Full-text search in risk details   |
  | `:severity`  | `String.t()`          | `""`   | Filter by severity (e.g. `"high"`, `"critical"`, `"low"`) |
  | `:tags`      | `String.t()`          | `""`   | Filter by tags                     |
  | `:title`     | `String.t()`          | `""`   | Filter by title                     |
  | `:network`   | `String.t()`          | `""`   | Filter by network/CIDR             |
  | `:ports`     | `String.t()`          | `""`   | Filter by port numbers             |

  ## Returns

    - `{:ok, map()}` — response with snake_case keys, containing risk records in `data`
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Risks.list(severity: "high")
  """
  @spec list(query_opts()) :: {:ok, map()} | {:error, term()}
  def list(opts \\ []) do
    pagination = build_pagination(opts)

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

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.query_risks(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end

  @doc """
  Gets a single risk by ID or hash.

  Provide either `:id` or `:hash` (not both). If both are provided,
  the server will use whichever is non-default.

  ## Options

  | Option  | Type               | Default | Description        |
  |---------|--------------------|---------|--------------------|
  | `:id`   | `non_neg_integer()` | `0`   | Risk ID            |
  | `:hash` | `String.t()`       | `""`   | Risk hash          |

  ## Returns

    - `{:ok, map()}` — the risk record with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, risk} = ExYak.Risks.fetch(id: 42)
  """
  @spec fetch(fetch_opts()) :: {:ok, map()} | {:error, term()}
  def fetch(opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.QueryRiskRequest{
      Id: Keyword.get(opts, :id, 0),
      Hash: Keyword.get(opts, :hash, "")
    }

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.query_risk(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end

  @doc """
  Deletes a risk by ID.

  ## Returns

    - `{:ok, %{ok: boolean(), reason: String.t()}}` — general response
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Risks.delete(42)
  """
  @spec delete(integer()) :: {:ok, map()} | {:error, term()}
  def delete(id) when is_integer(id) do
    req = %ExYak.Generated.Ypb.DeleteRiskRequest{Id: id}

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.delete_risk(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end

  @doc """
  Sets tags for a risk.

  ## Options

  | Option  | Type               | Default | Description          |
  |---------|--------------------|---------|----------------------|
  | `:id`   | `non_neg_integer()` | `0`   | Risk ID              |
  | `:hash` | `String.t()`       | `""`   | Risk hash (alternative to id) |
  | `:tags` | `[String.t()]`     | `[]`   | Tags to set           |

  ## Returns

    - `{:ok, %{ok: boolean(), reason: String.t()}}` — general response
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Risks.set_tag(id: 42, tags: ["confirmed", "critical"])
  """
  @spec set_tag(tag_opts()) :: {:ok, map()} | {:error, term()}
  def set_tag(opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.SetTagForRiskRequest{
      Id: Keyword.get(opts, :id, 0),
      Hash: Keyword.get(opts, :hash, ""),
      Tags: Keyword.get(opts, :tags, [])
    }

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.set_tag_for_risk(channel, req) do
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
