cask "tartelet" do
  version "0.12.0-holoplot.19"
  sha256 "a7b4a92eb71eeb8829ed451445c8d6f9b2d7aefdc0fea8a32a7e794b290d0a49"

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
