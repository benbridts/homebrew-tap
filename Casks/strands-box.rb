cask "strands-box" do
  version "0.4.1"
  sha256 "7744ea80b5b996247a6b45242760ffc281cc1398d62a8095fb8baa9ba6a87183"

  url "https://github.com/strands-agents/box/releases/download/v#{version}/box-cli-v#{version}-aarch64-apple-darwin.tar.gz"
  name "Strands Box"
  desc "Run AI coding agents in a sandbox with default-deny policies"
  homepage "https://github.com/strands-agents/box"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "box"
  binary "strands-box-sock-alias"
  binary "strands-box-contain-trampoline"

  zap trash: "~/.strands/box"
end
