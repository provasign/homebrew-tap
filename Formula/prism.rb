# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.1.0/prism-v2.1.0-darwin-amd64"
      sha256 "56cb539145e0428c46ba2d3fbe55717459490a6dfba7d06973427a5c39949dda"

      define_method(:install) do
        bin.install "prism-v2.1.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.1.0/prism-v2.1.0-darwin-arm64"
      sha256 "bc26fad2972a1d0ad4d1f7856257070fc7eefa30c6c791745d5a9e99eb46ec41"

      define_method(:install) do
        bin.install "prism-v2.1.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.1.0/prism-v2.1.0-linux-amd64"
      sha256 "bfe338150da8a22d7cdef7547f4ee3059d6c2317d38104eeaaa0788d079bd3ea"

      define_method(:install) do
        bin.install "prism-v2.1.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.1.0/prism-v2.1.0-linux-arm64"
      sha256 "6b836b402a55ee5699f1d7473e0b28cd2ad0c6b8a5d24ae123db2a4d2faa4718"

      define_method(:install) do
        bin.install "prism-v2.1.0-linux-arm64" => "prism"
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
