cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.26"
  sha256 arm:   "83ec10dc7ddeacd3bb318164ba22a2f7d1ef9da15cd00e0b76fc11f8f2ca1c63",
         intel: "e2a008da7f2cc621d18fbec2bd4fdebb7cc335bdc7421fda11c560eb5fba54b6"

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
