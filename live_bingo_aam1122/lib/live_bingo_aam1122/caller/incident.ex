defmodule LiveBingo.Caller.Incident do
  defstruct [:id, :title, :description, occurred: false]
  alias LiveBingo.Caller.Incident
  # YOU WILL WRITE ADDITIONAL FUNCTIONS HERE
  def generate_incidents(count) do
    Enum.take_random(Incident.raw_data, count)
    |> Enum.map(fn data -> %Incident{id: data.id, title: data.title, description: data.description} end)
  end

  def toggle(incident) do
    %{incident | occurred: !incident.occurred}
  end

  def raw_data do
  [
  %{id: 1, title: "Boring Animation", description: "The
  professor thought the animation was going to helpfully illustrate
  a concept, but it was vague and superfluous"},
  %{id: 2, title: "Not Accepting Follow-ups", description: "The
  professor tries to avoid admitting he doesn't know much by
  implying we need to move on"},
  %{id: 3, title: "Language!", description: "The professor yet
  again uses language heretofor not uttered in the hallowed Duke
  lecture halls"},
  %{id: 4, title: "Defensive React-ion", description: "The
  professor tries to score points saying he is well aware he should
  be teaching a JavaScript framework"},
  %{id: 5, title: "Slide Surprise", description: "The professor
  clearly did not review his slides prior to class and is
  constantly saying things aloud not realizing they will appear on
  the slide just seconds later"}
  ]
  end
  end
