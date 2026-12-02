cask "quarterdeck" do
  version "0.7.1"
  sha256 "723def84564a5c740a53ef727c3ef81525732cfa472522e73946f7c97a87219f"

  url "https://github.com/demircraftco/homebrew-quarterdeck/releases/download/v#{version}/Quarterdeck-#{version}-arm64-mac.zip"
  name "Quarterdeck"
  desc "Run and supervise several Claude Code sessions side by side"
  homepage "https://github.com/demircraftco/homebrew-quarterdeck"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Quarterdeck.app"

  # ~/Quarterdeck is the user's work and is never removed.
  zap trash: [
    "~/.quarterdeck",
    "~/Library/Application Support/quarterdeck",
  ]

  # An upgrade replaces the app on disk; a copy that is already running stays on the old version (issue #2).
  caveats <<~EOS
    Quarterdeck runs Claude Code, which you install and sign in to yourself:
      https://docs.anthropic.com/en/docs/claude-code
    After an upgrade: Quit and reopen Quarterdeck to load the new version.
  EOS
end
