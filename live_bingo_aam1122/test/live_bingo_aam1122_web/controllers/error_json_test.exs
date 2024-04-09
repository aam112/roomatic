defmodule LiveBingoAam1122Web.ErrorJSONTest do
  use LiveBingoAam1122Web.ConnCase, async: true

  test "renders 404" do
    assert LiveBingoAam1122Web.ErrorJSON.render("404.json", %{}) == %{errors: %{detail: "Not Found"}}
  end

  test "renders 500" do
    assert LiveBingoAam1122Web.ErrorJSON.render("500.json", %{}) ==
             %{errors: %{detail: "Internal Server Error"}}
  end
end
