cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.22"
  sha256 arm:   "a8ca3707cfa21054ab2d0a5e4902a4e49a610eb6954be3de6c6ec84ec82f7b71",
         intel: "5c1111aac243698c0b688db6527e87dc56f01381faeb961b413a08a28d4be6da"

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
