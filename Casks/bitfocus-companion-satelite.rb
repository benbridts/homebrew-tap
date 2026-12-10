cask "bitfocus-companion-satelite" do
  arch arm: "arm64", intel: "x64"

  version "3.9.0,817-a055972"
  sha256 arm:   "8a8fab295ea14491ca09921741f579e798b59b2db86f3d36515bfec0846fc032",
         intel: "dc266abbaf39069e799a69e1fe89703d9e8aae997ceb0b766ee885f7b937bec2"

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
