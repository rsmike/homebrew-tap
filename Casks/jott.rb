cask "jott" do
  version "1.0"
  sha256 "d3bd5d7efcccb62cab03141286cf05af4c37b60b029da275a36cde833db78a82"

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
