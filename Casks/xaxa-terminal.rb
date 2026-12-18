cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.30"
  sha256 arm:   "76c2d763322072b80c506e71351c17f9930de22a12c9b5537a1a5e1ce52ce99f",
         intel: "41c79c88f9426afd443761a5f82bf3071b5d534633bc0abdbac779505c170672"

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
