cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.19"
  sha256 arm:   "a32bbab36cb886cea54fc4baf878c639bc97d71b3660af0574e412486455dbef",
         intel: "c068d481e74d2b5fa986fce530bb54bfa1e5623ef913c841a291955d38891231"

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
