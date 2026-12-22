class Nixfleet < Formula
  desc "Fleet management CLI for deploying Nix configurations to non-NixOS hosts"
  homepage "https://github.com/zach-source/nix-fleet"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zach-source/nix-fleet/releases/download/v0.2.0/nixfleet-darwin-arm64.tar.gz"
      sha256 "f3ef0def5a3388f53429c2dad93b5545c13f1285639abf6c8b54e20474a8115d"
    end

    on_intel do
      url "https://github.com/zach-source/nix-fleet/releases/download/v0.2.0/nixfleet-darwin-amd64.tar.gz"
      sha256 "53501032937fba58e9f44d8349ec66e8a0eb04b04c62cb481ed1d2ce61db4eb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zach-source/nix-fleet/releases/download/v0.2.0/nixfleet-linux-arm64.tar.gz"
      sha256 "6c239740dd0102b3154a51453a5c5d8123b529dec414f057fa258f6012d9b08b"
    end

    on_intel do
      url "https://github.com/zach-source/nix-fleet/releases/download/v0.2.0/nixfleet-linux-amd64.tar.gz"
      sha256 "59514b89c581feece1b12d73af24234207973628a32e06548050d000f26509a2"
    end
  end

  def install
    bin.install "nixfleet-darwin-arm64" => "nixfleet" if Hardware::CPU.arm? && OS.mac?
    bin.install "nixfleet-darwin-amd64" => "nixfleet" if Hardware::CPU.intel? && OS.mac?
    bin.install "nixfleet-linux-arm64" => "nixfleet" if Hardware::CPU.arm? && OS.linux?
    bin.install "nixfleet-linux-amd64" => "nixfleet" if Hardware::CPU.intel? && OS.linux?
  end

  test do
    assert_match "nixfleet", shell_output("#{bin}/nixfleet --help")
    assert_match version.to_s, shell_output("#{bin}/nixfleet --version")
  end
end
