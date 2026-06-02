defmodule ExYak.Integration.MITMTest do
  use ExYak.Integration.Case

  test "list_replacer_rules returns response", %{channel: ch} do
    {:ok, resp} = ExYak.MITM.list_replacer_rules(ch)
    assert is_map(resp)
  end

  test "list_replacer_rules with keyword filter", %{channel: ch} do
    {:ok, resp} = ExYak.MITM.list_replacer_rules(ch, keyword: "header")
    assert is_map(resp)
  end

  test "fetch_current_rules returns response", %{channel: ch} do
    {:ok, resp} = ExYak.MITM.fetch_current_rules(ch)
    assert is_map(resp)
  end

  test "put_current_rules round-trip", %{channel: ch} do
    {:ok, rules} = ExYak.MITM.fetch_current_rules(ch)
    {:ok, resp} = ExYak.MITM.put_current_rules(ch, rules)
    assert is_map(resp)
  end
end
