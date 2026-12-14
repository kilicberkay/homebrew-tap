cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.20"
  sha256 arm:   "f755cafbf5aac0aa3af5f96d68804dceb0167767d49a550c58a45f3540439874",
         intel: "b8c5d6b8552297be3dbbb631718d70db412f5a786b3de7ad8757355bf0775040"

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
