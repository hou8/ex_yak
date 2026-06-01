defmodule ExYak.Payloads do
  @moduledoc """
  Client for Yaklang Payload/Files APIs.
  """

  alias ExYak.Generated.Ypb.Yak.Stub

  @doc "Save a payload (server streaming). Returns {:ok, stream} of SavePayloadProgress."
  @spec save_stream(GRPC.Channel.t(), keyword()) :: {:ok, Enumerable.t()} | {:error, term()}
  def save_stream(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.SavePayloadRequest{
      IsFile: Keyword.get(opts, :is_file, false),
      Group: Keyword.get(opts, :group, ""),
      Content: Keyword.get(opts, :content, ""),
      FileName: Keyword.get(opts, :file_names, []),
      Folder: Keyword.get(opts, :folder, "")
    }

    Stub.save_payload_stream(channel, req)
  end

  @doc "Read a file (server streaming). Returns {:ok, stream} of ReadFileResponse."
  @spec read_file(GRPC.Channel.t(), keyword()) :: {:ok, Enumerable.t()} | {:error, term()}
  def read_file(channel, opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.ReadFileRequest{
      FilePath: Keyword.get(opts, :path, ""),
      BufSize: Keyword.get(opts, :buf_size, 0),
      FileSystem: Keyword.get(opts, :file_system, "")
    }

    Stub.read_file(channel, req)
  end
end
