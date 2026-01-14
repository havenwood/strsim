short_a = "night"
short_b = "nacht"

medium_a = "the quick brown fox jumps over the lazy dog"
medium_b = "the quikc brown fax jumped over teh lazy dogs"

long_a = String.duplicate("abcdefghij", 100)
long_b = String.duplicate("abcdefghik", 100)

Benchee.run(
  %{
    "Strsim.sorensen_dice (Rust)" => fn -> Strsim.sorensen_dice(short_a, short_b) end,
    "TheFuzz.Similarity.DiceSorensen (Elixir)" => fn -> TheFuzz.Similarity.DiceSorensen.compare(short_a, short_b) end
  },
  time: 5,
  memory_time: 2,
  title: "Short strings (5 chars)"
)

Benchee.run(
  %{
    "Strsim.sorensen_dice (Rust)" => fn -> Strsim.sorensen_dice(medium_a, medium_b) end,
    "TheFuzz.Similarity.DiceSorensen (Elixir)" => fn -> TheFuzz.Similarity.DiceSorensen.compare(medium_a, medium_b) end
  },
  time: 5,
  memory_time: 2,
  title: "Medium strings (~45 chars)"
)

Benchee.run(
  %{
    "Strsim.sorensen_dice (Rust)" => fn -> Strsim.sorensen_dice(long_a, long_b) end,
    "TheFuzz.Similarity.DiceSorensen (Elixir)" => fn -> TheFuzz.Similarity.DiceSorensen.compare(long_a, long_b) end
  },
  time: 5,
  memory_time: 2,
  title: "Long strings (1000 chars)"
)
