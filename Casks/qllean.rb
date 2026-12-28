cask "qllean" do
  version "0.1.0"
  sha256 "5e49fd87c1593e92cdd40209b5b9b3afe628db40f565fd8504556e3643926be3"

  url "https://github.com/oh-research/QLLean/releases/download/v#{version}/qllean-#{version}.dmg"
  name "QLLean"
  desc "Quick Look extension that highlights Lean source files"
  homepage "https://github.com/oh-research/QLLean"

  depends_on macos: :sequoia

  app "QLLean.app"

  # Opening the app once registers the Quick Look extension.
  postflight do
    system_command "/usr/bin/open",
                   args: ["#{appdir}/QLLean.app"]
  end

  zap trash: [
    "~/Library/Application Scripts/com.ohresearch.qllean.qlleanPreview",
    "~/Library/Containers/com.ohresearch.qllean.qlleanPreview",
  ]
end
