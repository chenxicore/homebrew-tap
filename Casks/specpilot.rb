cask "specpilot" do
  arch arm: "arm64"

  version "0.1.1"
  sha256 "b781bf661c41fbfb1f55be55e6bc02a8155e784a295ad401649c286339ac9bc9"

  url "https://github.com/chenxicore/spec-pilot/releases/download/v#{version}/SpecPilot-#{version}-macOS-#{arch}.dmg"
  name "SpecPilot"
  desc "Local multi-agent engineering workbench for Codex, Antigravity, Claude Code, OpenCode, and Pi"
  homepage "https://github.com/chenxicore/spec-pilot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "SpecPilot.app"

  zap trash: [
    "~/Library/Application Support/SpecPilot",
    "~/.local/share/specpilot-desktop",
  ]
end
