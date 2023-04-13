defmodule Ttt.Core.Game do
  alias Ttt.Core.Game.{Board, Player, State}

  @enforce_keys [:board, :state]
  defstruct ~w(board state player_1 player_2)a

  @type t :: %__MODULE__{
    board: map() | nil,
    state: State.t(),
    player_1: Player.t() | nil,
    player_2: Player.t() | nil
  }

  def new(opts \\ []) do
    player_1 = Keyword.get(opts, :player_1)
    player_2 = Keyword.get(opts, :player_2)

    %__MODULE__{
      board: Board.new(),
      state: State.new(),
      player_1: Player.new(player_1, :x),
      player_2: Player.new(player_2, :y)
    }
  end

  def join(%__MODULE__{player_1: nil} = game, player) do
    new_player = Player.new(player, :x)
    {:ok, %__MODULE__{game | player_1: new_player}}
  end

  def join(%__MODULE__{player_2: nil} = game, player) do
    new_player = Player.new(player, :o)
    {:ok, %__MODULE__{game | player_2: new_player}}
  end

  def join(_game, _player) do
    {:error, "max players"}
  end

  def start(%__MODULE__{} = game) do
    with {:ok, state} <- State.set_next_turn(game.state, game.player_1) do
      {:ok, %__MODULE__{game | state: state}}
    end
  end
end
