defmodule Ttt.Core.Game.Cell do
  alias Ttt.Core.Game.Marker

  @type cell() :: {key(), state()}

  @type key() :: {0..2, 0..2}

  @type state() :: {:marked, Marker.t()} | :empty

  def new(x, y) when is_integer(x) and is_integer(y) do
    {{x, y}, :empty}
  end

  def mark({{x, y}, :empty}, {:marked, mark} = state)
      when mark == :x or mark == :o do
    {{x, y}, state}
  end
end
