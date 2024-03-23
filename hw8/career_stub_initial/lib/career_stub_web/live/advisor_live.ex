defmodule CareerStubWeb.AdvisorLive do
  alias Floki.FlatText
  use CareerStubWeb, :live_view
  alias CareerStub.Advisor
  alias CareerStub.Resume
  alias CareerStubWeb.Utils.NormalizeParams

  def mount(_params, _session, socket) do
    socket = assign(socket, resume: Resume.new, career_score: 0, fate_accepted: false)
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
    <form
      phx-change="recalculate"
      phx-submit="accept_fate"
    >
  <.input
    type="select"
    label="What year did you start your job search?"
    name="resume[year_started]"
    options={year_options()}
    value={@resume.year_started}
    />
  <.input
    type="number"
    label="How many hours a week do you plan to work?"
    name="resume[weekly_hours]"
    value={@resume.weekly_hours}
    step="20"
    />
  <.input
    type="checkbox"
    label="I cannot tolerate uncertainty and need a job before senior year starts"
    name="resume[uncertainty_intolerable]"
    value={@resume.uncertainty_intolerable}
    />
    <p class="text-xl mt-10">Tell us a little about yourself</p>
  <.input
    type="select"
    label="Which town seems least appealing?"
    name="resume[town]"
    options={town_options()}
    value={@resume.town}
    />
  <.input
    type="text"
    label="What is your favorite hobby?"
    name="resume[hobby]"
    value={@resume.hobby}
    />

      <h2 class="text-xl text-white bg-blue-700 font-bold pl-5 mt-10">Career Points <%=@career_score %> </h2>
      <.button class="mt-10">
        Accept My Fate!
      </.button>
      <div :if={@fate_accepted}>
        <p>
          <%= career_text(@resume) %>
        </p>
        <.button phx-click="reject_fate" class="mt-10 text-red-400">
          Reject Fate
          </.button>
      </div>
    </form>
    """
  end

  ## PUT YOUR EVENT HANDLERS HERE
  def handle_event("recalculate", %{"resume" => params}, socket) do
    socket = assign(socket, resume: normalize_params(params))
    socket = assign(socket, career_score: Advisor.calculate_score(socket.assigns.resume))
    {:noreply, socket}
  end
  def handle_event("accept_fate", _params, socket) do
    {:noreply, assign(socket, fate_accepted: true)}
  end
  def handle_event("reject_fate", _params, socket) do
    {:noreply, assign(socket, fate_accepted: false)}
  end
## CAREER TEXT
defp career_text(%{town: town, hobby: hobby}=resume) do
  case Advisor.career_destiny(resume) do
    :consulting -> "You will be a management consultant! You will spend the next ten months at the client in #{town} ... enjoy!"
    :banking -> "You will be an investment banker! #{hobby_text(hobby)}"
    _ -> "Sorry, you cannot have either kind of job. We have no idea what you could possible do, but you will have to actually rely on your intelligence and skills to make a living."
  end
end

defp hobby_text(hobby) when is_nil(hobby), do: "Luckily you have no hobbies."
defp hobby_text(""), do: "Luckily you have no hobbies."
defp hobby_text(hobby), do: "You'll never have time to #{hobby} again."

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
## NORMALIZE FUNCTION

defp normalize_params(params) do
  params
  |> NormalizeParams.strings_to_atoms()
  |> NormalizeParams.normalize_integer(:weekly_hours)
  |> NormalizeParams.normalize_boolean(:uncertainty_intolerable)
  |> NormalizeParams.normalize_empty_string(:hobby)
end

end
