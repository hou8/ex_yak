defmodule ExYak.Integration.MITMTest do
  use ExYak.Integration.Case

  test "list_replacer_rules returns response" do
    {:ok, resp} = ExYak.MITM.list_replacer_rules()
    assert is_map(resp)
  end

  test "list_replacer_rules with keyword filter" do
    {:ok, resp} = ExYak.MITM.list_replacer_rules(keyword: "header")
    assert is_map(resp)
  end

  test "fetch_current_rules returns response" do
    {:ok, resp} = ExYak.MITM.fetch_current_rules()
    assert is_map(resp)
  end

  test "put_current_rules round-trip" do
    {:ok, rules} = ExYak.MITM.fetch_current_rules()
    {:ok, resp} = ExYak.MITM.put_current_rules(rules)
    assert is_map(resp)
  end
end
