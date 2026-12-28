cask "sniq" do
  version "1.5.1"
  sha256 "0b4b4d02b7c05c9d5414af84e1a8a5b20d806874e1beb3ec5bb305448e60326c"

  url "https://github.com/oh-research/Sniq/releases/download/v#{version}/sniq-#{version}.dmg"
  name "Sniq"
  desc "Snap windows to a custom grid with modifier-key drag"
  homepage "https://github.com/oh-research/Sniq"

  depends_on macos: :sequoia

  app "Sniq.app"

  zap trash: [
    "~/Library/Application Support/Sniq",
    "~/Library/Preferences/com.ohresearch.sniq.plist",
  ]

  caveats <<~EOS
    Open Sniq once to finish setup:
      open "#{appdir}/Sniq.app"
  EOS
end
