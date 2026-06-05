import Config

config :ex_yak,
  host: System.get_env("YAK_HOST") || "127.0.0.1",
  port: (System.get_env("YAK_PORT") || "9011") |> String.to_integer(),
  token: System.get_env("YAK_TOKEN")

if Mix.env() == :test do
  config :ex_yak,
    host: System.get_env("YAK_HOST") || "127.0.0.1",
    port: (System.get_env("YAK_PORT") || "8087") |> String.to_integer(),
    token: System.get_env("YAK_TOKEN")
end
