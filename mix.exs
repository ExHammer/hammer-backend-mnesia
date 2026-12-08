defmodule Hammer.Backend.Mnesia.MixProject do
  use Mix.Project

  @version "0.7.1"

  def project do
    [
      app: :hammer_backend_mnesia,
      version: @version,
      elixir: "~> 1.17",
      start_permanent: Mix.env() == :prod,
      description: "Mnesia backend for Hammer rate-limiter",
      source_url: "https://github.com/ExHammer/hammer-backend-mnesia",
      homepage_url: "https://github.com/ExHammer/hammer-backend-mnesia",
      docs: docs(),
      deps: deps(),
      aliases: aliases(),
      package: package(),
      hex: hex(),
      test_coverage: [summary: [threshold: 85]]
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger, :mnesia]
    ]
  end

  def docs do
    [
      main: "readme",
      extras: ["README.md", "CHANGELOG.md"],
      source_ref: "v#{@version}"
    ]
  end

  def cli do
    [preferred_envs: [precommit: :test]]
  end

  # `mix precommit` runs the same checks as CI.
  defp aliases do
    [
      precommit: [
        "deps.unlock --check-unused",
        "compile --warnings-as-errors",
        "format --check-formatted",
        "credo --strict",
        "test --warnings-as-errors --cover --include slow"
      ]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:benchee, "~> 1.2", only: :bench},
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:mix_audit, "~> 2.1", only: [:dev, :test], runtime: false},
      {:dialyxir, "~> 1.4", only: [:dev], runtime: false},
      {:ex_doc, "~> 0.35", only: :dev},
      {:hammer, "~> 7.0"}
    ]
  end

  # Supply-chain hardening: ignore Hex releases younger than 7 days when resolving
  # deps (needs Hex >= 2.6.0). Does not apply to installs from mix.lock.
  # Urgent fix: HEX_COOLDOWN=0d mix deps.update <pkg>
  defp hex do
    [cooldown: "7d"]
  end

  defp package do
    [
      name: :hammer_backend_mnesia,
      maintainers: ["Emmanuel Pinault", "June Kelly"],
      licenses: ["MIT"],
      links: %{
        "GitHub" => "https://github.com/ExHammer/hammer-backend-mnesia",
        "Changelog" =>
          "https://github.com/ExHammer/hammer-backend-mnesia/blob/master/CHANGELOG.md"
      }
    ]
  end
end
