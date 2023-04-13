defmodule Ttt.Games.Game.DynamicGameSupervisor do
  use DynamicSupervisor

  alias Ttt.Games.Game.{GameServer, GameSupervisor}

  def start_link(args \\ []) do
    DynamicSupervisor.start_link(__MODULE__, args, name: __MODULE__)
  end

  @impl true
  def init(args) do
    DynamicSupervisor.init(strategy: :one_for_one)
  end

  def start_game_server(game_name, player_1) do
    DynamicSupervisor.start_child(
      __MODULE__,
      {GameSupervisor, game_name: game_name, player_1: player_1}
    )
  end

  def stop_game_server(game_name) do
    pid = GameSupervisor.whereis(game_name)
    DynamicSupervisor.terminate_child(__MODULE__, pid)
  end
end
