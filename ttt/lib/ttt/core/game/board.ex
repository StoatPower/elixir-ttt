defmodule Ttt.Core.Game.Board do
  alias Ttt.Core.Game.{Cell, Player}

  def new() do
    range = 0..2
    board =
      for x <- range do
        for y <- range do
          Cell.new(x, y)
        end
      end
      |> Enum.concat()
      |> Enum.into(Map.new(), &(&1))
  end

  def update(board, %Player{marker: marker}, {x, y} = key)
      when is_map(board) and is_integer(x) and is_integer(y) do
    board
    |> Map.put(key, marker)
  end
end
