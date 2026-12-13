class TerminalActivity < Formula
  desc "Chip-inspired macOS terminal activity monitor"
  homepage "https://github.com/govijr/terminal-activity"
  url "https://github.com/govijr/terminal-activity/archive/392efe71fd7a6117c98352578aba8a9e1363d2be.tar.gz"
  version "0.1.0.20261211"
  sha256 "fcbfbb0bbd2a03aef85a8549db8519046bd429f8ce73471b2beac1c5f74ff8f3"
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
    assert_match "CPU", shell_output("#{bin}/terminal-activity --dump --no-network --interval 0.5")
  end
end
