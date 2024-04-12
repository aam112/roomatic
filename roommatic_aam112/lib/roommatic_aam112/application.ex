defmodule RoommaticAam112.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      RoommaticAam112Web.Telemetry,
      RoommaticAam112.Repo,
      {DNSCluster, query: Application.get_env(:roommatic_aam112, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: RoommaticAam112.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: RoommaticAam112.Finch},
      # Start a worker by calling: RoommaticAam112.Worker.start_link(arg)
      # {RoommaticAam112.Worker, arg},
      # Start to serve requests, typically the last entry
      RoommaticAam112Web.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: RoommaticAam112.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    RoommaticAam112Web.Endpoint.config_change(changed, removed)
    :ok
  end
end
