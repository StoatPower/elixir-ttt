defmodule Ttt.Core.Game.State do
  alias Ttt.Core.Game.Player

  @max_turns 9
  @min_win_turns 5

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

  @spec set_next_turn(t(), Player.t()) :: {:ok, t()} | {:error, term()}
  def set_next_turn(%__MODULE__{status: :unstarted}, %Player{} = player) do
    {:ok, %__MODULE__{
      status: :in_progress,
      player: player
      }
    }
  end

  def set_next_turn(%__MODULE__{status: :in_progress} = state, %Player{} = player)
      when player == state.player do
    {:error, :invalid_turn_order}
  end

  def set_next_turn(%__MODULE__{status: :in_progress} = state, %Player{} = player)
      when state.turns >= @max_turns do
    {:error, :invalid_game_state}
  end

  def set_next_turn(%__MODULE__{status: :in_progress} = state, %Player{} = player) do
    {:ok, %__MODULE__{state | player: player, turns: state.turns + 1} }
  end

  def set_next_turn(%__MODULE__{status: :drawn}, %Player{} = _player) do
    {:error, :game_over}
  end

  def set_next_turn(%__MODULE__{status: :won_by}, %Player{} = _player) do
    {:error, :game_over}
  end

  @spec set_drawn(t()) :: {:ok, t()} | {:error, term()}
  def set_drawn(%__MODULE__{status: :in_progress} = state)
      when state.turns >= @max_turns do
    {:ok, %__MODULE__{state | status: :drawn, player: nil}}
  end

  def set_drawn(%__MODULE__{status: :in_progress} = state) do
    {:error, :draw_impossible}
  end

  def set_drawn(%__MODULE__{status: :unstarted}) do
    {:error, :game_unstarted}
  end

  def set_drawn(%__MODULE__{status: :won_by}) do
    {:error, :game_over}
  end

  @spec set_won_by(t(), Player.t()) :: {:ok, t()} | {:error, term()}
  def set_won_by(%__MODULE__{status: :in_progress} = state, %Player{} = player)
      when state.turns >= @min_win_turns and state.turns <= @max_turns do
    {:ok, %__MODULE__{state | status: :won_by, player: player}}
  end

  def set_won_by(%__MODULE__{status: :in_progress} = state)
      when state.turns < @min_win_turns do
    {:error, :win_impossible}
  end

  def set_won_by(%__MODULE__{status: :in_progress} = state)
      when state.turns > @max_turns do
    {:error, :invalid_game_state}
  end

  def set_won_by(%__MODULE__{status: :unstarted}) do
    {:error, :game_unstarted}
  end

  def set_won_by(%__MODULE__{status: :won_by}) do
    {:error, :game_over}
  end
end
