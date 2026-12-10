cask "credential-daemon" do
  version "0.3.0"
  sha256 "2342f2d2debac31b12a488d619afd9e6b195b9d73f52ceee96ef53e033f8d367"

  url "https://github.com/aws/credential-daemon/releases/download/v#{version}/credsd-macos-aarch64.pkg"
  name "AWS Credential Daemon"
  desc "Local daemon serving short-lived AWS credentials from encrypted storage"
  homepage "https://github.com/aws/credential-daemon"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  pkg "credsd-macos-aarch64.pkg"

  uninstall launchctl: "com.amazon.aws.credsd.daemon",
            pkgutil:   "com.amazon.aws.credsd.daemon",
            delete:    [
              "/usr/local/bin/creds",
              "/usr/local/bin/credsd",
            ]

  zap trash: [
    "~/Library/Application Support/credsd",
    "~/Library/LaunchAgents/com.amazon.aws.credsd.daemon.plist",
  ]
end
