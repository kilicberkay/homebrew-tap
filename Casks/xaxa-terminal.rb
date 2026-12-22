cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.35"
  sha256 arm:   "4fc4e6ba32f864da3b6793917ef589be1be4cd693dcf1a689456efb0ee0b095c",
         intel: "d77292f3b7ee348367364083c8db568d53fa460d6f81fb6f392a5adc1d626385"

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
