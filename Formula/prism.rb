# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.29.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.29.2/prism-v2.29.2-darwin-amd64"
      sha256 "67f2eda91f4a166b1a202dd412c6d7039cbb86e70c5b9be4c138ce2e10b568c1"

      define_method(:install) do
        bin.install "prism-v2.29.2-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.29.2/prism-v2.29.2-darwin-arm64"
      sha256 "7198abfb44b608ae66b1385f19cd5045284bda111de6a0bcf20571a7aa74570d"

      define_method(:install) do
        bin.install "prism-v2.29.2-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.29.2/prism-v2.29.2-linux-amd64"
      sha256 "387289d00e57b016f4e0383526ae77bdfc16ad613fafb4d8700c6e4249fa41bc"

      define_method(:install) do
        bin.install "prism-v2.29.2-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.29.2/prism-v2.29.2-linux-arm64"
      sha256 "43cfee5043bb4f16699d8e48852c06636b8a8683e73fb04108259c085c2802ae"

      define_method(:install) do
        bin.install "prism-v2.29.2-linux-arm64" => "prism"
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
