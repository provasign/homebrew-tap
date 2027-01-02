# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.30.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.30.5/prism-v2.30.5-darwin-amd64"
      sha256 "09f2810cf762349ca85ad26fb96b2000124763a6291ee42fdc972dd540ad80fe"

      define_method(:install) do
        bin.install "prism-v2.30.5-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.30.5/prism-v2.30.5-darwin-arm64"
      sha256 "7772b3f4f5fa467571f64111b7c3212e83a35b57d96d9860422616b3175df094"

      define_method(:install) do
        bin.install "prism-v2.30.5-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.30.5/prism-v2.30.5-linux-amd64"
      sha256 "e544e15dfc14f3b8e313af697609b093e31522e11b812b04651b1b107082151b"

      define_method(:install) do
        bin.install "prism-v2.30.5-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.30.5/prism-v2.30.5-linux-arm64"
      sha256 "ed48059a1285f0e180d7d61ccb28b97f2897b6215dec3862f9df6aa82b24d066"

      define_method(:install) do
        bin.install "prism-v2.30.5-linux-arm64" => "prism"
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
