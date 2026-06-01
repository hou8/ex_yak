defmodule ExYak.Sitemap do
  @moduledoc """
  Client for Yaklang Sitemap API.
  """

  alias ExYak.Generated.Ypb.Yak.Stub

  @doc "Generate website tree from targets."
  @spec generate(GRPC.Channel.t(), String.t()) :: {:ok, struct()} | {:error, term()}
  def generate(channel, targets) when is_binary(targets) do
    req = %ExYak.Generated.Ypb.GenerateWebsiteTreeRequest{Targets: targets}

    Stub.generate_website_tree(channel, req)
  end
end
