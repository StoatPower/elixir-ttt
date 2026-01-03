defmodule Ttt.Games.Game.GameServer do
  use GenServer

  alias Ttt.Core.Game
  alias Ttt.Games.Game.GameRegistry

  defstruct ~w(id name game)a

  @type t :: %__MODULE__{
    id: binary(),
    name: binary(),
    game: Game.t()
  }

  ###
  ### API
  ###

  def start(init_args \\ []) do
    game_name = Keyword.fetch!(init_args, :game_name)
    player_1 = Keyword.fetch!(init_args, :player_1)
    player_2 = Keyword.get(init_args, :player_2)

    GenServer.start(__MODULE__, init_args, name: via(game_name))
  end

  def start_link(init_args \\ []) do
    game_name = Keyword.fetch!(init_args, :game_name)
    player_1 = Keyword.fetch!(init_args, :player_1)
    player_2 = Keyword.get(init_args, :player_2)

    GenServer.start_link(__MODULE__, init_args, name: via(game_name))
  end

  def join_game(game_name, player_id) do
    GenServer.call(whereis(game_name), {:join_game, player_id})
  end

  def get_game(game_name) do
    GenServer.call(whereis(game_name), :get_game)
  end

  def start_game(game_name) do
    GenServer.call(whereis(game_name), :start_game)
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

    player_1 = Keyword.fetch!(init_args, :player_1)
    player_2 = Keyword.get(init_args, :player_2)

    {:ok, Game.new(player_1: player_1, player_2: player_2)}
  end

  @impl true
  def handle_call({:join_game, player_id}, _from, %Game{} = state) do
    case Game.join(state, player_id) do
      {:ok, new_state} ->
        {:reply, :ok, new_state}

      {:error, reason} ->
        {:reply, {:error, reason}, state}
    end
  end

  @impl true
  def handle_call(:get_game, _from, %Game{} = state) do
    {:reply, state, state}
  end

  @impl true
  def handle_call(:start_game, _from, %Game{} = state) do
    case Game.start(state) do
      {:ok, new_state} ->
        {:reply, {:ok, new_state.state}, new_state}

      {:error, reason} ->
        {:reply, {:error, reason}, state}
    end
  end


  ###
  ### Private Helpers
  ###

  defp key(game_name), do: "#{game_name}-server"

  defp via(game_name) do
    {:via, Registry, {GameRegistry, key(game_name)}}
  end

  defp random_game_id() do
    :crypto.strong_rand_bytes(5)
    |> Base.url_encode64(padding: false)
  end
end
