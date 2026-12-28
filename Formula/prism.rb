# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.25.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.25.1/prism-v2.25.1-darwin-amd64"
      sha256 "c0ae7b15f926431967ddd82050982ee211aa2e5a84f79006eb0cb8fab6d10cb0"

      define_method(:install) do
        bin.install "prism-v2.25.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.25.1/prism-v2.25.1-darwin-arm64"
      sha256 "548f12a221f9ca542eea2f6318b39d994ece60149bf818623a39bd225d65fcd5"

      define_method(:install) do
        bin.install "prism-v2.25.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.25.1/prism-v2.25.1-linux-amd64"
      sha256 "0af6d3e55787c5cee3f39aa0238badb05ec0619b3d09e9ecad64f9cddaf579cb"

      define_method(:install) do
        bin.install "prism-v2.25.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.25.1/prism-v2.25.1-linux-arm64"
      sha256 "d8887041d6fa19c78f382020e617ecea84a73a966cec01635b71a49a530cb846"

      define_method(:install) do
        bin.install "prism-v2.25.1-linux-arm64" => "prism"
      end
    end
  end

  def caveats
    <<~EOS
      Prism: context before the edit. It gives your coding agent every caller,
      implementation and test a change affects, resolved by the compiler, not grep.

      Next steps:
        1. cd your-repo
        2. prism init       choose your coding agents and how they reach Prism (MCP or CLI)
        3. prism index      build the code graph
        4. Restart or reload your coding agent; in Claude Code, approve the
           .mcp.json servers if asked, then check: claude mcp list
        5. Commit what init writes

      Run `prism init` again in each project after upgrading.
    EOS
  end

  test do
    assert_match "prism", shell_output("#{bin}/prism version")
  end
end
