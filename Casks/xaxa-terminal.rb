cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.14"
  sha256 arm:   "0969ae3eecb79f2a99a2e0261080add299c68f9e6c7538cb5827b1a770b2d530",
         intel: "6b276d0859157e608c97c98c2890d30dc19b32122034eec029ab64246c33a95b"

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
