defmodule ExYak.Response do
  @moduledoc false

  @doc """
  Recursively converts a protobuf struct (or nested structs) into a map
  with snake_case atom keys.

      iex> ExYak.Response.to_snake_case(%ExYak.Generated.Ypb.GeneralResponse{Ok: true, Reason: "done"})
      %{ok: true, reason: "done"}
  """
  @spec to_snake_case(term()) :: term()
  def to_snake_case(%{__struct__: _} = struct) do
    struct
    |> Map.from_struct()
    |> Enum.reject(fn {k, v} -> k in [:__pb_extensions__, :__unknown_fields__] or is_nil(v) end)
    |> Enum.map(fn {k, v} -> {to_snake(k), to_snake_case(v)} end)
    |> Map.new()
  end

  def to_snake_case(list) when is_list(list) do
    Enum.map(list, &to_snake_case/1)
  end

  def to_snake_case({k, v}) do
    {to_snake(k), to_snake_case(v)}
  end

  def to_snake_case(primitive), do: primitive

  defp to_snake(atom) when is_atom(atom) do
    atom
    |> Atom.to_string()
    |> Macro.underscore()
    |> String.to_atom()
  end
end
