cask "beam" do
  version "0.1.0"
  sha256 "25fe9a85f944f6b7f108287d683c5bc2635eeb3bb5c361c5973b95fc9248b4ff"

  url "https://github.com/preet665/beam/releases/download/v#{version}/Beam-#{version}.dmg"
  name "Beam"
  desc "Find anything. Launch anything. Instantly. The fastest file search for macOS."
  homepage "https://github.com/preet665/beam"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Beam.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Beam.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.beam.app",
    "~/Library/Caches/com.beam.Beam",
    "~/Library/HTTPStorages/com.beam.app",
    "~/Library/Preferences/com.beam.app.plist",
    "~/Library/Saved Application State/com.beam.app.savedState",
    "~/.config/beam",
  ]
end
