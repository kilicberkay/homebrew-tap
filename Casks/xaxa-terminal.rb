cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.38"
  sha256 arm:   "61c6e610ebb70ba67755488e777593c7e7e1ef2236212b81547d56ef0f3d50aa",
         intel: "66b8b8034858d478d5e81ebbca29e06336472cc7cff93f8c88c665e77a5cc71b"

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
