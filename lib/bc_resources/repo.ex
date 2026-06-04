defmodule BcResources.Repo do
  use Ecto.Repo,
    otp_app: :bc_resources,
    adapter: Ecto.Adapters.Postgres
end
