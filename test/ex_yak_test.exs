defmodule ExYakTest do
  use ExUnit.Case

  test "Response.to_snake_case converts protobuf structs" do
    resp = %ExYak.Generated.Ypb.GeneralResponse{Ok: true, Reason: "done"}
    result = ExYak.Response.to_snake_case(resp)
    assert result == %{ok: true, reason: "done"}
  end

  test "Response.to_snake_case handles nil values" do
    resp = %ExYak.Generated.Ypb.GeneralResponse{Ok: true, Reason: nil}
    result = ExYak.Response.to_snake_case(resp)
    assert result == %{ok: true}
  end

  test "Response.to_snake_case handles nested lists" do
    resp = [
      %ExYak.Generated.Ypb.GeneralResponse{Ok: true, Reason: "a"},
      %ExYak.Generated.Ypb.GeneralResponse{Ok: false, Reason: "b"}
    ]

    result = ExYak.Response.to_snake_case(resp)
    assert length(result) == 2
    assert Enum.at(result, 0) == %{ok: true, reason: "a"}
    assert Enum.at(result, 1) == %{ok: false, reason: "b"}
  end
end
