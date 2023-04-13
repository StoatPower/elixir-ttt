defmodule Ttt.Games do
  @moduledoc """
  The Games context.
  """

  alias Ttt.Core.Game
  alias Ttt.Games.Game.{DynamicGameSupervisor, GameServer, GameRegistry}

  def list_games do
    list_games_in_registry
    |> Enum.filter(fn %{key: key} -> String.contains?(key, "-server") end)
    |> Enum.with_index()
    |> Enum.map(fn {%{key: key}, index} -> %{id: index, game: String.replace(key, "-server", "")} end)
  end

  def new_game(game_name, player) do
    {:ok, pid} = DynamicGameSupervisor.start_game_server(game_name, player)
    {:ok, game_name, pid}
  end

  def stop_game(game_name) do
    DynamicGameSupervisor.stop_game_server(game_name)
  end

  def join_game(game_name, player) do
    with {:ok, game_server} <- get_running_game(game_name) do
      game_server.join_game(game_name, player)
    end
  end

  def get_game(game_name) do
    with {:ok, game_server} <- get_running_game(game_name) do
      game_server.get_game(game_name)
    end
  end

  def start_game(game_name) do
    with {:ok, game_server} <- get_running_game(game_name) do
      game_server.start_game(game_name)
    end
  end

  @doc """
  Creates a game.

  ## Examples

      iex> create_game(%{field: value})
      {:ok, %Game{}}

      iex> create_game(%{field: bad_value})
      {:error, ...}

  """
  def create_game(attrs \\ %{}) do
    raise "TODO"
  end

  @doc """
  Updates a game.

  ## Examples

      iex> update_game(game, %{field: new_value})
      {:ok, %Game{}}

      iex> update_game(game, %{field: bad_value})
      {:error, ...}

  """
  def update_game(%Game{} = game, attrs) do
    raise "TODO"
  end

  @doc """
  Deletes a Game.

  ## Examples

      iex> delete_game(game)
      {:ok, %Game{}}

      iex> delete_game(game)
      {:error, ...}

  """
  def delete_game(%Game{} = game) do
    raise "TODO"
  end

  @doc """
  Returns a data structure for tracking game changes.

  ## Examples

      iex> change_game(game)
      %Todo{...}

  """
  def change_game(%Game{} = game, _attrs \\ %{}) do
    raise "TODO"
  end

  def list_games_in_registry do
    match_all = {:"$1", :"$2", :_}

    map_result = [
      %{
        key: :"$1",
        pid: :"$2"
      }
    ]

    Registry.select(GameRegistry, [{match_all, [], map_result}])
  end

  defp get_running_game(game_name) when is_binary(game_name) do
    case Registry.lookup(GameRegistry, "#{game_name}-server") do
      [{pid, _}] ->
        {:ok, GameServer}

      _ ->
        {:error, "couldn't find game: #{game_name}"}
    end
  end
end
