class Ccswitch < Formula
  desc "Multi-account switcher and usage monitor for Claude Code"
  homepage "https://github.com/zach-source/ccswitch"
  url "https://github.com/zach-source/ccswitch/archive/v1.0.0.tar.gz"
  sha256 "64c337526546aaf337b3812598745b6fe23c1338e996f8e9204b3ba552b9e43d"
  license "MIT"
  version "1.0.0"

  depends_on "bash"
  depends_on "curl"
  depends_on "jq"
  depends_on "python@3"

  def install
    bin.install "ccswitch.sh" => "ccswitch"
  end

  test do
    assert_match "Multi-Account Switcher", shell_output("#{bin}/ccswitch --help")
  end
end
