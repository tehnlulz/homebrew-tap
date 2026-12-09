cask "dipswitch" do
  arch arm: "aarch64"

  version "0.9.14"
  sha256 "b5a27514082414f3eeb5e74e9c8d54d0a7342c18378320227994059f4a9b0cec"

  url "https://dl.dipswitch.app/releases/#{version}/Dipswitch_#{version}_#{arch}.dmg",
      verified: "dl.dipswitch.app/releases/"
  name "Dipswitch"
  desc "Disk, network, slowdown, clipboard and dictation tools for Apple silicon Macs"
  homepage "https://dipswitch.app/"

  livecheck do
    url "https://dl.dipswitch.app/channels/stable.json"
    strategy :json do |json|
      json["releases"]&.first&.dig("version")
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Dipswitch.app"

  uninstall quit: "com.dipswitch.app"

  zap trash: [
    "~/Library/Application Support/com.dipswitch.app",
    "~/Library/Caches/com.dipswitch.app",
    "~/Library/Preferences/com.dipswitch.app.plist",
    "~/Library/WebKit/com.dipswitch.app",
  ]
end
