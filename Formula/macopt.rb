class Macopt < Formula
  desc "Terminal UI to check, tune and clean up a Mac"
  homepage "https://github.com/koding88/MacBook-Optimization-Script"
  url "https://github.com/koding88/MacBook-Optimization-Script/releases/download/v2.1.1/macopt.tar.gz"
  sha256 "20b2bb52404e0ddbaf4c1d6d6a769e7d43acee7f621c88451ecbab5161779bed"
  version "2.1.1"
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
