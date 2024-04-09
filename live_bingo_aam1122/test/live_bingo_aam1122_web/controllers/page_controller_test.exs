defmodule LiveBingoAam1122Web.PageControllerTest do
  use LiveBingoAam1122Web.ConnCase

  test "GET /", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ "Peace of mind from prototype to production"
  end
end
