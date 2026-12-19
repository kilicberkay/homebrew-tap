cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.32"
  sha256 arm:   "e7734054d73d74200c8f02cbc0482b42a7718c6e4c49ad0b064e37245fa60762",
         intel: "84dfbb498d808d18b0632470f6724213f4f37e8721b2b3e6fe1948f4b006ae4d"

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
