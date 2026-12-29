cask "screendial" do
  version "0.3.1"
  sha256 "e6d6f2e1894664361ec7e46541cbf1b97afc3f392dcc4b352b049c4e2d4edf4e"

  url "https://github.com/oh-research/ScreenDial/releases/download/v#{version}/screendial-#{version}.dmg"
  name "ScreenDial"
  desc "One-click display presets for brightness, color temperature, and appearance mode"
  homepage "https://github.com/oh-research/ScreenDial"

  depends_on macos: :sequoia

  app "ScreenDial.app"

  zap trash: [
    "~/Library/Application Support/ScreenDial",
    "~/Library/Preferences/com.ohresearch.screendial.plist",
  ]

  caveats <<~EOS
    Open ScreenDial once to finish setup:
      open "#{appdir}/ScreenDial.app"
  EOS
end
