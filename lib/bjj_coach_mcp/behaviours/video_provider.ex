defmodule BJJCoachMCP.VideoProvider do
  @moduledoc """
  Behaviour for providing BJJ instructional video data.

  This behaviour defines the contract for video search functionality.
  The public skeleton uses a mock implementation, while the private
  BJJ Coach application should implement this with real video data access.
  """

  @doc """
  Search for instructional videos related to a specific position.

  ## Parameters
    * `position_id` - The position identifier to find videos for

  ## Returns
  A list of video maps containing at least:
    * `"title"` - Video title
    * `"url"` - Video URL or identifier

  Additional fields may include:
    * `"instructor"` - Instructor name
    * `"duration"` - Video duration
    * `"difficulty"` - Skill level required
  """
  @callback search_videos(position_id :: String.t()) :: list(map())
end
