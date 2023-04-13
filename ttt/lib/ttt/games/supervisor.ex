defmodule Ttt.Games.Supervisor do
  use Supervisor

  def start_link(_) do
    Supervisor.start_link(__MODULE__, :no_args, name: __MODULE__)
  end

  def init(:no_args) do
    children =
      [
        {Registry, keys: :unique, name: Ttt.Games.Game.GameRegistry},
        {Ttt.Games.Game.DynamicGameSupervisor, []}
      ]

    Supervisor.init(children, strategy: :rest_for_one)
  end
end
