defmodule Ttt.Game do
  alias Ttt.{Board, Player, State}

  @enforce_keys [:board, :state]
  defstruct ~w(board state)a

  @type t :: %__MODULE__{
    board: map() | nil,
    state: State.t()
  }

  def new() do
    %Game{
      board: Board.new(),
      state: State.new()
    }
  end

  def start_game(%Game{} = game, %Player{} = player) do
    %Game{game | state: State.set_next_turn(game.state, player)}
  end
end
