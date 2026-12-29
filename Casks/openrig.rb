cask "openrig" do
  version "1.1.0"
  sha256 "cce0a7f5beee3e1cfcc9d8cfc978c4753e059af1311737b176504cbeb4f1b377"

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
