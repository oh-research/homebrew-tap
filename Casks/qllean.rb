cask "qllean" do
  version "0.1.2"
  sha256 "7401359222a444ca606089a7b7719c3462096b324158d8bd819c25247dd0ec04"

  url "https://github.com/oh-research/QLLean/releases/download/v#{version}/qllean-#{version}.dmg"
  name "QLLean"
  desc "Quick Look extension that highlights Lean source files"
  homepage "https://github.com/oh-research/QLLean"

  depends_on macos: :sequoia

  app "QLLean.app"

  zap trash: [
    "~/Library/Application Scripts/com.ohresearch.qllean.qlleanPreview",
    "~/Library/Containers/com.ohresearch.qllean.qlleanPreview",
  ]

  caveats <<~EOS
    Open QLLean once to register its Quick Look extension:
      open "#{appdir}/QLLean.app"
  EOS
end
