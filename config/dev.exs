import Config

# For development, we disable any cache and enable
# debugging and code reloading.
#
# The watchers configuration can be used to run external
# watchers to your application. For example, we can use it
# to bundle .js and .css sources.

config :itsm, ItsmWeb.Endpoint,
  http: [port: "4000"],
  url: [host: "localhost"],
  secret_key_base: "I6wnOim3MX0gWbXK5A5EvCdq5nnt1JLy3+U6aXX2mwri6CVnwkRrtzcAGp0Trs+Q",
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  watchers: [
    esbuild: {Esbuild, :install_and_run, [:itsm, ~w(--sourcemap=inline --watch)]},
    tailwind: {Tailwind, :install_and_run, [:itsm, ~w(--watch)]}
  ]

# Reload browser tabs when matching files change.
config :itsm, ItsmWeb.Endpoint,
  live_reload: [
    web_console_logger: true,
    patterns: [
      # Static assets, except user uploads
      ~r"priv/static/(?!uploads/).*\.(js|css|png|jpeg|jpg|gif|svg)$"E,
      # Gettext translations
      ~r"priv/gettext/.*\.po$"E,
      # Router, Controllers, LiveViews and LiveComponents
      ~r"lib/itsm_web/router\.ex$"E,
      ~r"lib/itsm_web/(controllers|live|components)/.*\.(ex|heex)$"E
    ]
  ]

# Enable dev routes for dashboard and mailbox
config :itsm, dev_routes: true

# Do not include metadata nor timestamps in development logs
config :logger, :default_formatter, format: "[$level] $message\n"

# Set a higher stacktrace during development. Avoid configuring such
# in production as building large stacktraces may be expensive.
config :phoenix, :stacktrace_depth, 20

# Initialize plugs at runtime for faster development compilation
config :phoenix, :plug_init_mode, :runtime

config :phoenix_live_view,
  # Include debug annotations and locations in rendered markup.
  # Changing this configuration will require mix clean and a full recompile.
  debug_heex_annotations: true,
  debug_attributes: true,
  # Enable helpful, but potentially expensive runtime checks
  enable_expensive_runtime_checks: true

# Disable swoosh api client as it is only required for production adapters.
config :swoosh, :api_client, false

config :itsm, Itsm.Workb,
  url: "http://10.138.26.40/HMemoServiceUtf8",
  srv_code: "SQED03",
  sender: "1655201",
  sender_alias: "ITSM"

config :itsm,
  cert_path: "priv/test_saml/sp.crt",
  key_path: "priv/test_saml/sp.key",
  metadata_path: "priv/test_saml/mock-saml-metadata.xml",
  sp_base_url: "http://localhost:4000/sso"

config :itsm,
  kbonecloud_client_id: "MyPX7bX621K2eC575zCK",
  kbonecloud_client_secret: "ekPKm1grpQutbcIEuNHq",
  kbonecloud_introspect_url:
    "https://poc-onepass.kbonecloud.com:8094/mga/sps/oauth/oauth20/introspect"

config :itsm, :meta_crypto_keys,
  pk:
    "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",
  sk: "0Ag9Au1wkNc1XDmpW0QI/a2M9gwR9mIGlzuQNbLS+6Q="
