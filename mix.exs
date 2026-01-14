defmodule Strsim.MixProject do
  use Mix.Project

  @version "0.1.0"
  @source_url "https://github.com/havenwood/strsim"

  def project do
    [
      app: :strsim,
      version: @version,
      elixir: "~> 1.15",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      description: description(),
      package: package(),
      docs: docs()
    ]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp deps do
    [
      {:rustler, "~> 0.37.1", runtime: false},
      {:ex_doc, "~> 0.35", only: :dev, runtime: false},
      {:benchee, "~> 1.3", only: :dev, runtime: false},
      {:levenshtein, "~> 0.3", only: :dev, runtime: false},
      {:the_fuzz, "~> 0.6.0", only: :dev, runtime: false}
    ]
  end

  defp description do
    "Fast string similarity metrics powered by Rust. Includes Levenshtein, Damerau-Levenshtein, Jaro, Jaro-Winkler, Hamming and Sørensen-Dice."
  end

  defp package do
    [
      name: "strsim",
      licenses: ["MIT"],
      links: %{"GitHub" => @source_url},
      files:
        ~w(lib native/strsim/src native/strsim/Cargo.toml native/strsim/Cargo.lock Cargo.toml .formatter.exs mix.exs README.md LICENSE)
    ]
  end

  defp docs do
    [
      main: "Strsim",
      source_url: @source_url,
      source_ref: "v#{@version}"
    ]
  end
end
