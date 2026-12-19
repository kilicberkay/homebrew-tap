cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.34"
  sha256 arm:   "34b1ea2c7f8bbe7bd72411bdba2b36041b6155d8cf867f4e43ed13cc38d36d0b",
         intel: "39ed3f1cbc309aced10d343e379a7e898c2c904b5a5a4d3136f6f8013dbd5ec4"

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
