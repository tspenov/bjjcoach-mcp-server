defmodule BJJCoachMCP.Server do
  @moduledoc """
  BJJ Coach MCP Server implementation.

  This server provides AI assistants with access to BJJ position and video data
  through the Model Context Protocol (MCP).

  ## Tools Provided

  - `search_positions` - Search for BJJ positions by name
  - `get_position_metadata` - Get detailed information about a position
  - `search_videos_for_position` - Find instructional videos for a position

  ## Configuration

  The server uses provider modules configured via Application config:

      config :bjjcoach_mcp_server,
        position_provider: BJJCoachMCP.MockPositionProvider,
        video_provider: BJJCoachMCP.MockVideoProvider

  In your private application, override these with real implementations:

      config :bjjcoach_mcp_server,
        position_provider: YourApp.PositionProvider,
        video_provider: YourApp.VideoProvider
  """

  use Anubis.Server,
    name: "BJJ Coach MCP Server",
    version: "1.0.0",
    capabilities: [:tools]

  require Logger

  alias Anubis.Server.Response

  @impl true
  def init(_client_info, frame) do
    provider_positions = Application.get_env(:bjjcoach_mcp_server, :position_provider)
    provider_videos = Application.get_env(:bjjcoach_mcp_server, :video_provider)

    Logger.info(
      "BJJ Coach MCP Server initializing with providers: #{inspect(provider_positions)}, #{inspect(provider_videos)}"
    )

    {:ok,
     frame
     |> assign(position_provider: provider_positions)
     |> assign(video_provider: provider_videos)
     |> register_tool(
       "search_positions",
       input_schema: %{
         query:
           {:required, :string,
            description: "Search term for BJJ positions (e.g., 'butterfly', 'guard')"}
       },
       description:
         "Search for BJJ positions by name. Returns a list of positions matching the search term."
     )
     |> register_tool(
       "get_position_metadata",
       input_schema: %{
         id:
           {:required, :string,
            description: "Position ID (e.g., 'butterfly_guard', 'closed_guard')"}
       },
       description:
         "Get detailed metadata for a specific BJJ position, including category, synonyms, and description."
     )
     |> register_tool(
       "search_videos_for_position",
       input_schema: %{
         position_id: {:required, :string, description: "Position ID to search videos for"}
       },
       description:
         "Find instructional videos related to a specific BJJ position. Returns video title, URL, instructor, and difficulty level."
     )}
  end

  # Tool Handlers

  @impl true
  def handle_tool_call("search_positions", %{query: query}, frame) do
    provider = frame.assigns.position_provider

    Logger.debug("Searching positions with query: #{query}")

    result = provider.search_positions(query)

    Logger.debug("Found #{length(result)} positions")

    response = Response.tool() |> Response.json(result)
    {:reply, response, frame}
  end

  @impl true
  def handle_tool_call("get_position_metadata", %{id: id}, frame) do
    provider = frame.assigns.position_provider

    Logger.debug("Getting metadata for position: #{id}")

    result = provider.get_position_metadata(id)

    response = Response.tool() |> Response.json(result)
    {:reply, response, frame}
  end

  @impl true
  def handle_tool_call("search_videos_for_position", %{position_id: position_id}, frame) do
    provider = frame.assigns.video_provider

    Logger.debug("Searching videos for position: #{position_id}")

    result = provider.search_videos(position_id)

    Logger.debug("Found #{length(result)} videos")

    response = Response.tool() |> Response.json(result)
    {:reply, response, frame}
  end
end
