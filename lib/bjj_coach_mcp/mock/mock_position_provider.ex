defmodule BJJCoachMCP.MockPositionProvider do
  @moduledoc """
  Mock implementation of the PositionProvider behaviour.

  This provider returns sample BJJ position data for demonstration purposes.
  In a private application, replace this with real database/API access.
  """

  @behaviour BJJCoachMCP.PositionProvider

  @impl true
  def search_positions(query) do
    sample_positions()
    |> Enum.filter(fn pos ->
      String.contains?(String.downcase(pos["name"]), String.downcase(query))
    end)
  end

  @impl true
  def get_position_metadata("butterfly_guard") do
    %{
      "id" => "butterfly_guard",
      "name" => "Butterfly Guard",
      "category" => "Open Guard / Seated",
      "synonyms" => ["Elevated Guard", "Hook Guard"],
      "description" =>
        "A seated guard position where both legs hook inside the opponent's thighs. " <>
          "Common sweeps include the basic butterfly sweep and overhook sweep."
    }
  end

  def get_position_metadata("closed_guard") do
    %{
      "id" => "closed_guard",
      "name" => "Closed Guard",
      "category" => "Guard / Bottom",
      "synonyms" => ["Full Guard"],
      "description" =>
        "A fundamental guard position where the legs are locked around the opponent's waist. " <>
          "Offers excellent control and numerous attack options."
    }
  end

  def get_position_metadata("mount") do
    %{
      "id" => "mount",
      "name" => "Mount",
      "category" => "Top Position / Dominant",
      "synonyms" => ["Full Mount"],
      "description" =>
        "A dominant top position sitting on the opponent's torso. " <>
          "One of the most controlling positions in BJJ."
    }
  end

  def get_position_metadata("side_control") do
    %{
      "id" => "side_control",
      "name" => "Side Control",
      "category" => "Top Position / Dominant",
      "synonyms" => ["Side Mount", "Cross Side"],
      "description" =>
        "A fundamental top control position perpendicular to the opponent. " <>
          "Offers strong control and transition opportunities."
    }
  end

  def get_position_metadata(id) do
    %{
      "id" => id,
      "name" => "Unknown Position",
      "category" => "Unknown",
      "description" => "Position metadata not available in mock provider."
    }
  end

  defp sample_positions do
    [
      %{"id" => "butterfly_guard", "name" => "Butterfly Guard"},
      %{"id" => "closed_guard", "name" => "Closed Guard"},
      %{"id" => "mount", "name" => "Mount"},
      %{"id" => "side_control", "name" => "Side Control"},
      %{"id" => "back_control", "name" => "Back Control"},
      %{"id" => "knee_shield", "name" => "Knee Shield"},
      %{"id" => "half_guard", "name" => "Half Guard"},
      %{"id" => "spider_guard", "name" => "Spider Guard"}
    ]
  end
end
