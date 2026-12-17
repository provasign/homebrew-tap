# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.12.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.12.0/prism-v2.12.0-darwin-amd64"
      sha256 "4526320f294d1908a0b12213c4e425a514de51676b2261283d6b56a38e36440b"

      define_method(:install) do
        bin.install "prism-v2.12.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.12.0/prism-v2.12.0-darwin-arm64"
      sha256 "fd75f06fb700a363afb0b7db8d8b0d2157fdba5ac9f7e8ea9929d32d661cab41"

      define_method(:install) do
        bin.install "prism-v2.12.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.12.0/prism-v2.12.0-linux-amd64"
      sha256 "568ec250060e402cc2d3f1ae06e44f0211c5665b094b27032ac6f7548e787845"

      define_method(:install) do
        bin.install "prism-v2.12.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.12.0/prism-v2.12.0-linux-arm64"
      sha256 "2cac52235cb23a502c781f0cb38112f10e0c515fec77581623e15e630be458bb"

      define_method(:install) do
        bin.install "prism-v2.12.0-linux-arm64" => "prism"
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
