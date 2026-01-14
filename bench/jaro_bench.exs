short_a = "martha"
short_b = "marhta"

medium_a = "the quick brown fox jumps over the lazy dog"
medium_b = "the quikc brown fax jumped over teh lazy dogs"

long_a = String.duplicate("abcdefghij", 100)
long_b = String.duplicate("abcdefghik", 100)

Benchee.run(
  %{
    "Strsim.jaro (Rust)" => fn -> Strsim.jaro(short_a, short_b) end,
    "String.jaro_distance (Elixir)" => fn -> String.jaro_distance(short_a, short_b) end
  },
  time: 5,
  memory_time: 2,
  title: "Short strings (6 chars)"
)

Benchee.run(
  %{
    "Strsim.jaro (Rust)" => fn -> Strsim.jaro(medium_a, medium_b) end,
    "String.jaro_distance (Elixir)" => fn -> String.jaro_distance(medium_a, medium_b) end
  },
  time: 5,
  memory_time: 2,
  title: "Medium strings (~45 chars)"
)

Benchee.run(
  %{
    "Strsim.jaro (Rust)" => fn -> Strsim.jaro(long_a, long_b) end,
    "String.jaro_distance (Elixir)" => fn -> String.jaro_distance(long_a, long_b) end
  },
  time: 5,
  memory_time: 2,
  title: "Long strings (1000 chars)"
)
