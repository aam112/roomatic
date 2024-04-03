defmodule LiveBingoAam112.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      LiveBingoAam112Web.Telemetry,
      LiveBingoAam112.Repo,
      {Ecto.Migrator,
        repos: Application.fetch_env!(:live_bingo_aam112, :ecto_repos),
        skip: skip_migrations?()},
      {DNSCluster, query: Application.get_env(:live_bingo_aam112, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: LiveBingoAam112.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: LiveBingoAam112.Finch},
      # Start a worker by calling: LiveBingoAam112.Worker.start_link(arg)
      # {LiveBingoAam112.Worker, arg},
      # Start to serve requests, typically the last entry
      LiveBingoAam112Web.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: LiveBingoAam112.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    LiveBingoAam112Web.Endpoint.config_change(changed, removed)
    :ok
  end

  defp skip_migrations?() do
    # By default, sqlite migrations are run when using a release
    System.get_env("RELEASE_NAME") != nil
  end
end
