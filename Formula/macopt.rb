class Macopt < Formula
  desc "Terminal UI to check, tune and clean up a Mac"
  homepage "https://github.com/koding88/MacBook-Optimization-Script"
  url "https://github.com/koding88/MacBook-Optimization-Script/releases/download/v2.0.0/macopt.tar.gz"
  sha256 "e8e62d09a65c410f49690dae7dfc5d1b04290b6a8ae4b97ba995afde50bd7c76"
  version "2.0.0"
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
