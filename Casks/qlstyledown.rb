cask "qlstyledown" do
  version "1.0.3"
  sha256 "62a926685b8bd49d986716efdd48e0582f9bd8337821f0476d665c0157b37d79"

  url "https://github.com/oh-research/QLStyledown/releases/download/v#{version}/qlstyledown-#{version}.dmg"
  name "qlstyledown"
  desc "CSS-customizable Markdown renderer for Quick Look"
  homepage "https://github.com/oh-research/QLStyledown"

  depends_on macos: :sequoia

  app "QLStyledown.app"
  binary "#{appdir}/QLStyledown.app/Contents/MacOS/qlstyledown-cli", target: "qlstyledown"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/QLStyledown.app"]
  end

  zap trash: [
    "~/.qlstyledown",
    "~/Library/Application Scripts/com.ohresearch.qlstyledown",
    "~/Library/Application Scripts/com.ohresearch.qlstyledown.qlstyledownPreview",
    "~/Library/Containers/com.ohresearch.qlstyledown",
    "~/Library/Containers/com.ohresearch.qlstyledown.qlstyledownPreview",
    "~/Library/Group Containers/group.com.ohresearch.qlstyledown",
  ]

  caveats <<~EOS
    Open QLStyledown once to register its Quick Look extension and install the default themes:
      open "#{appdir}/QLStyledown.app"
    If previews stop working after an upgrade, turn the extension back on:
      pluginkit -e use -i com.ohresearch.qlstyledown.qlstyledownPreview
  EOS
end
