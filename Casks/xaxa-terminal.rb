cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.27"
  sha256 arm:   "ac85210c09b7ee0250dbad58e115938e2de63749e9288c4db7adb3bf83d796d6",
         intel: "f7299155603071110f5eff572b4f9bbc33a0e6ab62d1c337d62b62662a549d13"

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
