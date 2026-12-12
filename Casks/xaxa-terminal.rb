cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.17"
  sha256 arm:   "bc7ffa827a4ce635250fbc61ac442200da3b0d4508c78522aad5a3fe39c41b02",
         intel: "83516ebbbb38601780f767e6c9622c57b7790206874c9737ca08b2b91c045b53"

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
