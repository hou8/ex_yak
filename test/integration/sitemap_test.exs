defmodule ExYak.Integration.SitemapTest do
  use ExYak.Integration.Case

  test "generate returns website tree response" do
    {:ok, resp} = ExYak.Sitemap.generate("https://example.com")
    assert is_map(resp)
  end

  test "generate with multiple targets" do
    {:ok, resp} = ExYak.Sitemap.generate("https://example.com,https://test.example.com")
    assert is_map(resp)
  end

  test "generate with empty targets" do
    {:ok, resp} = ExYak.Sitemap.generate("")
    assert is_map(resp)
  end
end
