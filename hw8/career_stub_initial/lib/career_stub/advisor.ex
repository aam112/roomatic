defmodule CareerStub.Advisor do
  alias CareerStub.Resume

  def calculate_score(resume) do
    Resume.total_points(resume)
  end

  def career_destiny(resume) do
    score = calculate_score(resume)
    cond do
      score < 20 -> :neither
      score < 30 -> :consulting
      true -> :banking
    end
  end

end
