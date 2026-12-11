cask "xaxa-terminal" do
  arch arm: "aarch64", intel: "x64"

  version "0.9.13"
  sha256 arm:   "a1ed72a7c533234a22d2b377794f1e003ba004fb0dee73aadcb14b786d5c0f33",
         intel: "b4776cfdfc01c918e2bb323c1c890032e48403be1f5f68a855877fe2480b74aa"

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
