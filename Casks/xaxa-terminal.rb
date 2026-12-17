cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.28"
  sha256 arm:   "4ba32d20b015a82b9688730ba9927d85413aaa680bedeab508e4eec66c094401",
         intel: "2e5a7b7867201cbdb083ef81219a31f5acfa2231bf2c2e41a4fc46426c6f76eb"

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
