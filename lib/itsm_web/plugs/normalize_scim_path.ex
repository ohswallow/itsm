defmodule ItsmWeb.NormalizeScimPath do
  @behaviour Plug

  def init(opts), do: opts

  def call(%{method: "PATCH", params: %{"Operations" => [_ | _]} = params} = conn, _opts) do
    params =
      update_in(params["Operations"], fn ops ->
        Enum.map(ops, fn %{"path" => path} = op ->
          new_path = path |> String.split(":") |> List.last() |> camel_to_snake()
          Map.put(op, "path", new_path)
        end)
      end)

    %{conn | params: params}
  end

  def call(conn, _opts), do: conn

  defp camel_to_snake(str) when is_binary(str) do
    str
    |> String.replace(~r/([A-Z]+)([A-Z][a-z])/, "\\1_\\2")
    |> String.replace(~r/([a-z\\d])([A-Z])/, "\\1_\\2")
    |> String.downcase()
  end
end
