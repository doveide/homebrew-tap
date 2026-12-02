cask "dove" do
  version "0.1.0"
  sha256 "3ec94b4dea1abcc13f4fd7d987e35ec465a4ad7290a7e315982c271c5e379ba2"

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

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/dove.app"]
  end

  zap trash: [
    "~/.dove",
    "~/Library/Application Support/dove",
  ]
end
