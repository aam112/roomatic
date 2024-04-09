defmodule LiveBingoAam1122.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      LiveBingoAam1122Web.Telemetry,
      LiveBingoAam1122.Repo,
      {DNSCluster, query: Application.get_env(:live_bingo_aam1122, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: LiveBingoAam1122.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: LiveBingoAam1122.Finch},
      # Start a worker by calling: LiveBingoAam1122.Worker.start_link(arg)
      # {LiveBingoAam1122.Worker, arg},
      # Start to serve requests, typically the last entry
      LiveBingoAam1122Web.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: LiveBingoAam1122.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    LiveBingoAam1122Web.Endpoint.config_change(changed, removed)
    :ok
  end
end
