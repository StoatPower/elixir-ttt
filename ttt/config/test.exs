import Config

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :ttt, TttWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "fgw8VdCq/TpcFRCDaED7Ug+tcq/CBIc7Bgz/2oPFvfcNU2KDtGEyqdDYZlqu6I8f",
  server: false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime
