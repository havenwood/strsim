defmodule StrsimTest do
  use ExUnit.Case
  doctest Strsim

  describe "levenshtein/2" do
    test "returns integer" do
      assert is_integer(Strsim.levenshtein("hello", "world"))
    end

    test "handles empty strings" do
      assert Strsim.levenshtein("", "") == 0
      assert Strsim.levenshtein("hello", "") == 5
    end

    test "handles unicode" do
      assert Strsim.levenshtein("café", "cafe") == 1
    end
  end

  describe "normalized_levenshtein/2" do
    test "returns float between 0 and 1" do
      result = Strsim.normalized_levenshtein("kitten", "sitting")
      assert is_float(result)
      assert result >= 0.0 and result <= 1.0
    end
  end

  describe "damerau_levenshtein/2" do
    test "returns integer" do
      assert is_integer(Strsim.damerau_levenshtein("ab", "ba"))
    end
  end

  describe "normalized_damerau_levenshtein/2" do
    test "returns float between 0 and 1" do
      result = Strsim.normalized_damerau_levenshtein("levenshtein", "levenstein")
      assert is_float(result)
      assert result >= 0.0 and result <= 1.0
    end
  end

  describe "osa_distance/2" do
    test "returns integer" do
      assert is_integer(Strsim.osa_distance("ab", "ba"))
    end
  end

  describe "jaro/2" do
    test "returns float between 0 and 1" do
      result = Strsim.jaro("martha", "marhta")
      assert is_float(result)
      assert result >= 0.0 and result <= 1.0
    end
  end

  describe "jaro_winkler/2" do
    test "returns float between 0 and 1" do
      result = Strsim.jaro_winkler("martha", "marhta")
      assert is_float(result)
      assert result >= 0.0 and result <= 1.0
    end
  end

  describe "hamming/2" do
    test "returns ok tuple for equal length strings" do
      assert {:ok, distance} = Strsim.hamming("karolin", "kathrin")
      assert is_integer(distance)
    end

    test "returns error tuple for unequal length strings" do
      assert {:error, :different_length} = Strsim.hamming("hello", "hi")
    end
  end

  describe "hamming!/2" do
    test "returns integer for equal length strings" do
      assert Strsim.hamming!("karolin", "kathrin") == 3
    end

    test "raises ArgumentError for unequal length strings" do
      assert_raise ArgumentError, "strings must have equal length", fn ->
        Strsim.hamming!("hello", "hi")
      end
    end
  end

  describe "sorensen_dice/2" do
    test "returns float between 0 and 1" do
      result = Strsim.sorensen_dice("night", "nacht")
      assert is_float(result)
      assert result >= 0.0 and result <= 1.0
    end
  end
end
