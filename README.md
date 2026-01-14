# Strsim

Fast string similarity metrics for Elixir, via Rust NIF native extensions.

Wraps the [`strsim`](https://crates.io/crates/strsim) Rust crate using
[Rustler](https://github.com/rusterlium/rustler).

## Installation

```elixir
def deps do
  [{:strsim, "~> 0.1.0"}]
end
```

## Usage

```elixir
Strsim.levenshtein("wombat", "bobcat")
#=> 3

Strsim.jaro_winkler("wombat", "bobcat")
#=> 0.7777777777777777

Strsim.hamming("wombat", "bobcat")
#=> {:ok, 3}

Strsim.hamming("wombat", "bobcats")
#=> {:error, :different_length}
```

## Functions

| Function | Description |
|----------|-------------|
| `levenshtein/2` | Edit distance (0, 1, 2, ...) |
| `normalized_levenshtein/2` | Normalized Levenshtein (0.0–1.0) |
| `damerau_levenshtein/2` | Edit distance with transpositions (0, 1, 2, ...) |
| `normalized_damerau_levenshtein/2` | Normalized Damerau-Levenshtein (0.0–1.0) |
| `osa_distance/2` | Optimal string alignment distance (0, 1, 2, ...) |
| `jaro/2` | Jaro similarity (0.0–1.0) |
| `jaro_winkler/2` | Jaro-Winkler similarity (0.0–1.0) |
| `sorensen_dice/2` | Sørensen-Dice coefficient (0.0–1.0) |
| `hamming/2` | Hamming distance (`{:ok, n}` or `{:error, :different_length}`) |

## Locally run benchmarks

`Strsim.levenshtein/2` vs [`levenshtein`](https://hex.pm/packages/levenshtein) package: 8-19x faster. Constant ~1KB memory vs 4KB–27MB.

`Strsim.jaro/2` vs `String.jaro_distance/2`: 5-6x faster for short and medium strings. Elixir's built-in wins on long strings since NIF overhead dominates. Constant ~1KB memory vs 4–500KB.

`Strsim.sorensen_dice/2` vs [`the_fuzz`](https://hex.pm/packages/the_fuzz): 4-19x faster. Constant ~1KB memory vs 6–735KB.

Edit distance functions automatically switch to dirty CPU schedulers for long strings (>500 bytes) to avoid blocking the BEAM.
