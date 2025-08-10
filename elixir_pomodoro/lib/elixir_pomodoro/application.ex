defmodule ElixirPomodoro.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      ElixirPomodoroWeb.Telemetry,
      ElixirPomodoro.Repo,
      {DNSCluster, query: Application.get_env(:elixir_pomodoro, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: ElixirPomodoro.PubSub},
      # Start a worker by calling: ElixirPomodoro.Worker.start_link(arg)
      # {ElixirPomodoro.Worker, arg},
      # Start to serve requests, typically the last entry
      ElixirPomodoroWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: ElixirPomodoro.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    ElixirPomodoroWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
