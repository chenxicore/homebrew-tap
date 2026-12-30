cask "specpilot" do
  arch arm: "arm64"

  version "0.2.0"
  sha256 "2fb5974df3cc8564db4fcd37dfa45944a7c5ba5dc13119e032d43d7d5ae3115e"

  url "https://github.com/chenxicore/spec-pilot/releases/download/v#{version}/SpecPilot-#{version}-macOS-#{arch}.dmg"
  name "SpecPilot"
  desc "Local multi-agent engineering workbench for Codex, Antigravity, Claude Code, OpenCode, and Pi"
  homepage "https://github.com/chenxicore/spec-pilot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "SpecPilot.app"

  zap trash: [
    "~/Library/Application Support/SpecPilot",
    "~/.local/share/specpilot-desktop",
  ]
end
