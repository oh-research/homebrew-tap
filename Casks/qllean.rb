cask "qllean" do
  version "0.1.1"
  sha256 "71a232e7153d91e37831a7084576821cfa5b2bd2eac13831a67456c52f6bdb80"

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
