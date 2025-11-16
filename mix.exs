defmodule BjjcoachMcpServer.MixProject do
  use Mix.Project

  def project do
    [
      app: :bjjcoach_mcp_server,
      version: "0.1.0",
      elixir: "~> 1.16",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {BJJCoachMCPServer.Application, []}
    ]
  end

  defp deps do
    [
      {:anubis_mcp, "~> 0.15.0"},
      {:jason, "~> 1.4"},
      {:plug_cowboy, "~> 2.7", optional: true}
    ]
  end
end
