## INPUT FIELDS IN FORM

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



## NORMALIZE FUNCTION

    defp normalize_params(params) do
    params
    |> Utils.strings_to_atoms()
    |> Utils.normalize_integer(:weekly_hours)
    |> Utils.normalize_boolean(:uncertainty_intolerable)
    |> Utils.normalize_empty_string(:hobby)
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
