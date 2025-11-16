defmodule BjjcoachMcpServerTest do
  use ExUnit.Case
  doctest BjjcoachMcpServer

  test "greets the world" do
    assert BjjcoachMcpServer.hello() == :world
  end
end
