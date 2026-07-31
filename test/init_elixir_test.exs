defmodule InitElixirTest do
  use ExUnit.Case
  doctest InitElixir

  test "greets the world" do
    assert InitElixir.hello() == :world
  end
end
