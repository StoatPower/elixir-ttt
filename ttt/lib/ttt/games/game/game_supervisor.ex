defmodule Ttt.Games.Game.GameSupervisor do
  use Supervisor

  alias Ttt.Games.Game.{GameRegistry, GameServer}

  ###
  ### API
  ###

  def start_link(init_args \\ []) do
    game_name = Keyword.fetch!(init_args, :game_name)

    Supervisor.start_link(__MODULE__, init_args, name: via(game_name))
  end

  def whereis(game_name) do
    results = Registry.lookup(GameRegistry, key(game_name))

    case List.first(results) do
      {pid, _} ->
        pid

      _ ->
        nil
    end
  end

  ###
  ### SERVER CALLBACKS
  ###

  @impl true
  def init(init_args) do
    children = [
      {GameServer, init_args}
    ]

    opts = [strategy: :one_for_one]
    Supervisor.init(children, opts)
  end

  ###
  ### PRIVATE HELPERS
  ###

  defp key(game_name), do: "#{game_name}-sup"

  defp via(game_name) do
    {:via, Registry, {GameRegistry, key(game_name)}}
  end
end
