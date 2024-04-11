defmodule LiveBingo.Caller.Game do
  defstruct [:incidents]
  alias LiveBingo.Caller.Game
  alias LiveBingo.Caller.Incident
  # YOU WILL WRITE ADDITIONAL FUNCTIONS HERE

  def new_game(incident_count) do
    incidents = Incident.generate_incidents(incident_count)
    {:ok, %LiveBingo.Caller.Game{incidents: incidents}}
  end
  end
