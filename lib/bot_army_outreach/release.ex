defmodule BotArmyOutreach.Release do
  @moduledoc """
  Release tasks for the outreach bot.

  Uses the shared runtime's migration runner rather than a bare
  `Ecto.Migrator.run/4`: the runner also applies the library's own migrations
  (tracked in `runtime_schema_migrations`), which is where shared tables such as
  `heartbeats` come from. Without it this bot's database answered

      relation "heartbeats" does not exist

  every 30 seconds, because the heartbeat writer had nowhere to put the row.
  """

  @app :bot_army_outreach

  def migrate do
    BotArmyLibraryRuntime.Ecto.MigrationRunner.run(
      repo_module: BotArmyOutreach.Repo,
      app_module: @app
    )
  end

  def rollback(repo, version) do
    {:ok, _, _} = Ecto.Migrator.with_repo(repo, &Ecto.Migrator.run(&1, :down, to: version))
  end
end
