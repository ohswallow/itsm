defmodule ItsmWeb.PageController do
  require Logger
  use ItsmWeb, :controller

  def home(conn, %{"code" => code}) do
    handle_saml_callback(conn, code)
  end

  def home(conn, _params) do
    if get_session(conn, "ex_saml_assertion_key") do
      redirect(conn, to: ~p"/main")
    else
      render(conn, :home)
    end
  end

  defp handle_saml_callback(conn, code) do
    case ExSaml.AuthorizationCodeCache.take(code) do
      %{ex_saml_assertion_key: assertion_key, saml_nonce_candidate: _nonce} ->
        put_session(conn, "ex_saml_assertion_key", assertion_key)
        |> ExSaml.get_active_assertion()
        |> fetch_employee_number_from_assertion()
        |> Itsm.Accounts.get_user_by_employee_number()
        |> case do
          %Itsm.Accounts.User{} = user ->
            conn
            |> ItsmWeb.UserAuth.log_in_user(user)
            |> put_flash(:info, Gettext.gettext(ItsmWeb.Gettext, "You have logged in."))

          _ ->
            employee_number =
              extract_employee_number_from_assertion_key(assertion_key) ||
                Gettext.gettext(ItsmWeb.Gettext, "Empty")

            conn
            |> put_flash(
              :error,
              Gettext.gettext(
                ItsmWeb.Gettext,
                "The employee number %{employee_number} does not exist in The ITSM HR Information.",
                employee_number: employee_number
              )
            )
            |> redirect(to: ~p"/")
        end

      _ ->
        conn
        |> put_flash(
          :error,
          Gettext.gettext(ItsmWeb.Gettext, "The authentication code is expired or invalid.")
        )
        |> redirect(to: ~p"/")
    end
  end

  defp extract_employee_number_from_assertion_key({_, employee_number}), do: employee_number
  defp extract_employee_number_from_assertion_key(_), do: nil

  defp fetch_employee_number_from_assertion(%ExSaml.Assertion{} = assertion) do
    get_in(assertion, [Access.key(:subject, %{}), Access.key(:name, "")])
  end

  defp fetch_employee_number_from_assertion(_), do: ""
end
