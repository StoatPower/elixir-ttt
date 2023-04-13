defmodule Ttt.Game.Player do
  alias Ttt.Game.Marker

  @enforce_keys [:id, :marker]
  defstruct ~w(id marker)a

  @type t :: %__MODULE__{
    id: binary() | pid(),
    marker: Marker.t()
  }
end
