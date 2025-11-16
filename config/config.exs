import Config

# Configure the BJJ Coach MCP Server with mock providers
# These are safe for the public repository and return sample data.
#
# In your private application, override these settings in config/prod.exs:
#
#   config :bjjcoach_mcp_server,
#     position_provider: YourApp.PositionProvider,
#     video_provider: YourApp.VideoProvider
#
# Your provider modules must implement the respective behaviours:
# - BJJCoachMCP.PositionProvider
# - BJJCoachMCP.VideoProvider

config :bjjcoach_mcp_server,
  position_provider: BJJCoachMCP.MockPositionProvider,
  video_provider: BJJCoachMCP.MockVideoProvider

# Import environment specific config if available
if File.exists?("config/#{config_env()}.exs") do
  import_config "#{config_env()}.exs"
end
