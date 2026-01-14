defmodule Strsim do
  @moduledoc """
  Fast string similarity metrics.

  This library is a NIF wrapper around the
  [`strsim`](https://docs.rs/strsim/latest/strsim/) Rust crate by Danny Guo,
  built with [Rustler](https://github.com/rusterlium/rustler).
  Algorithm descriptions are adapted from strsim documentation.
  """

  # Threshold in bytes for switching to dirty scheduler
  @dirty_threshold 500

  @doc """
  Calculates the minimum number of insertions, deletions and substitutions
  required to change one string into the other.

  ## Examples

      iex> Strsim.levenshtein("kitten", "sitting")
      3

      iex> Strsim.levenshtein("same", "same")
      0
  """
  @spec levenshtein(String.t(), String.t()) :: non_neg_integer()
  def levenshtein(a, b) when byte_size(a) + byte_size(b) < @dirty_threshold do
    Strsim.Native.levenshtein_fast(a, b)
  end

  def levenshtein(a, b) do
    Strsim.Native.levenshtein_dirty(a, b)
  end

  @doc """
  Calculates a normalized score of the Levenshtein algorithm between 0.0 and
  1.0 (inclusive), where 1.0 means the strings are the same.

  ## Examples

      iex> Strsim.normalized_levenshtein("kitten", "sitting")
      0.5714285714285714

      iex> Strsim.normalized_levenshtein("same", "same")
      1.0
  """
  @spec normalized_levenshtein(String.t(), String.t()) :: float()
  def normalized_levenshtein(a, b) when byte_size(a) + byte_size(b) < @dirty_threshold do
    Strsim.Native.normalized_levenshtein_fast(a, b)
  end

  def normalized_levenshtein(a, b) do
    Strsim.Native.normalized_levenshtein_dirty(a, b)
  end

  @doc """
  Like optimal string alignment, but substrings can be edited an unlimited
  number of times, and the triangle inequality holds.

  ## Examples

      iex> Strsim.damerau_levenshtein("ab", "ba")
      1

      iex> Strsim.levenshtein("ab", "ba")
      2
  """
  @spec damerau_levenshtein(String.t(), String.t()) :: non_neg_integer()
  def damerau_levenshtein(a, b) when byte_size(a) + byte_size(b) < @dirty_threshold do
    Strsim.Native.damerau_levenshtein_fast(a, b)
  end

  def damerau_levenshtein(a, b) do
    Strsim.Native.damerau_levenshtein_dirty(a, b)
  end

  @doc """
  Calculates a normalized score of the Damerau-Levenshtein algorithm between
  0.0 and 1.0 (inclusive), where 1.0 means the strings are the same.

  ## Examples

      iex> Strsim.normalized_damerau_levenshtein("levenshtein", "levenstein")
      0.9090909090909091
  """
  @spec normalized_damerau_levenshtein(String.t(), String.t()) :: float()
  def normalized_damerau_levenshtein(a, b) when byte_size(a) + byte_size(b) < @dirty_threshold do
    Strsim.Native.normalized_damerau_levenshtein_fast(a, b)
  end

  def normalized_damerau_levenshtein(a, b) do
    Strsim.Native.normalized_damerau_levenshtein_dirty(a, b)
  end

  @doc """
  Like Levenshtein but allows for adjacent transpositions. Each substring can
  only be edited once.

  ## Examples

      iex> Strsim.osa_distance("ab", "ba")
      1

      iex> Strsim.osa_distance("ca", "abc")
      3
  """
  @spec osa_distance(String.t(), String.t()) :: non_neg_integer()
  def osa_distance(a, b) when byte_size(a) + byte_size(b) < @dirty_threshold do
    Strsim.Native.osa_distance_fast(a, b)
  end

  def osa_distance(a, b) do
    Strsim.Native.osa_distance_dirty(a, b)
  end

  @doc """
  Calculates the Jaro similarity between two strings. The returned value
  is between 0.0 and 1.0 (higher value means more similar).

  ## Examples

      iex> Strsim.jaro("martha", "marhta")
      0.9444444444444445

      iex> Strsim.jaro("", "")
      1.0
  """
  @spec jaro(String.t(), String.t()) :: float()
  defdelegate jaro(a, b), to: Strsim.Native

  @doc """
  Like Jaro but gives a boost to strings that have a common prefix.
  The returned value is between 0.0 and 1.0 (higher value means more similar).

  ## Examples

      iex> Strsim.jaro_winkler("martha", "marhta")
      0.9611111111111111

      iex> Strsim.jaro_winkler("dwayne", "duane") |> Float.round(2)
      0.84
  """
  @spec jaro_winkler(String.t(), String.t()) :: float()
  defdelegate jaro_winkler(a, b), to: Strsim.Native

  @doc """
  Calculates the number of positions in the two strings where the characters
  differ. Returns an error if the strings have different lengths.

  ## Examples

      iex> Strsim.hamming("karolin", "kathrin")
      {:ok, 3}

      iex> Strsim.hamming("hello", "hi")
      {:error, :different_length}
  """
  @spec hamming(String.t(), String.t()) :: {:ok, non_neg_integer()} | {:error, :different_length}
  defdelegate hamming(a, b), to: Strsim.Native

  @doc """
  Calculates the number of positions in the two strings where the characters
  differ. Raises an `ArgumentError` if the strings have different lengths.

  ## Examples

      iex> Strsim.hamming!("karolin", "kathrin")
      3
  """
  @spec hamming!(String.t(), String.t()) :: non_neg_integer()
  def hamming!(a, b) do
    case hamming(a, b) do
      {:ok, distance} -> distance
      {:error, :different_length} -> raise ArgumentError, "strings must have equal length"
    end
  end

  @doc """
  Calculates a Sørensen-Dice similarity distance using bigrams.
  See <https://en.wikipedia.org/wiki/S%C3%B8rensen%E2%80%93Dice_coefficient>.

  Returns a value between 0.0 and 1.0 (higher value means more similar).

  ## Examples

      iex> Strsim.sorensen_dice("night", "nacht")
      0.25

      iex> Strsim.sorensen_dice("ferris", "ferris")
      1.0
  """
  @spec sorensen_dice(String.t(), String.t()) :: float()
  defdelegate sorensen_dice(a, b), to: Strsim.Native
end
