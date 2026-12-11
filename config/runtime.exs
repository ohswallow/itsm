import Config

# config/runtime.exs is executed for all environments, including
# during releases. It is executed after compilation and before the
# system starts, so it is typically used to load production configuration
# and secrets from environment variables or elsewhere. Do not define
# any compile-time configuration in here, as it won't be applied.
# The block below contains prod specific runtime configuration.

# ## Using releases
#
# If you use `mix release`, you need to explicitly enable the server
# by passing the PHX_SERVER=true when you start it:
#
#     PHX_SERVER=true bin/itsm start
#
# Alternatively, you can use `mix phx.gen.release` to generate a `bin/server`
# script that automatically sets the env var above.

if config_env() == :dev do
  {:ok, dev_password} =
    Itsm.Utils.hybrid_decrypt(
      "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"
    )

  # Configure your database # "kbOpen2607!!"
  config :itsm, Itsm.Repo,
    username: "postgres",
    password: dev_password,
    hostname: "localhost",
    database: "itsm_dev",
    stacktrace: true,
    show_sensitive_data_on_connection_error: true,
    pool_size: 10
end

if config_env() == :prod do
  if System.get_env("PHX_SERVER") do
    config :itsm, ItsmWeb.Endpoint, server: true
  end

  {:ok, password} =
    MetamorphicCrypto.Hybrid.open(System.get_env("DATABASE_PASSWORD"), System.get_env("SK"))

  database_url =
    System.get_env("DATABASE_URL") ||
      raise """
      environment variable DATABASE_URL is missing.
      For example: ecto://USER:PASS@HOST/DATABASE
      """

  database_url = String.replace(database_url, "DATABASE_PASSWORD", password)
  maybe_ipv6 = if System.get_env("ECTO_IPV6") in ~w(true 1), do: [:inet6], else: []

  config :itsm, Itsm.Repo,
    # ssl: true,
    url: database_url,
    pool_size: String.to_integer(System.get_env("POOL_SIZE") || "10"),
    # For machines with several cores, consider starting multiple pools of `pool_size`
    # pool_count: 4,
    socket_options: maybe_ipv6

  # The secret key base is used to sign/encrypt cookies and other secrets.
  # A default value is used in config/dev.exs and config/test.exs but you
  # want to use a different value for prod and you most likely don't want
  # to check this value into version control, so we use an environment
  # variable instead.
  secret_key_base =
    System.get_env("SECRET_KEY_BASE") ||
      raise """
      environment variable SECRET_KEY_BASE is missing.
      You can generate one by calling: mix phx.gen.secret
      """

  host = System.get_env("PHX_HOST") || "example.com"
  port = String.to_integer(System.get_env("PORT") || "4000")

  config :itsm, :dns_cluster_query, System.get_env("DNS_CLUSTER_QUERY")

  config :itsm, upload_path: System.get_env("UPLOAD_PATH")
  # ## SSL Support
  #
  # To get SSL working, you will need to add the `https` key
  # to your endpoint configuration:
  #
  #     config :itsm, ItsmWeb.Endpoint,
  #       https: [
  #         ...,
  #         port: 443,
  #         cipher_suite: :strong,
  #         keyfile: System.get_env("SOME_APP_SSL_KEY_PATH"),
  #         certfile: System.get_env("SOME_APP_SSL_CERT_PATH")
  #       ]
  #
  # The `cipher_suite` is set to `:strong` to support only the
  # latest and more secure SSL ciphers. This means old browsers
  # and clients may not be supported. You can set it to
  # `:compatible` for wider support.
  #
  # `:keyfile` and `:certfile` expect an absolute path to the key
  # and cert in disk or a relative path inside priv, for example
  # "priv/ssl/server.key". For all supported SSL configuration
  # options, see https://plug.hexdocs.pm/Plug.SSL.html#configure/1
  #
  # We also recommend setting `force_ssl` in your config/prod.exs,
  # ensuring no data is ever sent via http, always redirecting to https:
  #
  #     config :itsm, ItsmWeb.Endpoint,
  #       force_ssl: [hsts: true]
  #
  # Check `Plug.SSL` for all available options in `force_ssl`.

  # ## Configuring the mailer
  #
  # In production you need to configure the mailer to use a different adapter.
  # Here is an example configuration for Mailgun:
  #
  #     config :itsm, Itsm.Mailer,
  #       adapter: Swoosh.Adapters.Mailgun,
  #       api_key: System.get_env("MAILGUN_API_KEY"),
  #       domain: System.get_env("MAILGUN_DOMAIN")
  #
  # Most non-SMTP adapters require an API client. Swoosh supports Req, Hackney,
  # and Finch out-of-the-box. This configuration is typically done at
  # compile-time in your config/prod.exs:
  #
  #     config :swoosh, :api_client, Swoosh.ApiClient.Req
  #
  # See https://swoosh.hexdocs.pm/Swoosh.html#module-installation for details.
  config :itsm, ItsmWeb.Endpoint,
    url: [host: host, port: port, scheme: "https"],
    https: [
      port: port,
      cipher_suite: :compatible,
      keyfile: System.get_env("KBONECLOUD_KEY_PATH"),
      certfile: System.get_env("KBONECLOUD_CERT_PATH")
    ],
    secret_key_base: secret_key_base

  config :itsm, Itsm.Workb,
    url: System.get_env("WORKB_URL"),
    srv_code: System.get_env("WORKB_SRV_CODE"),
    sender: System.get_env("WORKB_SENDER"),
    sender_alias: System.get_env("WORKB_SENDER_ALIAS")

  config :itsm,
    cert_path: System.get_env("ONEPASS_CERT_PATH"),
    key_path: System.get_env("ONEPASS_KEY_PATH"),
    metadata_path: System.get_env("IDP_METADATA_PATH"),
    sp_base_url: System.get_env("SP_BASE_URL")

  config :itsm,
    kbonecloud_client_id: System.get_env("KBONECLOUD_CLIENT_ID"),
    kbonecloud_client_secret: System.get_env("KBONECLOUD_CLIENT_SECRET"),
    kbonecloud_introspect_url: System.get_env("KBONECLOUD_INTROSPECT_URL")

  config :itsm, :meta_crypto_keys,
    pk: System.get_env("PK"),
    sk: System.get_env("SK")
end
