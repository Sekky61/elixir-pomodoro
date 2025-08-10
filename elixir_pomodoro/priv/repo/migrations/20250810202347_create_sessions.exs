defmodule ElixirPomodoro.Repo.Migrations.CreateSessions do
  use Ecto.Migration

  def change do
    create table(:sessions) do
      add :started_at, :utc_datetime
      add :stopped_at, :utc_datetime
      add :duration, :integer
      timestamps()
    end
  end
end
