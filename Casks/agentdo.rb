cask "agentdo" do
  version "0.12.0"
  sha256 "22ec5a756d7745c5ce20c51218b9901e1ae182a43e06f09cf91ae484da623ff3"

  url "https://github.com/ad9aio/AgentDo/releases/download/v#{version}/AgentDo-#{version}-macos-universal.dmg",
      verified: "github.com/ad9aio/AgentDo/"
  name "AgentDo"
  desc "Native Rust AI desktop workspace with Context Deck & 1-sec rollback for 22 tools"
  homepage "https://ad9.ai/en/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "AgentDo.app"

  zap trash: [
    "~/Library/Application Support/ai.ad9.agentdo",
    "~/Library/Caches/ai.ad9.agentdo",
  ]
end
