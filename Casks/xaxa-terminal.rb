cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.31"
  sha256 arm:   "fdbb206a0539f2e3847c17342e3ede5b18fec41f9b231046136eb34106b7fb93",
         intel: "9e34359a9c85aeaaf59ef2dff7c0b635a533b851227bc285810c3120f8808c01"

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
