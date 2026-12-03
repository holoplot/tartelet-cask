cask "tartelet" do
  version "0.12.0-holoplot.21"
  sha256 "2823d1bea66e11488f805c1a0eed2292c758f9d3bd4d7360880742a5d4eb62fd"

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

  zap trash: "~/Library/Preferences/dk.shape.Tartelet.plist"

  caveats <<~EOS
    Tartelet requires Tart to manage virtual machines:
      brew install cirruslabs/cli/tart
  EOS
end
