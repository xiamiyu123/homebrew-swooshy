cask "swooshy" do
  version "2.6.20"
  sha256 "8f73f5694e2343625ffbda99ad94152ad66315ba9f06efe8b980dfbe808e3e0c"

  url "https://github.com/xiamiyu123/Swooshy/releases/download/v2.6.20/Swooshy-macOS-v2.6.20.zip",
      verified: "github.com/xiamiyu123/Swooshy/"
  name "Swooshy"
  desc "Open-source macOS touchpad-first window utility"
  homepage "https://github.com/xiamiyu123/Swooshy"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Swooshy.app"

  uninstall quit:       "com.xiamiyu123.swooshy",
            on_upgrade: :quit

  zap trash: [
    "~/Library/Application Support/Swooshy",
    "~/Library/Logs/Swooshy",
    "~/Library/Preferences/com.xiamiyu123.swooshy.plist",
  ]

  caveats <<~EOS
    Homebrew will ask Swooshy to quit during uninstall and upgrade so the app can be replaced safely.
    Reopen Swooshy after the command finishes if you want to keep using it.
  EOS
end
