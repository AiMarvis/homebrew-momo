cask "momo" do
  version "0.5.8"
  sha256 "9197e2eecc700d47e54776cceaf63afdacfaab60430803381221c55bbe474094"

  url "https://github.com/AiMarvis/momo/releases/download/#{version}/Momo.app.tar.gz"
  name "Momo"
  desc "Local-first Markdown knowledge workspace for macOS"
  homepage "https://github.com/AiMarvis/momo"

  livecheck do
    url "https://github.com/AiMarvis/momo/releases/latest"
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :catalina

  app "Momo.app"

  zap trash: [
    "~/Library/Application Support/mom.momo.app",
    "~/Library/Caches/mom.momo.app",
    "~/Library/Logs/mom.momo.app",
    "~/Library/Saved Application State/mom.momo.app.savedState",
    "~/Library/WebKit/mom.momo.app",
  ]
end
