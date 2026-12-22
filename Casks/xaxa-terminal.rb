cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.36"
  sha256 arm:   "1b2afa6da4362e8103d63950ec12c042778b77c2a755333c73f01f80163e003c",
         intel: "2b2cf9bb6fff025a2c2e65106df946d06bb772fc2e3472cdcd1d4bee78d1f031"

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
