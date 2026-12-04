cask "blik" do
  version "1.6"
  sha256 "7c6fc1ee0078b0d5498bcdd2b9be7f79b4aafa7c36a78d9c11ae93702c7eef53"

  url "https://github.com/rsmike/blik/releases/download/v#{version}/Blik-#{version}.zip"
  name "Blik"
  desc "Menu bar reminders to blink, sit up and rest, with a focus timer"
  homepage "https://github.com/rsmike/blik"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Blik.app"

  # Blik is not notarized, so macOS would refuse to open the downloaded copy.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Blik.app"], must_succeed: false
  end

  uninstall quit: "com.rsmike.Blik"

  zap trash: "~/Library/Preferences/com.rsmike.Blik.plist"
end
