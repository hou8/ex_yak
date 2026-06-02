defmodule ExYak.Integration.PayloadsTest do
  use ExYak.Integration.Case

  test "save_stream returns a stream for text payload", %{channel: ch} do
    group_name = "test-payloads-#{System.unique_integer([:positive])}"
    {:ok, stream} =
      ExYak.Payloads.save_stream(ch,
        content: "admin\ntest\nuser\n",
        group: group_name,
        is_new: true
      )

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "save_stream with default opts returns error", %{channel: ch} do
    assert {:error, %GRPC.RPCError{message: "content is empty"}} = ExYak.Payloads.save_stream(ch, [])
  end

  test "save_stream with is_file flag", %{channel: ch} do
    temp_file = "/tmp/test_payload_#{System.unique_integer([:positive])}.txt"
    File.write!(temp_file, "line1\nline2\n")
    on_exit(fn -> File.rm(temp_file) end)

    group_name = "test-file-payload-#{System.unique_integer([:positive])}"
    {:ok, stream} =
      ExYak.Payloads.save_stream(ch,
        is_file: true,
        file_names: [temp_file],
        folder: "/tmp",
        group: group_name,
        is_new: true
      )

    # Consume stream to ensure operation is executed
    _ = Enum.to_list(stream)

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "read_file returns a stream", %{channel: ch} do
    {:ok, stream} = ExYak.Payloads.read_file(ch, path: "/etc/hostname")

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "read_file with buf_size option", %{channel: ch} do
    {:ok, stream} = ExYak.Payloads.read_file(ch, path: "/etc/hostname", buf_size: 4096)

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "read_file with default opts returns error", %{channel: ch} do
    assert {:error, %GRPC.RPCError{message: "read file error: open : no such file or directory"}} =
             ExYak.Payloads.read_file(ch, [])
  end
end
