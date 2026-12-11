cask "dove" do
  version "0.1.3"
  sha256 "2632160ab6a5976cea94869f5d414f0f79a01a534e6f7cb78c2807eb0b628faa"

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
