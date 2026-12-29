cask "quickopen" do
  version "1.0.4"
  sha256 "adc444560e849957e03fc7f2c932ca5111dbb78dd93f58fad08bc99f934561f1"

  url "https://github.com/oh-research/QuickOpen/releases/download/v#{version}/quickopen-#{version}.dmg"
  name "QuickOpen"
  desc "Open Finder files and folders in any app with shortcuts, clicks, or gestures"
  homepage "https://github.com/oh-research/QuickOpen"

  depends_on macos: :sonoma

  app "QuickOpen.app"

  zap trash: "~/Library/Preferences/com.ohresearch.QuickOpen.plist"

  caveats <<~EOS
    Open QuickOpen once to finish setup:
      open "#{appdir}/QuickOpen.app"
  EOS
end
