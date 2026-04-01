cask "parallax" do
  version "1.0.0"
  sha256 "84bfab9a68b25f866bb67678c5a65f47f2a47178864a18ea33648f6597abedf7"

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
