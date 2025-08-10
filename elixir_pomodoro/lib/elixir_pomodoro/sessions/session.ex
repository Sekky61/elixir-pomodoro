defmodule ElixirPomodoro.Sessions.Session do
  use Ecto.Schema
  import Ecto.Changeset

  schema "sessions" do
    field :started_at, :utc_datetime
    field :stopped_at, :utc_datetime
    field :duration, :integer
    timestamps()
  end

  def changeset(session, attrs) do
    session
    |> cast(attrs, [:started_at, :stopped_at, :duration])
    |> validate_required([:started_at])
  end
end
