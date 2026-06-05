defmodule ExYak.Payloads do
  @moduledoc """
  Client for Yaklang Payload/Files APIs.

  Save and read payloads (or files) on the Yaklang engine.
  Both operations use server-streaming gRPC for progress tracking
  and chunked data transfer.

  ## Examples

      # Save a text payload to a group
      {:ok, stream} = ExYak.Payloads.save_stream(
        content: "payload1\\npayload2\\npayload3",
        group: "my-payloads"
      )

      # Save files
      {:ok, stream} = ExYak.Payloads.save_stream(
        is_file: true,
        file_names: ["wordlist.txt"],
        folder: "/path/to/files"
      )

      # Read a file from the engine
      {:ok, stream} = ExYak.Payloads.read_file(path: "/tmp/data.txt")
  """

  alias ExYak.Generated.Ypb.Yak.Stub
  alias ExYak.Pool
  alias ExYak.Response

  @type save_opts :: [
          is_file: boolean(),
          group: String.t(),
          content: String.t(),
          file_names: [String.t()],
          folder: String.t(),
          is_new: boolean()
        ]

  @type read_file_opts :: [
          path: String.t(),
          buf_size: non_neg_integer(),
          file_system: String.t()
        ]

  @doc """
  Saves a payload or file via server streaming.

  ## Options

  | Option       | Type           | Default | Description                        |
  |--------------|----------------|---------|------------------------------------|
  | `:is_file`   | `boolean()`    | `false` | Whether saving files (vs text payload) |
  | `:group`     | `String.t()`   | `""`    | Payload group name                  |
  | `:content`   | `String.t()`   | `""`    | Text payload content (one per line)  |
  | `:file_names`| `[String.t()]` | `[]`    | File names to save                  |
  | `:folder`    | `String.t()`   | `""`    | Source folder path                   |

  ## Returns

    - `{:ok, stream}` — server stream of maps with snake_case keys

  ## Examples

      {:ok, stream} = ExYak.Payloads.save_stream(content: "admin\\ntest\\nuser", group: "usernames")
      results = Enum.to_list(stream)
  """
  @spec save_stream(save_opts()) :: {:ok, Enumerable.t()} | {:error, term()}
  def save_stream(opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.SavePayloadRequest{
      IsFile: Keyword.get(opts, :is_file, false),
      Group: Keyword.get(opts, :group, ""),
      Content: Keyword.get(opts, :content, ""),
      FileName: Keyword.get(opts, :file_names, []),
      Folder: Keyword.get(opts, :folder, ""),
      IsNew: Keyword.get(opts, :is_new, false)
    }

    Pool.checkout(fn channel ->
      with {:ok, stream} <- Stub.save_payload_stream(channel, req) do
        {:ok, Stream.map(stream, &Response.to_snake_case/1)}
      end
    end)
  end

  @doc """
  Reads a file from the Yaklang engine (server streaming).

  ## Options

  | Option        | Type               | Default | Description                |
  |---------------|--------------------|---------|----------------------------|
  | `:path`       | `String.t()`       | `""`    | File path to read          |
  | `:buf_size`   | `non_neg_integer()` | `0`   | Buffer size (0 = default)  |
  | `:file_system`| `String.t()`       | `""`    | File system identifier     |

  ## Returns

    - `{:ok, stream}` — server stream of maps with snake_case keys

  ## Examples

      {:ok, stream} = ExYak.Payloads.read_file(path: "/tmp/output.txt")
      chunks = Enum.to_list(stream)
  """
  @spec read_file(read_file_opts()) :: {:ok, Enumerable.t()} | {:error, term()}
  def read_file(opts) when is_list(opts) do
    req = %ExYak.Generated.Ypb.ReadFileRequest{
      FilePath: Keyword.get(opts, :path, ""),
      BufSize: Keyword.get(opts, :buf_size, 0),
      FileSystem: Keyword.get(opts, :file_system, "")
    }

    Pool.checkout(fn channel ->
      with {:ok, stream} <- Stub.read_file(channel, req) do
        {:ok, Stream.map(stream, &Response.to_snake_case/1)}
      end
    end)
  end
end
