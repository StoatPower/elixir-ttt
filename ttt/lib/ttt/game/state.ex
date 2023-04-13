defmodule Ttt.Game.State do
  alias Ttt.Game.Player

  @max_turns 9

  @enforce_keys [:status]
  defstruct ~w(status player turns)a

  @type t :: %__MODULE__{
    status: :unstarted | :in_progress | :drawn | :won_by,
    player: Player.t() | nil,
    turns: non_neg_integer()
  }

  def new() do
    %__MODULE__{
      status: :unstarted,
      player: nil,
      turns: 0
    }
  end

  def set_next_turn(%__MODULE__{status: :unstarted}, %Player{} = player) do
    %__MODULE__{
      status: :in_progress,
      player: player,
      turns: 1
    }
  end

  def set_next_turn(%__MODULE__{status: :in_progress} = state, %Player{} = player) do
    %__MODULE__{state | player: player, turns: state.turns + 1}
  end

  def set_drawn(%__MODULE__{status: :in_progress} = state)
      when state.turns >= @max_turns do
    %__MODULE__{state | status: :drawn, player: nil}
  end

  def set_won_by(%__MODULE__{status: :in_progress} = state, %Player{} = player)
      when state.turns <= @max_turns do
    %__MODULE__{state | status: :won_by, player: player}
  end
end
