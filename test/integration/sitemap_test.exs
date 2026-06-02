defmodule ExYak.Integration.SitemapTest do
  use ExYak.Integration.Case

  test "generate returns website tree response", %{channel: ch} do
    {:ok, resp} = ExYak.Sitemap.generate(ch, "https://example.com")
    assert is_map(resp)
  end

  test "generate with multiple targets", %{channel: ch} do
    {:ok, resp} = ExYak.Sitemap.generate(ch, "https://example.com,https://test.example.com")
    assert is_map(resp)
  end

  test "generate with empty targets", %{channel: ch} do
    {:ok, resp} = ExYak.Sitemap.generate(ch, "")
    assert is_map(resp)
  end
end
