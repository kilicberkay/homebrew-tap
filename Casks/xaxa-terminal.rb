cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.18"
  sha256 arm:   "b90f2b039b37b1bd516a883e3dfe2006b8b9ae1e0d4541021355633ff4de686e",
         intel: "130b23dbdf749cc91645475c3cdd3c1355e91c5c4b127cf643a7a9446048db2a"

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
