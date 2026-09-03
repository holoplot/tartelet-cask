cask "tartelet" do
  version "0.12.0-holoplot.17"
  sha256 "3fe63fbb6ec59b7f467717f99e1d7a8d51162426c65532561f5117f8d2fe0524"

  url "https://github.com/holoplot/tartelet/releases/download/v#{version}/Tartelet.zip"
  name "Tartelet"
  desc "Manage GitHub Actions runners in virtual machines (holoplot fork)"
  homepage "https://github.com/holoplot/tartelet"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Tartelet.app"

  caveats <<~EOS
    Tartelet requires Tart to manage virtual machines:
      brew install cirruslabs/cli/tart
  EOS

  zap trash: "~/Library/Preferences/dk.shape.Tartelet.plist"
end
