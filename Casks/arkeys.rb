cask "arkeys" do
  version "0.2.0"
  sha256 "778dfab1d48179e96e6792dfbbde3384314a5137d5e2a59050359777d27e87d8"

  url "https://github.com/palmcivet/Arkeys/releases/download/v#{version}/Arkeys-#{version}.zip"
  name "Arkeys"
  desc "Map keyboard shortcuts to mouse clicks inside a target app"
  homepage "https://github.com/palmcivet/Arkeys"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Arkeys.app"

  uninstall quit: "palmcivet.arkeys"

  zap trash: [
    "~/Library/Application Support/Arkeys",
    "~/Library/Preferences/palmcivet.arkeys.plist",
  ]
end
