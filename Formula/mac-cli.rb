class MacCli < Formula
  desc "Control your Mac from a terminal"
  homepage "https://github.com/govijr/mac-cli"
  url "https://github.com/govijr/mac-cli/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "9a090520b207107ab73cb0a59bfe194acd7aa68d8f0dd7c3ec5ab122af3f26b9"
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
