cask "jott" do
  version "1.1"
  sha256 "fa50276d472b0104e02c4e12613ac21e54dfb330054c6953f8c4d6ea585e3286"

  url "https://github.com/rsmike/jott/releases/download/v#{version}/Jott-#{version}.zip"
  name "Jott"
  desc "Floating plain-text scratchpad with Markdown styled in place"
  homepage "https://github.com/rsmike/jott"

  depends_on macos: :tahoe

  app "Jott.app"

  # Jott is not notarized, so macOS would refuse to open the downloaded copy.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Jott.app"], must_succeed: false
  end

  uninstall quit: "app.jott.Jott"

  zap trash: "~/Library/Preferences/app.jott.Jott.plist"
end
