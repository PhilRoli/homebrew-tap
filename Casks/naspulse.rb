cask "naspulse" do
  version "1.0.0"
  sha256 "539a5f93978ded71a419b92aacd177c551113b548c6444278b5c70e986eda745"

  url "https://github.com/PhilRoli/naspulse/releases/download/v#{version}/NASPulse-#{version}.app.zip"
  name "NASPulse"
  desc "Menu bar app that shows and automatically remounts your NAS shares"
  homepage "https://github.com/PhilRoli/naspulse"

  depends_on macos: :ventura

  app "NASPulse.app"

  zap trash: "~/Library/Preferences/com.philipp.NASPulse.plist"

  caveats do
    <<~EOS
      NASPulse is ad-hoc signed (not notarized). On first launch, right-click
      the app in Finder and choose "Open" to bypass Gatekeeper, or run:
        xattr -dr com.apple.quarantine /Applications/NASPulse.app
    EOS
  end
end
