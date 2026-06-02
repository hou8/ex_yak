defmodule ExYak.Integration.PluginsTest do
  use ExYak.Integration.Case

  test "debug returns a stream", %{channel: ch} do
    {:ok, stream} =
      ExYak.Plugins.debug(ch,
        code: "println('hello from yak')",
        type: "yak"
      )

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "debug with params", %{channel: ch} do
    {:ok, stream} =
      ExYak.Plugins.debug(ch,
        code: "println('test')",
        type: "yak",
        params: [{"key", "value"}]
      )

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "debug with default opts", %{channel: ch} do
    {:ok, stream} = ExYak.Plugins.debug(ch, [])

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "list returns plugin response", %{channel: ch} do
    {:ok, resp} = ExYak.Plugins.list(ch)
    assert is_map(resp)
  end

  test "list with keyword filter", %{channel: ch} do
    {:ok, resp} = ExYak.Plugins.list(ch, keyword: "scan")
    assert is_map(resp)
  end

  test "list with type filter", %{channel: ch} do
    {:ok, resp} = ExYak.Plugins.list(ch, type: "yak")
    assert is_map(resp)
  end

  test "list with pagination", %{channel: ch} do
    {:ok, resp} = ExYak.Plugins.list(ch, pagination: [page: 1, limit: 5])
    assert is_map(resp)
  end

  test "list with tags filter", %{channel: ch} do
    {:ok, resp} = ExYak.Plugins.list(ch, tags: ["mitm"])
    assert is_map(resp)
  end

  test "set_group returns response", %{channel: ch} do
    {:ok, resp} = ExYak.Plugins.set_group(ch, "test-group")
    assert is_map(resp)
  end

  test "download_by_uuid returns response for invalid uuid", %{channel: ch} do
    assert {:error, %GRPC.RPCError{}} =
             ExYak.Plugins.download_by_uuid(ch, "00000000-0000-0000-0000-000000000000")
  end

  test "download_by_uuid returns response for valid uuid", %{channel: ch} do
    {:ok, resp} = ExYak.Plugins.list(ch)
    assert is_list(resp[:data])

    valid_uuid =
      case Enum.find(resp[:data], fn p -> p[:online_id] > 0 and not p[:is_core_plugin] end) do
        plugin when is_map(plugin) ->
          plugin[:uuid]

        nil ->
          # Fallback to a known online plugin UUID if none found in list
          "e0f21cb3-ebd9-494f-bd21-3beed887979b"
      end

    {:ok, download_resp} = ExYak.Plugins.download_by_uuid(ch, valid_uuid)
    assert is_map(download_resp)
  end
end
