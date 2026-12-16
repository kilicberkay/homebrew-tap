cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.25"
  sha256 arm:   "12a892e367303ad832e51400c0afaf586402f7d1a754a6f14142b2d9bdc89c80",
         intel: "17581ea24b1c0705fe9028b2ea2df2fea28e8da8c7402bdfe10a9219ecc3363f"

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
