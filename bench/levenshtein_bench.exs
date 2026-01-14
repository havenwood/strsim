short_a = "kitten"
short_b = "sitting"

medium_a = "the quick brown fox jumps over the lazy dog"
medium_b = "the quikc brown fax jumped over teh lazy dogs"

long_a = String.duplicate("abcdefghij", 100)
long_b = String.duplicate("abcdefghik", 100)

Benchee.run(
  %{
    "Strsim.levenshtein (Rust)" => fn -> Strsim.levenshtein(short_a, short_b) end,
    "Levenshtein.distance (Elixir)" => fn -> Levenshtein.distance(short_a, short_b) end
  },
  time: 5,
  memory_time: 2,
  title: "Short strings (6-7 chars)"
)

Benchee.run(
  %{
    "Strsim.levenshtein (Rust)" => fn -> Strsim.levenshtein(medium_a, medium_b) end,
    "Levenshtein.distance (Elixir)" => fn -> Levenshtein.distance(medium_a, medium_b) end
  },
  time: 5,
  memory_time: 2,
  title: "Medium strings (~45 chars)"
)

Benchee.run(
  %{
    "Strsim.levenshtein (Rust)" => fn -> Strsim.levenshtein(long_a, long_b) end,
    "Levenshtein.distance (Elixir)" => fn -> Levenshtein.distance(long_a, long_b) end
  },
  time: 5,
  memory_time: 2,
  title: "Long strings (1000 chars)"
)
