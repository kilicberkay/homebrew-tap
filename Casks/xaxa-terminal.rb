cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.33"
  sha256 arm:   "7ad1acf96f00b79d446dbe4d2e30798b29c7480cfe463e1401eb3da1e10e5dc8",
         intel: "7eeae379984682f78669e33444a7e0557999489a46441bbec7f3a142ef34b045"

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
