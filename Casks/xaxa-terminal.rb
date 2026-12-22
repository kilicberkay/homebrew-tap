cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.37"
  sha256 arm:   "514ea2bc1b7865656cea1d22a03d3eb5d99b05edf2ed001daf5aaa60417dbd22",
         intel: "5f4e417d58c82bee89f0df9170d6633827e99247968dc27f720bde7aa4311e1f"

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
