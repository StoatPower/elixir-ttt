defmodule Ttt.Core.Game.Player do
  alias Ttt.Core.Game.Marker

  @enforce_keys [:id, :marker]
  defstruct ~w(id marker)a

  @type t :: %__MODULE__{
    id: binary() | pid(),
    marker: Marker.t()
  }

  @spec new(binary() | pid() | nil, Marker.t()) :: Player.t() | nil
  def new(nil, _), do: nil

  def new(id, :x) when is_binary(id) or is_pid(id) do
    do_new(id, :x)
  end

  def new(id, :o)  do
    do_new(id, :o)
  end

  defp do_new(id, marker) when is_binary(id) or is_pid(id) do
    %__MODULE__{
      id: id,
      marker: marker
    }
  end
end
