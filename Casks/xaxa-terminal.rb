cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.29"
  sha256 arm:   "c68a780f24f7c8ac95798e82bd91f08022baac4e544cf2c83e63168e5b6d9ca4",
         intel: "6a9ef12118683a87072a0856a086367c5b2cdc04566b8a0d3c6cb1a45d7af1fe"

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
