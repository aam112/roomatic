defmodule LiveBingoAam112Web.BingoLive do
  use LiveBingoAam112Web, :live_view
  alias LiveBingo.Caller

  def mount(_params, _session, socket) do
    incidents = Caller.Incident.generate_incidents(3)
    socket = assign(socket, incidents: incidents, bingo_win: false)
    {:ok, socket}
  end

  @spec render(any()) :: Phoenix.LiveView.Rendered.t()
  def render(assigns) do
    ~H"""
    <div id="bingo">
    <.button phx-click="new_game" class="float-right">
        New Game
      </.button>
      <h1 class="text-3xl mb-10">
        Lecture Bingo
      </h1>
      <div>
      <ul class="ml-5">
        <li :for={incident <- @incidents} class="mt-3" %>
        <.button phx-click="toggle_incident" phx-value-id={incident.id}
                class={if incident.occurred, do: "bg-blue-500 text-white", else: "" }
            >
              <%= if incident.occurred, do: "Occurred!", else: "Waiting..." %>
            </.button>
            <strong class="ml-2">
                <%= incident.title %>
            </strong>
              <%= incident.description %>
              </li>
              </ul>
          </div>
          <%= if @bingo_win do %>
        <div style="background-color: green; color: white; padding: 10px; text-align: center;">
        You won
       </div>
      <% end %>
      </div>
    """
  end

  def handle_event("new_game", _, socket) do
    {:ok, game} = Caller.Game.new_game(3)
    {:noreply, assign(socket, incidents: game.incidents, bingo_win: false)}
  end
  def handle_event("toggle_incident", %{"id" => id}, socket) do
    id = String.to_integer(id)
    updated_incidents = toggle_incident_occurred(id, socket.assigns.incidents)
    bingo_win = check_bingo_win(updated_incidents)
    {:noreply, assign(socket, incidents: updated_incidents, bingo_win: bingo_win)}
  end

  defp toggle_incident_occurred(id, incidents) do
    Enum.map(incidents, fn incident ->
      if incident.id == id do
        %{incident | occurred: not incident.occurred}
      else
        incident
      end
    end)
  end
  defp check_bingo_win(incidents) do
    Enum.all?(incidents, &(&1.occurred))
  end



end
