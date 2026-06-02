defmodule ExYak.Integration.InterceptTest do
  use ExYak.Integration.Case

  test "start returns a bidi stream", %{channel: ch} do
    result = ExYak.Intercept.start(ch)

    assert match?(%GRPC.Client.Stream{}, result) or match?({:ok, _}, result) or
             is_struct(result, Stream)
  end

  test "set_hijack_filter returns response", %{channel: ch} do
    {:ok, resp} =
      ExYak.Intercept.set_hijack_filter(ch,
        include_hosts: ["example.com"],
        exclude_suffixes: [".png", ".jpg"]
      )

    assert is_map(resp)
  end

  test "set_hijack_filter with empty opts", %{channel: ch} do
    {:ok, resp} = ExYak.Intercept.set_hijack_filter(ch, [])
    assert is_map(resp)
  end

  test "set_hijack_filter with exclude_hosts", %{channel: ch} do
    {:ok, resp} =
      ExYak.Intercept.set_hijack_filter(ch,
        exclude_hosts: ["cdn.example.com"],
        include_hosts: [],
        exclude_suffixes: []
      )

    assert is_map(resp)
  end
end
