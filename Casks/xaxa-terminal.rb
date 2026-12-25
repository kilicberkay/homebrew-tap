cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.40"
  sha256 arm:   "d9aeb010732a3556306e6ac2f5ec07807a2f1f64b44c8b56d96ddfdd8c41851e",
         intel: "ff41730d0e8a6f24db612151d1dfcf1a1594daa149ef3088d2eb1173886028da"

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
