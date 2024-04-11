defmodule LiveBingoAam112Web.PageController do
  use LiveBingoAam112Web, :controller

  def home(conn, _params) do
    # The home page is often custom made,
    # so skip the default app layout.
    render(conn, :home, layout: false)
  end
end
