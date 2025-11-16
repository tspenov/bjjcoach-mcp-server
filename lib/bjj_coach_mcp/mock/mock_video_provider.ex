defmodule BJJCoachMCP.MockVideoProvider do
  @moduledoc """
  Mock implementation of the VideoProvider behaviour.

  This provider returns sample video data for demonstration purposes.
  In a private application, replace this with real video database/API access.
  """

  @behaviour BJJCoachMCP.VideoProvider

  @impl true
  def search_videos(position_id) do
    mock_videos()
    |> Map.get(position_id, default_videos())
  end

  defp mock_videos do
    %{
      "butterfly_guard" => [
        %{
          "title" => "Butterfly Guard Basics - Fundamentals",
          "url" => "https://youtube.com/example/butterfly-basics",
          "instructor" => "John Danaher",
          "duration" => "12:30",
          "difficulty" => "beginner"
        },
        %{
          "title" => "Advanced Butterfly Sweeps",
          "url" => "https://youtube.com/example/butterfly-sweeps",
          "instructor" => "Marcelo Garcia",
          "duration" => "18:45",
          "difficulty" => "advanced"
        },
        %{
          "title" => "Butterfly Guard to Back Take",
          "url" => "https://youtube.com/example/butterfly-back",
          "instructor" => "Gordon Ryan",
          "duration" => "15:20",
          "difficulty" => "intermediate"
        }
      ],
      "closed_guard" => [
        %{
          "title" => "Closed Guard Fundamentals",
          "url" => "https://youtube.com/example/closed-guard-basics",
          "instructor" => "Roger Gracie",
          "duration" => "14:30",
          "difficulty" => "beginner"
        },
        %{
          "title" => "Breaking Posture in Closed Guard",
          "url" => "https://youtube.com/example/posture-break",
          "instructor" => "Bernardo Faria",
          "duration" => "10:15",
          "difficulty" => "beginner"
        }
      ],
      "mount" => [
        %{
          "title" => "Mount Escapes for Beginners",
          "url" => "https://youtube.com/example/mount-escape",
          "instructor" => "Renzo Gracie",
          "duration" => "16:40",
          "difficulty" => "beginner"
        },
        %{
          "title" => "Maintaining Mount Position",
          "url" => "https://youtube.com/example/mount-control",
          "instructor" => "Keenan Cornelius",
          "duration" => "20:30",
          "difficulty" => "intermediate"
        }
      ]
    }
  end

  defp default_videos do
    [
      %{
        "title" => "General BJJ Techniques",
        "url" => "https://youtube.com/example/general-bjj",
        "instructor" => "Generic Instructor",
        "duration" => "10:00",
        "difficulty" => "beginner"
      }
    ]
  end
end
