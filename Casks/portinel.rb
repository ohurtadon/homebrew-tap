cask "portinel" do
  version "0.2.1"
  sha256 "51ed4125552b24cc12ac63dfa226916dbed19c0daa32a3458438bfb0f93fc3ce"

  url "https://github.com/ohurtadon/portinel/releases/download/v#{version}/Portinel-#{version}.dmg"
  name "Portinel"
  desc "Rust menu bar app that shows which dev servers listen on your ports"
  homepage "https://ohurtadon.github.io/portinel/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Portinel.app"
  # The command line tool ships inside the app. Homebrew links it into its own bin directory.
  binary "#{appdir}/Portinel.app/Contents/Helpers/portinel"

  uninstall quit: "io.github.ohurtadon.portinel"

  # Holds the manifests you trusted and your favorites; zap removes it, a plain uninstall keeps it.
  zap trash: [
    "~/Library/Application Support/Portinel",
    "~/Library/Preferences/io.github.ohurtadon.portinel.plist",
  ]
end
