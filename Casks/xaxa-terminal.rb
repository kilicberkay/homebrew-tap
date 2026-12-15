cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.23"
  sha256 arm:   "6eda867f7ae3e404e9f66da1f41fadfaf24a1cf43e275a34c2ce9f78c522b9da",
         intel: "d6b2643aea0c62aa971681f9ceb46dabb6260aa9c282e6a232d508cf3b748472"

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
