cask "tartelet" do
  version "0.12.0-holoplot.18"
  sha256 "fb61f329b70e83125c8aaa49c4fcb4baa5a306114d748495c1e2eb368b46ecf0"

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
