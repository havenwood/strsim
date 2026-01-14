defmodule Strsim.Native do
  @moduledoc false

  use Rustler,
    otp_app: :strsim,
    crate: :strsim_native,
    path: "native/strsim"

  # Fast (normal scheduler)
  def levenshtein_fast(_a, _b), do: :erlang.nif_error(:nif_not_loaded)
  def normalized_levenshtein_fast(_a, _b), do: :erlang.nif_error(:nif_not_loaded)
  def damerau_levenshtein_fast(_a, _b), do: :erlang.nif_error(:nif_not_loaded)
  def normalized_damerau_levenshtein_fast(_a, _b), do: :erlang.nif_error(:nif_not_loaded)
  def osa_distance_fast(_a, _b), do: :erlang.nif_error(:nif_not_loaded)

  # Dirty (DirtyCpu scheduler)
  def levenshtein_dirty(_a, _b), do: :erlang.nif_error(:nif_not_loaded)
  def normalized_levenshtein_dirty(_a, _b), do: :erlang.nif_error(:nif_not_loaded)
  def damerau_levenshtein_dirty(_a, _b), do: :erlang.nif_error(:nif_not_loaded)
  def normalized_damerau_levenshtein_dirty(_a, _b), do: :erlang.nif_error(:nif_not_loaded)
  def osa_distance_dirty(_a, _b), do: :erlang.nif_error(:nif_not_loaded)

  # Other functions (normal scheduler)
  def jaro(_a, _b), do: :erlang.nif_error(:nif_not_loaded)
  def jaro_winkler(_a, _b), do: :erlang.nif_error(:nif_not_loaded)
  def hamming(_a, _b), do: :erlang.nif_error(:nif_not_loaded)
  def sorensen_dice(_a, _b), do: :erlang.nif_error(:nif_not_loaded)
end
