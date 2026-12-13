class MacCli < Formula
  desc "Control your Mac from a terminal"
  homepage "https://github.com/govijr/mac-cli"
  url "https://github.com/govijr/mac-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "6626ea58051dbc5c67aa9f5f8f63f730600dfc1ddbca366da4ef7d73525b76ac"
  license "MIT"

  depends_on macos: :sonoma

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/mac"
  end

  test do
    assert_match "mac - control your Mac from a terminal", shell_output("#{bin}/mac --help")
  end
end
