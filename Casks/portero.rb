cask "portero" do
  version "0.1.0"
  sha256 "6621f4c9d3b1877cdbeb3f25001e0bc6e5a6603e6308d4b1cd4844208269345a"

  url "https://github.com/ohurtadon/portero/releases/download/v#{version}/Portero-#{version}.dmg",
      verified: "github.com/ohurtadon/portero/"
  name "Portero"
  desc "Menu bar app that shows which dev servers listen on your ports"
  homepage "https://ohurtadon.github.io/portero/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Portero.app"
  # The command line tool ships inside the app. Homebrew links it into its own bin directory.
  binary "#{appdir}/Portero.app/Contents/Helpers/portero"

  uninstall quit: "io.github.ohurtadon.portero"

  # Holds the manifests you trusted and your favorites; zap removes it, a plain uninstall keeps it.
  zap trash: [
    "~/Library/Application Support/Portero",
    "~/Library/Preferences/io.github.ohurtadon.portero.plist",
  ]
end
