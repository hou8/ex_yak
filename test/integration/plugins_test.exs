defmodule ExYak.Integration.PluginsTest do
  use ExYak.Integration.Case

  test "debug returns a stream" do
    {:ok, stream} =
      ExYak.Plugins.debug(
        code: "println('hello from yak')",
        type: "yak"
      )

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "debug with params" do
    {:ok, stream} =
      ExYak.Plugins.debug(
        code: "println('test')",
        type: "yak",
        params: [{"key", "value"}]
      )

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "debug with default opts" do
    {:ok, stream} = ExYak.Plugins.debug([])

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "list returns plugin response" do
    {:ok, resp} = ExYak.Plugins.list()
    assert is_map(resp)
  end

  test "list with keyword filter" do
    {:ok, resp} = ExYak.Plugins.list(keyword: "scan")
    assert is_map(resp)
  end

  test "list with type filter" do
    {:ok, resp} = ExYak.Plugins.list(type: "yak")
    assert is_map(resp)
  end

  test "list with pagination" do
    {:ok, resp} = ExYak.Plugins.list(pagination: [page: 1, limit: 5])
    assert is_map(resp)
  end

  test "list with tags filter" do
    {:ok, resp} = ExYak.Plugins.list(tags: ["mitm"])
    assert is_map(resp)
  end

  test "set_group returns response" do
    {:ok, resp} = ExYak.Plugins.set_group("test-group")
    assert is_map(resp)
  end

  test "download_by_uuid returns response for invalid uuid" do
    assert {:error, %GRPC.RPCError{}} =
             ExYak.Plugins.download_by_uuid("00000000-0000-0000-0000-000000000000")
  end

  test "download_by_uuid returns response for valid uuid" do
    {:ok, resp} = ExYak.Plugins.list()
    assert is_list(resp[:data])

    valid_uuid =
      case Enum.find(resp[:data], fn p -> p[:online_id] > 0 and not p[:is_core_plugin] end) do
        plugin when is_map(plugin) ->
          plugin[:uuid]

        nil ->
          # Fallback to a known online plugin UUID if none found in list
          "e0f21cb3-ebd9-494f-bd21-3beed887979b"
      end

    {:ok, download_resp} = ExYak.Plugins.download_by_uuid(valid_uuid)
    assert is_map(download_resp)
  end
end
