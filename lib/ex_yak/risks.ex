defmodule ExYak.Risks do
  @moduledoc """
  Client for Yaklang Risks/Findings (vulnerability) APIs.

  Query, inspect, tag, and delete vulnerability findings discovered by
  the Yaklang engine during scanning and fuzzing.

  ## Examples

      # List all risks
      {:ok, resp} = ExYak.Risks.list(channel)

      # Filter by severity
      {:ok, resp} = ExYak.Risks.list(channel, severity: "high")

      # Filter by risk type and search
      {:ok, resp} = ExYak.Risks.list(channel, risk_type: "sql-injection", search: "login")

      # Get a single risk by ID
      {:ok, risk} = ExYak.Risks.fetch(channel, id: 42)

      # Get a single risk by hash
      {:ok, risk} = ExYak.Risks.fetch(channel, hash: "abc123def456")

      # Tag a risk
      {:ok, resp} = ExYak.Risks.set_tag(channel, id: 42, tags: ["confirmed", "critical"])

      # Delete a risk
      {:ok, resp} = ExYak.Risks.delete(channel, 42)
  """

  alias ExYak.Generated.Ypb.Yak.Stub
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

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `opts` — keyword list of query options (see `t:query_opts/0`)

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

  ## Risk key fields

  | Field              | Type        | Description                       |
  |--------------------|-------------|-----------------------------------|
  | `:id`              | `integer()` | Risk ID                         |
  | `:hash`            | `String.t()`| Unique risk hash                  |
  | `:title`           | `String.t()`| Vulnerability title               |
  | `:title_verbose`   | `String.t()`| Human-readable title              |
  | `:risk_type`       | `String.t()`| Vulnerability type                |
  | `:risk_type_verbose`| `String.t()`| Human-readable type             |
  | `:severity`        | `String.t()`| Severity level                    |
  | `:url`             | `String.t()`| Affected URL                      |
  | `:host`            | `String.t()`| Affected host                     |
  | `:ip`              | `String.t()`| Affected IP address               |
  | `:port`            | `integer()` | Affected port                     |
  | `:payload`         | `String.t()`| Proof-of-concept payload           |
  | `:parameter`       | `String.t()`| Affected parameter                 |
  | `:details`         | `String.t()`| Detailed description              |
  | `:description`     | `String.t()`| Vulnerability description         |
  | `:solution`        | `String.t()`| Remediation guidance              |
  | `:request`         | `binary()`  | Raw request bytes                 |
  | `:response`        | `binary()`  | Raw response bytes                |
  | `:tags`            | `String.t()`| Comma-separated tags              |
  | `:cve`             | `String.t()`| Associated CVE (if any)          |
  | `:waiting_verified`| `boolean()` | Awaiting manual verification     |
  | `:created_at`      | `integer()` | Unix timestamp                    |

  ## Examples

      {:ok, resp} = ExYak.Risks.list(channel, severity: "high")
      Enum.each(resp.data, fn risk ->
        # risk[:title] => "SQL Injection in /api/login"
        # risk[:severity] => "high"
        # risk[:url] => "https://example.com/api/login"
      end)
  """
  @spec list(GRPC.Channel.t(), query_opts()) :: {:ok, map()} | {:error, term()}
  def list(channel, opts \\ []) do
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

    with {:ok, resp} <- Stub.query_risks(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  @doc """
  Gets a single risk by ID or hash.

  Provide either `:id` or `:hash` (not both). If both are provided,
  the server will use whichever is non-default.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `opts` — keyword list with `:id` or `:hash` (see `t:fetch_opts/0`)

  ## Options

  | Option  | Type               | Default | Description        |
  |---------|--------------------|---------|--------------------|
  | `:id`   | `non_neg_integer()` | `0`   | Risk ID            |
  | `:hash` | `String.t()`       | `""`   | Risk hash          |

  ## Returns

    - `{:ok, map()}` — the risk record with snake_case keys
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, risk} = ExYak.Risks.fetch(channel, id: 42)
      {:ok, risk} = ExYak.Risks.fetch(channel, hash: "abc123def456")
  """
  @spec fetch(GRPC.Channel.t(), fetch_opts()) :: {:ok, map()} | {:error, term()}
  def fetch(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.QueryRiskRequest{
      Id: Keyword.get(opts, :id, 0),
      Hash: Keyword.get(opts, :hash, "")
    }

    with {:ok, resp} <- Stub.query_risk(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  @doc """
  Deletes a risk by ID.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `id` — the risk ID to delete

  ## Returns

    - `{:ok, %{ok: boolean(), reason: String.t()}}` — general response
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Risks.delete(channel, 42)
  """
  @spec delete(GRPC.Channel.t(), integer()) :: {:ok, map()} | {:error, term()}
  def delete(channel, id) when is_integer(id) do
    req = %ExYak.Generated.Ypb.DeleteRiskRequest{Id: id}

    with {:ok, resp} <- Stub.delete_risk(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  @doc """
  Sets tags for a risk.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `opts` — keyword list of tag options (see `t:tag_opts/0`)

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

      {:ok, resp} = ExYak.Risks.set_tag(channel, id: 42, tags: ["confirmed", "critical"])
  """
  @spec set_tag(GRPC.Channel.t(), tag_opts()) :: {:ok, map()} | {:error, term()}
  def set_tag(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.SetTagForRiskRequest{
      Id: Keyword.get(opts, :id, 0),
      Hash: Keyword.get(opts, :hash, ""),
      Tags: Keyword.get(opts, :tags, [])
    }

    with {:ok, resp} <- Stub.set_tag_for_risk(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end

  defp build_pagination(opts) do
    kw = Keyword.get(opts, :pagination, [])

    %ExYak.Generated.Ypb.Paging{
      Page: Keyword.get(kw, :page, 1),
      Limit: Keyword.get(kw, :limit, 50)
    }
  end
end
