defmodule CareerStubWeb.AdvisorLive do
  use CareerStubWeb, :live_view
  alias CareerStub.Advisor

  def mount(_params, _session, socket) do
    socket = assign(socket, :year_started, "Junior")
    {:ok, socket}
  end

  def render(assigns) do
    ~H"""
    <h2 class="text-2xl">Career Stub Advisory Services</h2>
    <p class="mb-3 font-medium">Duke students get both kinds of jobs, consulting and banking!</p>
    <ul class="list-disc mb-5 text-sm">
      <li>Banking: minimum 30 points</li>
      <li>Consulting: minimum 20 points</li>
    </ul>
    <form>
      <label for="current_year">What year did you start your job search?</label>
      <select name="current_year" id="current_year">
        <%= Phoenix.HTML.Form.options_for_select(
              year_options(),
              @year_started
            ) %>
      </select>

      <h2 class="text-xl text-white bg-blue-700 font-bold pl-5 mt-10">Career Points ??</h2>
      <.button class="mt-10">
        Accept My Fate!
      </.button>

      </form>
    """
  end

  ## PUT YOUR EVENT HANDLERS HERE






  ## THESE ARE FORM HELPERS - no need to change or write below here
  defp year_options do
    [
      "Have Not Started": "Have Not Started",
      "First Year": "First Year",
      Sophomore: "Sophomore",
      Junior: "Junior",
      Senior: "Senior"
    ]
  end

  defp town_options do
    [
      "Bakersfield, CA": "Bakersfield, CA",
      "Bangor, ME": "Bangor, ME",
      "Rosedale, MS": "Rosedale, MS",
      "Fargo, ND": "Fargo, ND"
    ]
  end
end
