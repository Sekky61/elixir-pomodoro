defmodule ElixirPomodoroWeb.SessionController do
  use ElixirPomodoroWeb, :controller
  alias ElixirPomodoro.Sessions

  def start(conn, _params) do
    case Sessions.start_session() do
      {:ok, session} ->
        json(conn, %{id: session.id, started_at: session.started_at})

      {:error, changeset} ->
        conn |> put_status(:unprocessable_entity) |> json(%{errors: changeset})
    end
  end

  def stop(conn, %{"id" => id}) do
    case Sessions.stop_session(String.to_integer(id)) do
      {:ok, session} ->
        json(conn, %{
          id: session.id,
          started_at: session.started_at,
          stopped_at: session.stopped_at,
          duration: session.duration
        })

      {:error, changeset} ->
        conn |> put_status(:unprocessable_entity) |> json(%{errors: changeset})
    end
  end

  def index(conn, _params) do
    sessions = Sessions.list_sessions()
    json(conn, sessions)
  end
end
