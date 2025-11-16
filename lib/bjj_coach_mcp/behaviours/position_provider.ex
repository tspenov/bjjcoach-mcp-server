defmodule BJJCoachMCP.PositionProvider do
  @moduledoc """
  Behaviour for providing BJJ position data.

  This behaviour defines the contract that must be implemented by any position
  provider. The public skeleton uses a mock implementation, while the private
  BJJ Coach application should implement this with real data access.
  """

  @doc """
  Search for BJJ positions by name or description.

  ## Parameters
    * `query` - Search term to filter positions

  ## Returns
  A list of position maps containing at least:
    * `"id"` - Unique identifier for the position
    * `"name"` - Display name of the position
  """
  @callback search_positions(query :: String.t()) :: list(map())

  @doc """
  Get detailed metadata for a specific position.

  ## Parameters
    * `id` - The position identifier

  ## Returns
  A map containing position metadata such as:
    * `"id"` - Position identifier
    * `"name"` - Position name
    * `"category"` - Position category (e.g., "Open Guard", "Closed Guard")
    * `"synonyms"` - Alternative names for the position
    * `"description"` - Detailed description
  """
  @callback get_position_metadata(id :: String.t()) :: map()
end
