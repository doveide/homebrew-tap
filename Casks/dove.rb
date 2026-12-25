cask "dove" do
  version "0.1.6"
  sha256 "f50f74e88a2dc77ee1c3f124cb71d7184eb3cbda841c9d960bc0820cfe94614c"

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
