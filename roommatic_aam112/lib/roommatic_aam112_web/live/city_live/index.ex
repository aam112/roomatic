defmodule RoommaticAam112Web.CityLive.Index do
  use RoommaticAam112Web, :live_view

  alias RoommaticAam112.Geography
  alias RoommaticAam112.Geography.City

  @impl true
  def mount(_params, _session, socket) do
    {:ok, stream(socket, :cities, Geography.list_cities())}
  end

  @impl true
  def handle_params(params, _url, socket) do
    {:noreply, apply_action(socket, socket.assigns.live_action, params)}
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    socket
    |> assign(:page_title, "Edit City")
    |> assign(:city, Geography.get_city!(id))
  end

  defp apply_action(socket, :new, _params) do
    socket
    |> assign(:page_title, "New City")
    |> assign(:city, %City{})
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Listing Cities")
    |> assign(:city, nil)
  end

  @impl true
  def handle_info({RoommaticAam112Web.CityLive.FormComponent, {:saved, city}}, socket) do
    {:noreply, stream_insert(socket, :cities, city)}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    city = Geography.get_city!(id)
    {:ok, _} = Geography.delete_city(city)

    {:noreply, stream_delete(socket, :cities, city)}
  end
end
