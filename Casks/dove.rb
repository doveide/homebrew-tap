cask "dove" do
  version "0.1.7"
  sha256 "3d0bb10fdea213b4536907d37cf9705a04228b581363f5e945f8984289c99fe4"

  url "https://github.com/doveide/dove/releases/download/v#{version}/dove-#{version}-arm64.dmg"
  name "dove"
  desc "Native Rust IDE with a team of coding agents"
  homepage "https://github.com/doveide/dove"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "dove.app"
  # The dove command: the app's own binary, which hands the folder to the
  # running dove or starts it through LaunchServices.
  binary "#{appdir}/dove.app/Contents/MacOS/dove"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/dove.app"]
  end

  zap trash: [
    "~/.dove",
    "~/Library/Application Support/dove",
  ]
end
