defmodule ElixirPomodoro.Sessions do
  import Ecto.Query, warn: false
  alias ElixirPomodoro.Repo
  alias ElixirPomodoro.Sessions.Session

  def start_session do
    %Session{}
    |> Session.changeset(%{started_at: DateTime.utc_now()})
    |> Repo.insert()
  end

  def stop_session(id) do
    session = Repo.get!(Session, id)
    stopped_at = DateTime.utc_now()
    duration = DateTime.diff(stopped_at, session.started_at, :second)

    session
    |> Session.changeset(%{stopped_at: stopped_at, duration: duration})
    |> Repo.update()
  end

  def list_sessions do
    Repo.all(Session)
  end
end
