defmodule ExYak.Sitemap do
  @moduledoc """
  Client for Yaklang Sitemap API.

  Generates website tree structures from target URLs,
  useful for understanding site structure during reconnaissance.

  ## Examples

      # Generate sitemap for a single target
      {:ok, resp} = ExYak.Sitemap.generate("https://example.com")

      # Generate sitemap for multiple targets
      {:ok, resp} = ExYak.Sitemap.generate("https://example.com,https://test.example.com")
  """

  alias ExYak.Generated.Ypb.Yak.Stub
  alias ExYak.Pool
  alias ExYak.Response

  @doc """
  Generates a website tree from target URLs.

  Crawls the specified targets and returns a tree structure
  representing the site's URL hierarchy.

  ## Parameters

    - `targets` — comma-separated target URLs

  ## Returns

    - `{:ok, map()}` — with fields:
      - `:tree_data_json` — JSON-encoded tree data (`binary()`)
    - `{:error, reason}` — request failure

  ## Examples

      {:ok, resp} = ExYak.Sitemap.generate("https://example.com")
  """
  @spec generate(String.t()) :: {:ok, map()} | {:error, term()}
  def generate(targets) when is_binary(targets) do
    req = %ExYak.Generated.Ypb.GenerateWebsiteTreeRequest{Targets: targets}

    Pool.checkout(fn channel ->
      with {:ok, resp} <- Stub.generate_website_tree(channel, req) do
        {:ok, Response.to_snake_case(resp)}
      end
    end)
  end
end
