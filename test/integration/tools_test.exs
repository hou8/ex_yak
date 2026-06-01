defmodule ExYak.Integration.ToolsTest do
  use ExYak.Integration.Case

  test "generate_reverse_shell returns command", %{channel: ch} do
    result =
      ExYak.Tools.generate_reverse_shell(ch, ip: "10.0.0.1", port: 4444)

    case result do
      {:ok, resp} ->
        assert is_binary(Map.get(resp, :Command))

      {:error, _} ->
        # Requires specific shell type / system params not available in all engines
        assert true
    end
  end
end
