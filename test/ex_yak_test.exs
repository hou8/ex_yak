defmodule ExYakTest do
  use ExUnit.Case
  doctest ExYak

  test "greets the world" do
    assert ExYak.hello() == :world
  end
end
