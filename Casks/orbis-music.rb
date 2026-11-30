# shortcut: version :latest means `brew upgrade` skips it (the in-app updater handles updates);
# pin version+sha256 per release if brew-driven upgrades are wanted.
cask "orbis-music" do
  version :latest
  sha256 :no_check

  url "https://github.com/vunamhung/orbis-music/releases/latest/download/Orbis-Music-macos.zip"
  name "Orbis Music"
  desc "Audiophile music player"
  homepage "https://github.com/vunamhung/orbis-music"

  depends_on arch: :arm64

  app "Orbis Music.app"

  # The release is ad-hoc signed, not notarized: without this Gatekeeper refuses to open it.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Orbis Music.app"]
  end

  zap trash: [
    "~/.config/orbis-music",
    "~/Library/Application Support/app.orbis.music",
  ]
end
