defmodule ExYak.Integration.FuzzerTest do
  use ExYak.Integration.Case

  test "run returns a stream for valid request", %{channel: ch} do
    raw = "GET / HTTP/1.1\r\nHost: example.com\r\n\r\n"
    {:ok, stream} = ExYak.Fuzzer.run(ch, request: raw, concurrency: 1, timeout: 5.0)

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "run consumes responses from stream for valid request", %{channel: ch} do
    raw = "GET / HTTP/1.1\r\nHost: example.com\r\n\r\n"
    {:ok, stream} = ExYak.Fuzzer.run(ch, request: raw, concurrency: 1, timeout: 5.0)

    results = Enum.take(stream, 1)
    assert length(results) == 1

    assert [{:ok, resp}] = results
    assert is_map(resp)
    assert Map.has_key?(resp, :status_code)
    assert Map.has_key?(resp, :response_raw)
  end

  test "run with empty request defaults returns error", %{channel: ch} do
    assert {:error, %GRPC.RPCError{message: "empty request is not allowed"}} =
             ExYak.Fuzzer.run(ch, [])
  end

  test "list_history returns paginated results", %{channel: ch} do
    {:ok, resp} = ExYak.Fuzzer.list_history(ch, pagination: [page: 1, limit: 10])
    assert is_map(resp)
  end

  test "list_history with default opts", %{channel: ch} do
    {:ok, resp} = ExYak.Fuzzer.list_history(ch)
    assert is_map(resp)
  end

  test "delete_history with non-existent id returns response", %{channel: ch} do
    {:ok, resp} = ExYak.Fuzzer.delete_history(ch, 999_999)
    assert is_map(resp)
  end
end
