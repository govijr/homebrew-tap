class Sysmon < Formula
  desc "Pixel-art Mac system monitor and app benchmarking tool"
  homepage "https://github.com/govijr/TUITron/tree/main/examples/sysmon"
  url "https://github.com/govijr/TUITron/archive/9d0194e4844ed38f9fcaeb8701905ad50eda72a9.tar.gz"
  version "0.1.0.20261212"
  sha256 "0ba2e8cfe51abe278893625d9266d4361aa52aac82d2adb32896800d1ed87c61"
  license "MIT"

  depends_on "cmake" => :build
  depends_on :macos

  def install
    system "cmake", "-S", "examples/sysmon", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build", "--target", "sysmon"
    bin.install "build/sysmon"
  end

  test do
    assert_match "sysmon: watch this Mac", shell_output("#{bin}/sysmon --help")
    assert_match "sysmon bench", shell_output("#{bin}/sysmon bench --help")
    assert_match "CPU", shell_output("#{bin}/sysmon --dump --no-network --interval 0.5")
  end
end
