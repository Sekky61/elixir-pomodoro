defmodule ElixirPomodoro.Repo do
  use Ecto.Repo,
    otp_app: :elixir_pomodoro,
    adapter: Ecto.Adapters.SQLite3
end
