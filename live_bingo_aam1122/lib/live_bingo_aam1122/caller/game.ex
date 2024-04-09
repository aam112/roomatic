defmodule LiveBingo.Caller.Game do
  defstruct [:incidents, :user_id]
  alias LiveBingo.Caller.Game
  alias LiveBingo.Caller.Incident

  def new_game(count) do
    %Game{incidents: Incident.generate_incidents(count)}
  end

  def toggle_incident(game, incident_id) do
    updated_incidents = Enum.map(game.incidents, fn i -> toggle_matching_incident(i, incident_id) end)
    %Game{incidents: updated_incidents}
  end

  def toggle_matching_incident(incident, id) when id == incident.id, do: Incident.toggle(incident)
  def toggle_matching_incident(incident, _), do: incident

  # def victorious(game) do
  #   game.incidents
  #   |> Enum.filter(&(&1.occurred == false))
  #   |> Enum.empty?
  # end
  def victorious(game) do
    Enum.all?(game.incidents, &(&1.occurred))
  end



end
