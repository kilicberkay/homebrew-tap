cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.16"
  sha256 arm:   "7a0f798a82526246a955cc4c1753fee3e86e1994807a4137f72af64c78da378b",
         intel: "245500be25a3499ce0cc240b1d5f7c7abed6ac7a3176ba1ef57a98385c5839c7"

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
