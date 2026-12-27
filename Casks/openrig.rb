cask "openrig" do
  version "1.0.3"
  sha256 "43a1c43b0850ea9c40256af4079fe0b0230354efdc8e0ff4da5b00d6eaeba283"

  url "https://github.com/naveenkash/openrig/releases/download/v#{version}/OpenRig-#{version}-macOS.pkg"
  name "OpenRig"
  desc "Guitar and bass amp and effects rig, as an app and VST3, AU and CLAP plug-ins"
  homepage "https://naveenkash.github.io/openrig/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  pkg "OpenRig-#{version}-macOS.pkg"

  uninstall pkgutil: "org.openrig.*"

  zap trash: [
    "~/Library/OpenRig",
    "~/Library/Preferences/org.openrig.openrig.plist",
  ]

  caveats <<~EOS
    Presets, captures and recordings in ~/Documents/OpenRig are kept when
    OpenRig is uninstalled.
  EOS
end
