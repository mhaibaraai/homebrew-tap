cask "lyra" do
  version "0.3.1"
  sha256 "89ca4139484099bcc3803398f9ca9edc8468ef82b2c55b11881b5495f8f30194"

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
