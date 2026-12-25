cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.41"
  sha256 arm:   "695d64a5fcbfe68aba559ea1fd49a9cd50d6df7234a98545a8a27500fca1d340",
         intel: "7c83e27f535b72120a9868cec3eb7cb25759fd80ad5ec2a9c26569c5ff255a1d"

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
