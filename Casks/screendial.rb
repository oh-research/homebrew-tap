cask "screendial" do
  version "0.3.0"
  sha256 "53b08054686df0da23f0d3db132b7098933335fa32b65e13528cd6b10c0e387b"

  url "https://github.com/oh-research/ScreenDial/releases/download/v#{version}/screendial-#{version}.dmg"
  name "ScreenDial"
  desc "One-click display presets for brightness, color temperature, and appearance mode"
  homepage "https://github.com/oh-research/ScreenDial"

  depends_on macos: :sequoia

  app "ScreenDial.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ScreenDial.app"]
  end

  zap trash: [
    "~/Library/Application Support/ScreenDial",
    "~/Library/Preferences/com.ohresearch.screendial.plist",
  ]

  caveats <<~EOS
    Open ScreenDial once to finish setup:
      open "#{appdir}/ScreenDial.app"
  EOS
end
