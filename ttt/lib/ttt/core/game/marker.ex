defmodule Ttt.Core.Game.Marker do
  @type t() :: :x | :o

  defguard valid?(value) when value == :x or value == :o
end
