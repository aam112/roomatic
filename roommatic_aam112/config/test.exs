import Config

# Only in tests, remove the complexity from the password hashing algorithm
config :bcrypt_elixir, :log_rounds, 1

# Configure your database
#
# The MIX_TEST_PARTITION environment variable can be used
# to provide built-in test partitioning in CI environment.
# Run `mix help test` for more information.
config :roommatic_aam112, RoommaticAam112.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "roommatic_aam112_test#{System.get_env("MIX_TEST_PARTITION")}",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: System.schedulers_online() * 2

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :roommatic_aam112, RoommaticAam112Web.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "7RtZ6iJ4lhysqPN56hi6S5MMxDNQrjoE9i/DP0i6vDMjl4whyfIp4II2PeOFXDbf",
  server: false

# In test we don't send emails.
config :roommatic_aam112, RoommaticAam112.Mailer, adapter: Swoosh.Adapters.Test

# Disable swoosh api client as it is only required for production adapters.
config :swoosh, :api_client, false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime
