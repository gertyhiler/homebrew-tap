cask "link-router" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.2"
  sha256 arm:   "774e912297bcbdc57773e2a9f4d3bc36fd90d6085d8b073449ab172c48f9a2fd",
         intel: "948ff6989b8ecf70f3897f41d938ded7027258d57d4280fd399d1b1f77855c6a"

  url "https://github.com/gertyhiler/link-router/releases/download/v#{version}/Link-Router-macos-#{arch}.zip"
  name "Link Router"
  desc "Route links to Chrome profiles using TOML rules"
  homepage "https://github.com/gertyhiler/link-router"

  app "Link Router.app"
end
