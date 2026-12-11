cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.15"
  sha256 arm:   "233b092c704d85bf1c5d404391aabe2bc28e9596c2b9a65c2616999ebed10d53",
         intel: "9a0af263e9b3cab3f9587e27535cadabf8f4df1e5f07ad0cf1956d1171903f14"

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
