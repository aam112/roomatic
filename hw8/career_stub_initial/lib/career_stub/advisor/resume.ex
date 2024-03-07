defmodule CareerStub.Resume do
  alias CareerStub.Resume

  defstruct [:year_started, :hobby, :town, :uncertainty_intolerable, :weekly_hours]

  def new do
    %Resume{ weekly_hours: 0, uncertainty_intolerable: false, year_started: "Haven't Started", town: "Bangor, ME", hobby: nil }
  end

  def total_points(resume) do
    Enum.reduce(resume, 0, fn v, total -> attribute_points(v) + total end)
  end

  def attribute_points({:uncertainty_intolerable, value}) do
    case value do
      true -> 10
      false -> 0
    end
  end

  def attribute_points({:weekly_hours, value}) do
    cond do
      value >= 80 -> 30
      value >= 60 -> 10
      true -> 0
    end
  end

  def attribute_points({:year_started, value}) do
    case value do
      "First Year" -> 10
      "Sophomore" -> 10
      "Junior" -> 5
      "Senior" -> 0
      "Have Not Started" -> 0
      _ -> 0
    end
  end
  def attribute_points(_), do: 0
end
