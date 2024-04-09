defmodule LiveBingo.Caller do
  alias LiveBingo.Caller.Game
  alias LiveBingo.Caller



def subscribe() do
  Phoenix.PubSub.subscribe(LiveBingoAam1122.PubSub, "cs290")
end

def start_game(count) do
  game = Game.new_game(count)
  |> broadcast(:new_game_started)
  game

end
# def occured(game) do
#   game.incidents
#     |> Enum.filter(fn i -> i.occurred != false end)
# end

def occurred(game) do
  game.incidents
  |> Enum.filter(& &1.occurred)
end


def toggle_incident(game, incident_id, user) do
  updated_incidents =
    Enum.map(game.incidents, fn i -> if i.id == incident_id,
    do: Map.put(i, :occurred, !i.occurred),
    else: i end)

  updated_game = %Game{incidents: updated_incidents}

  maybe_broadcast(updated_game, :victory, user.email)

end

# def toggle_incident(game, incident_id, user) do
#   {:ok, Game.toggle_incident(game, incident_id)}
#   |> maybe_broadcast(:victory, user)
# end


def victorious(game) do
  Game.victorious(game)
end

def update_game(incidents, incident_id) do
  Enum.map(incidents, fn i -> if i.id == incident_id, do: Map.put(i, :occurred, true), else: i end)
end


def broadcast(game, :new_game_started = tag) do
  Phoenix.PubSub.broadcast(
  LiveBingoAam1122.PubSub,
  "cs290",
  tag
  )
  game
  end
  def maybe_broadcast(game, :victory = tag, user_email) do
    case Caller.victorious(game) do
      false -> game
      true ->
          email = user_email
          Phoenix.PubSub.broadcast(LiveBingoAam1122.PubSub, "cs290", {tag, email})
          game
        end
      end

end
