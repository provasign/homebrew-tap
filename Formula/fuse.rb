# typed: false
# frozen_string_literal: true

class Fuse < Formula
  desc "Semantic git merge driver — symbol-aware auto-resolution with AI handoff"
  homepage "https://github.com/provasign/fuse"
  version "0.13.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/fuse/releases/download/v0.13.4/fuse-v0.13.4-darwin-amd64"
      sha256 "a283f4e3908035b62c97eed90dcae1e0a5cfc21f505726777081c07cb83cf6a2"

      define_method(:install) do
        bin.install "fuse-v0.13.4-darwin-amd64" => "fuse"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/fuse/releases/download/v0.13.4/fuse-v0.13.4-darwin-arm64"
      sha256 "21eb8ce25f3ca9cd41789b7ac6ddcce10a85dc922c646650faf5c00d71250d18"

      define_method(:install) do
        bin.install "fuse-v0.13.4-darwin-arm64" => "fuse"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/fuse/releases/download/v0.13.4/fuse-v0.13.4-linux-amd64"
      sha256 "e169e5571aad6eacd59201cb835894445c03ea65ed5304a248cfbf0d1deabebc"

      define_method(:install) do
        bin.install "fuse-v0.13.4-linux-amd64" => "fuse"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/fuse/releases/download/v0.13.4/fuse-v0.13.4-linux-arm64"
      sha256 "50cc4ea981e885f6b33836418492eeab8e459d369d54fe50f3bcab2da92b106f"

      define_method(:install) do
        bin.install "fuse-v0.13.4-linux-arm64" => "fuse"
      end
    end
  end


  test do
    assert_match "fuse", shell_output("#{bin}/fuse version")
  end
end
