defmodule ExYak.Integration.FuzzerTest do
  use ExYak.Integration.Case

  test "run returns a stream for valid request" do
    raw = "GET / HTTP/1.1\r\nHost: example.com\r\n\r\n"
    {:ok, stream} = ExYak.Fuzzer.run(request: raw, concurrency: 1, timeout: 5.0)

    assert is_struct(stream, Stream) or is_function(stream, 2) or
             match?(%GRPC.Client.Stream{}, stream)
  end

  test "run consumes responses from stream for valid request" do
    raw = "GET / HTTP/1.1\r\nHost: example.com\r\n\r\n"
    {:ok, stream} = ExYak.Fuzzer.run(request: raw, concurrency: 1, timeout: 5.0)

    results = Enum.take(stream, 1)
    assert length(results) == 1

    assert [{:ok, resp}] = results
    assert is_map(resp)
    assert Map.has_key?(resp, :status_code)
    assert Map.has_key?(resp, :response_raw)
  end

  test "run with empty request defaults returns error" do
    assert {:error, %GRPC.RPCError{message: "empty request is not allowed"}} =
             ExYak.Fuzzer.run([])
  end

  test "list_history returns paginated results" do
    {:ok, resp} = ExYak.Fuzzer.list_history(pagination: [page: 1, limit: 10])
    assert is_map(resp)
  end

  test "list_history with default opts" do
    {:ok, resp} = ExYak.Fuzzer.list_history()
    assert is_map(resp)
  end

  test "delete_history with non-existent id returns response" do
    {:ok, resp} = ExYak.Fuzzer.delete_history(999_999)
    assert is_map(resp)
  end
end
