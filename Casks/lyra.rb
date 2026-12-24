cask "lyra" do
  version "0.4.0"
  sha256 "f6e67d4fa2bfcadce27347023f2d92f35385a3e97e8017fb6289da23112e94f9"

  url "https://github.com/mhaibaraai/Lyra/releases/download/v#{version}/Lyra-#{version}-macOS-universal.zip"
  name "Lyra"
  desc "Desktop lyrics for Apple Music and Spotify on macOS"
  homepage "https://github.com/mhaibaraai/Lyra"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Lyra.app"

  zap trash: [
    "~/Library/Application Support/Lyra",
    "~/Library/Caches/app.lyra.Lyra",
    "~/Library/Preferences/app.lyra.Lyra.plist",
  ]

  caveats <<~EOS
    Lyra is ad hoc signed and not notarized by Apple.
    If macOS blocks the app on first launch, run:
      xattr -dr com.apple.quarantine "/Applications/Lyra.app"
    Or install with:
      brew install --cask --no-quarantine mhaibaraai/tap/lyra
  EOS
end
