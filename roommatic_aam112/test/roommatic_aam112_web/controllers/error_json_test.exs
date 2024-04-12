defmodule RoommaticAam112Web.ErrorJSONTest do
  use RoommaticAam112Web.ConnCase, async: true

  test "renders 404" do
    assert RoommaticAam112Web.ErrorJSON.render("404.json", %{}) == %{errors: %{detail: "Not Found"}}
  end

  test "renders 500" do
    assert RoommaticAam112Web.ErrorJSON.render("500.json", %{}) ==
             %{errors: %{detail: "Internal Server Error"}}
  end
end
