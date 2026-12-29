cask "bitfocus-companion-satelite" do
  arch arm: "arm64", intel: "x64"

  version "3.10.0,840-153e423"
  sha256 arm:   "145d1b051bd7aebddd1595017b3ac0236f72367fd7f1d91395a9e706ef351c0d",
         intel: "92b9685d966c2967c97afc7f642a4458a741bc8fa30124a5bae08a8eaffb196b"

  url "https://cf-pub.bitfocus.io/companion/companion-satellite/companion-satellite-#{arch}-#{version.csv.second}.dmg"
  name "Companion Satellite"
  desc "Satellite surface connector for Bitfocus Companion"
  homepage "https://bitfocus.io/companion"

  livecheck do
    url "https://api.bitfocus.io/v1/product/companion-satellite/packages?limit=30"
    strategy :json do |json|
      json["packages"]&.filter_map do |package|
        next if package["target"] != "mac-arm"

        match = package["uri"]&.match(/companion-satellite-arm64-(\h+-\h+)\.dmg/)
        next if match.blank?

        version = package["version"].delete_prefix("v")
        "#{version},#{match[1]}"
      end
    end
  end

  depends_on macos: :ventura

  app "Companion Satellite.app"
end
