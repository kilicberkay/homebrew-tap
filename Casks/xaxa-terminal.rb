cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.39"
  sha256 arm:   "ef9bce46e59eaf934e88e83541a411e12836e1690c6e9a8c3b8b666141188b42",
         intel: "0b470a15b5d4d69d77cec1855907e72fe7c5423c38dc8e03e95f59ddcceeb63c"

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
