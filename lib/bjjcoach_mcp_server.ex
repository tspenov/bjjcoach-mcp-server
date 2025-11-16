defmodule BJJCoachMCPServer.Application do
  @moduledoc """
  BJJ Coach MCP Server Application.

  This application starts the Anubis MCP server registry and the BJJ Coach MCP server.
  The server is configured to use streamable HTTP transport by default.

  ## Usage in Private Application

  To use this in your private Phoenix application:

  1. Add to your dependencies in `mix.exs`:

      defp deps do
        [
          {:bjjcoach_mcp_server, path: "../bjjcoach_mcp_server"}
        ]
      end

  2. Configure your providers in `config/prod.exs`:

      config :bjjcoach_mcp_server,
        position_provider: YourApp.PositionProvider,
        video_provider: YourApp.VideoProvider

  3. Add to your Phoenix router:

      forward "/mcp", Anubis.Server.Transport.StreamableHTTP.Plug,
        server: BJJCoachMCP.Server

  Your MCP endpoint will be available at `https://yourdomain.com/mcp`
  """

  use Application

  require Logger

  @impl true
  def start(_type, _args) do
    Logger.info("Starting BJJ Coach MCP Server...")

    children = [
      Anubis.Server.Registry,
      {BJJCoachMCP.Server, transport: :streamable_http}
    ]

    opts = [strategy: :one_for_one, name: BJJCoachMCPServer.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
