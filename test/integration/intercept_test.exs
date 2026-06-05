defmodule ExYak.Integration.InterceptTest do
  use ExYak.Integration.Case

  test "start returns a bidi stream" do
    result = ExYak.Intercept.start()

    assert match?(%GRPC.Client.Stream{}, result) or match?({:ok, _}, result) or
             is_struct(result, Stream)
  end

  test "set_hijack_filter returns response" do
    {:ok, resp} =
      ExYak.Intercept.set_hijack_filter(
        include_hosts: ["example.com"],
        exclude_suffixes: [".png", ".jpg"]
      )

    assert is_map(resp)
  end

  test "set_hijack_filter with empty opts" do
    {:ok, resp} = ExYak.Intercept.set_hijack_filter([])
    assert is_map(resp)
  end

  test "set_hijack_filter with exclude_hosts" do
    {:ok, resp} =
      ExYak.Intercept.set_hijack_filter(
        exclude_hosts: ["cdn.example.com"],
        include_hosts: [],
        exclude_suffixes: []
      )

    assert is_map(resp)
  end
end
