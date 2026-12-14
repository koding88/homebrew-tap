class Macopt < Formula
  desc "Terminal UI to check, tune and clean up a Mac"
  homepage "https://github.com/koding88/MacBook-Optimization-Script"
  url "https://github.com/koding88/MacBook-Optimization-Script/releases/download/v2.1.0/macopt.tar.gz"
  sha256 "e73714f1ed75cc4d91fd867c65e427ca750303acbf8945143f1e9aa1480b0d67"
  version "2.1.0"
  license "MIT"

  depends_on :macos

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/macopt"
  end

  test do
    assert_match "macopt #{version}", shell_output("#{bin}/macopt --version")
  end
end
