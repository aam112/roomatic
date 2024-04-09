defmodule LiveBingoAam1122Web.BingoLive do
  use LiveBingoAam1122Web, :live_view
  alias LiveBingo.Caller
  alias LiveBingoAam1122.Accounts


  def mount(_params, session, socket) do #check argument
  if connected?(socket), do: Caller.subscribe()
    user = Accounts.get_user_by_session_token(session["user_token"])
    socket =
      assign(socket,
      game: nil,
      current_user: user,
      new_button_disabled: false,
      winner: nil)

    {:ok, socket}
  end
  def render(assigns) do
    ~H"""
      <.button class="float-right" phx-click="new_game"
      disabled={@new_button_disabled}
      >
      New Game
      </.button>
      <h1 class="text-3xl mb-10">
        Lecture Bingo
      </h1>
      <div :if={@game}>
        <ul>
          <li :for={incident <- @game.incidents} class="mt-3">
            <.button
              class={if incident.occurred, do: "bg-blue-600 hover:bg-blue-500"}
              phx-click="toggle_incident"
              phx-value-id={incident.id}
              disabled={not is_nil(@winner)}
            >
              <%= if incident.occurred, do: "occurred!", else: "Waiting ..." %>
            </.button>
            <strong>
              <%= incident.title %>
            </strong>
            <span class="block">
              <%= incident.description %>
            </span>
          </li>
          </ul>
          <p :if={Caller.victorious(@game)} class="text-3xl text-center text-black bg-
          black-900">
          You won!
          </p>
          <p :if={@winner && !Caller.victorious(@game)} class="text-3xl text-center
          text-white bg-red-900">
          Sorry, <%= @winner %> won
        </p>
      </div>
    """
  end

  def handle_event("new_game", _, socket) do
    game = Caller.start_game(3)
    {:noreply, assign(socket, game: game)}
  end

  def handle_event("toggle_incident", %{"id" => id_string}, socket) do
    id = String.to_integer(id_string)
    game = Caller.toggle_incident(socket.assigns.game, id, socket.assigns.current_user)
    IO.inspect(game)
    {:noreply, assign(socket, game: game)}
  end


  # def handle_event("toggle_incident", %{"id" => id}, socket) do
  #   {:ok, game} = Caller.toggle_incident(socket.assigns.game, String.to_integer(id))
  #   {:noreply, assign(socket, game: game)}
  # end

  def handle_info(:new_game_started, socket) do
    socket = case (is_nil(socket.assigns.game) ||
    is_binary(socket.assigns.winner)) do
      true -> socket |> assign(:game, Caller.start_game(3))
      false -> socket
    end
    socket = socket
      |> assign(:new_button_disabled, true)
      |> assign(:winner, nil)
    {:noreply, socket}
  end

  def handle_info({:victory, email}, socket) do
    socket =
      socket
      |> assign(:winner, email)
      |> assign(:new_button_disabled, false)

    {:noreply, socket}
  end
end
