defmodule PublicCardsWeb.GtmTest do
  # Not async: one test sets the application's Tag Manager id.
  use PublicCardsWeb.ConnCase, async: false

  test "the tag is left out when no container id is set", %{conn: conn} do
    refute html_response(get(conn, ~p"/"), 200) =~ "googletagmanager.com"
  end

  test "the tag loads the configured container", %{conn: conn} do
    Application.put_env(:public_cards, :gtm_id, "GTM-568B6ZSW")
    on_exit(fn -> Application.delete_env(:public_cards, :gtm_id) end)

    html = html_response(get(conn, ~p"/"), 200)

    assert html =~ "https://www.googletagmanager.com/gtm.js?id=GTM-568B6ZSW"
    assert html =~ "window.dataLayer = window.dataLayer || [];"
  end
end
