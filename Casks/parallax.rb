cask "parallax" do
  version "1.1.0"
  sha256 "6d9787cf83a42334a1c965d7bbf3f756253cfb793bcfd9a72c8f2ea1f8115d01"

  url "https://github.com/aaronjenkins/parallax/releases/download/v#{version}/Parallax-#{version}.zip"
  name "Parallax"
  desc "Menubar app for switching between monitor arrangements"
  homepage "https://github.com/aaronjenkins/parallax"

  app "Parallax.app"

  caveats <<~EOS
    Parallax is unsigned. On first launch:
      1. Right-click Parallax.app > Open
      2. Click "Open" on the Gatekeeper warning
    This only needs to be done once.

    Global hotkeys require Accessibility permission:
      System Settings > Privacy & Security > Accessibility
  EOS

  zap trash: [
    "~/Library/Application Support/Parallax",
  ]
end
