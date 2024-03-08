defmodule CareerStubWeb.Utils.NormalizeParams do

  def strings_to_atoms(params) do
    params
    |> Map.new(fn {k, v} -> {String.to_atom(k), v} end)
  end

  def normalize_integer(params, key) do
    Map.put(params, key, to_integer(Map.get(params, key)))
  end

  @spec normalize_boolean(map(), any()) :: map()
  def normalize_boolean(params, key) do
    Map.put(params, key, to_boolean(Map.get(params, key)))
  end

  def normalize_empty_string(params, key) do
    Map.put(params, key, nil_for_empty_string(Map.get(params, key)))
  end

  def to_integer(value) when is_binary(value) do
    case Integer.parse(value) do
      {response, _} -> response
      :error -> 0
    end
  end
  def to_integer(value), do: value

  def to_boolean(value) when is_binary(value) do
    case value do
      "true" -> true
      _ -> false
    end
  end

  def to_boolean(value) when is_integer(value) do
    case value do
      1 -> true
      _ -> false
    end
  end
  def to_boolean(value), do: value

  def nil_for_empty_string(""), do: nil
  def nil_for_empty_string(non_empty_string), do: non_empty_string

end
