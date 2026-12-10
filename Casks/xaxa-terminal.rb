cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.12"
  sha256 arm:   "31efc0900ef51a42e5e0bbff496352d409e3c9346447980e82e2d4a62646b0f3",
         intel: "d642bb6331fe1d653e3ec60295ea29aebaf392c0d140b8caec8b0495100bb75b"

  url "https://github.com/kilicberkay/XAXA-Terminal/releases/download/v#{version}/XAXA.Terminal_#{version}_#{arch}.dmg"
  name "XAXA Terminal"
  desc "Local-only SSH, SFTP, FTP/FTPS, Telnet, serial and local terminal client"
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
