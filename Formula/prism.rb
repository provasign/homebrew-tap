# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.1.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.1.1/prism-v2.1.1-darwin-amd64"
      sha256 "f649a5e4151e79cb6bd2d146f9f0e02846caa20566025c46f095069ed127f319"

      define_method(:install) do
        bin.install "prism-v2.1.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.1.1/prism-v2.1.1-darwin-arm64"
      sha256 "b0d47682a74b4ad38a252ac220e0cc9f6fc223b15b5e873e42b3bda49e1dbc5c"

      define_method(:install) do
        bin.install "prism-v2.1.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.1.1/prism-v2.1.1-linux-amd64"
      sha256 "8f7592cf2baebc2af3f91e666ba7c6cd6a465490bbabdab9db8bcc73af56f5b1"

      define_method(:install) do
        bin.install "prism-v2.1.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.1.1/prism-v2.1.1-linux-arm64"
      sha256 "dade7f6bdcb65cd636a17ba398b64f9287d954f8a8a73d2e691d8d915ec5bf2c"

      define_method(:install) do
        bin.install "prism-v2.1.1-linux-arm64" => "prism"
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
