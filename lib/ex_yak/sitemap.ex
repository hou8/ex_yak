defmodule ExYak.Sitemap do
  @moduledoc """
  Client for Yaklang Sitemap API.

  Generates website tree structures from target URLs,
  useful for understanding site structure during reconnaissance.

  ## Examples

      # Generate sitemap for a single target
      {:ok, resp} = ExYak.Sitemap.generate(channel, "https://example.com")

      # Generate sitemap for multiple targets
      {:ok, resp} = ExYak.Sitemap.generate(channel, "https://example.com,https://test.example.com")
  """

  alias ExYak.Generated.Ypb.Yak.Stub
  alias ExYak.Response

  @doc """
  Generates a website tree from target URLs.

  Crawls the specified targets and returns a tree structure
  representing the site's URL hierarchy.

  ## Parameters

    - `channel` — a connected `GRPC.Channel.t()`
    - `targets` — comma-separated target URLs

  ## Returns

    - `{:ok, map()}` — with fields:
      - `:tree_data_json` — JSON-encoded tree data (`binary()`)
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Sitemap.generate(channel, "https://example.com")
      # resp[:tree_data_json] => JSON bytes representing the website tree
  """
  @spec generate(GRPC.Channel.t(), String.t()) :: {:ok, map()} | {:error, term()}
  def generate(channel, targets) when is_binary(targets) do
    req = %ExYak.Generated.Ypb.GenerateWebsiteTreeRequest{Targets: targets}

    with {:ok, resp} <- Stub.generate_website_tree(channel, req) do
      {:ok, Response.to_snake_case(resp)}
    end
  end
end
