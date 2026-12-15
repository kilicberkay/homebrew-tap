cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.24"
  sha256 arm:   "56801a694c8d3c9f3dd214e91cede4c8d251e9292d63836f73d42bd57cab79ed",
         intel: "0930ee2a1ea49bbb6466d8b3690aad8c97ede7301c0d5e225a09cf365b99644c"

  url "https://github.com/kilicberkay/XAXA-Terminal/releases/download/v#{version}/XAXA.Terminal_#{version}_#{arch}.dmg"
  name "XAXA Terminal"
  desc "Local-only SSH, SFTP, FTP/FTPS, S3, WebDAV, VNC, RDP and terminal client"
  homepage "https://github.com/kilicberkay/XAXA-Terminal"

  depends_on macos: ">= :catalina"

  app "XAXA Terminal.app"
  binary "#{appdir}/XAXA Terminal.app/Contents/MacOS/xaxa-terminal"

  zap trash: [
    "~/Library/Application Support/com.xaxa.terminal",
    "~/Library/Caches/com.xaxa.terminal",
    "~/Library/Preferences/com.xaxa.terminal.plist",
  ]
end
