cask "blik" do
  version "1.4"
  sha256 "adf23d86b7f9b857b0d64b72039ae139adb9bfb3aed6d3c388716b6a89f7dfbb"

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
