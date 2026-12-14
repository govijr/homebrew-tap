class TerminalActivity < Formula
  desc "Chip-inspired macOS terminal activity monitor"
  homepage "https://github.com/govijr/terminal-activity"
  url "https://github.com/govijr/terminal-activity/archive/d312f6691033a92803bbe189e9689f97c7f10203.tar.gz"
  version "0.1.0.20261213"
  sha256 "c9c77d04d4d2eab2fa926b2a00342d72a191fbaaa0e793a799d6f7a775271861"
  license "MIT"

  depends_on "cmake" => :build
  depends_on :macos

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build", "--target", "terminal-activity"
    system "cmake", "--install", "build"
  end

  test do
    assert_match "terminal-activity: watch this Mac", shell_output("#{bin}/terminal-activity --help")
    assert_match "Temp", shell_output("#{bin}/terminal-activity --dump --no-network --interval 0.5")
  end
end
