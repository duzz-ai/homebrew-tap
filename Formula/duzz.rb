# duzz: your devices as recorded sessions, from a terminal or your coding agent.
# Rendered by services/edge-host/scripts/mesh_formula.sh for scripts/duzz_bundle.sh's
# bundle (its URL, checksum and version) and its bottle (root, tag, checksum).
#
# A formula POURED FROM A BOTTLE (scripts/mesh_bottle.sh), with its own CPython: the user
# needs no Python, and no Command Line Tools as a formula built from source would. Only the
# `duzz` command (a Duzz host's agent comes from Settings → Hosts → Add host).
class Duzz < Formula
  desc "Your devices as recorded sessions your coding agent can drive"
  homepage "https://duzz.ai"
  url "https://github.com/duzz-ai/homebrew-tap/releases/download/duzz-v2026.12.07.26/duzz-2026.12.07.26-arm64.tar.gz"
  version "2026.12.07.26"
  sha256 "cfddedb235ff4c691e9df6b2bfaf37e94b8a09df3e2ffe9b5af1b3b455a3b663"

  bottle do
    root_url "https://github.com/duzz-ai/homebrew-tap/releases/download/duzz-v2026.12.07.26"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "f7134a5f84ca04f0ba8ceec43abb61c717120c5d21b4f53a4401e02becb330f8"
  end

  depends_on arch: :arm64
  depends_on :macos

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"duzz"
  end

  def caveats
    <<~EOS
      Sign in with an API key (Duzz → Settings → API keys), then list your devices:

        duzz login
        duzz devices

      Give your coding agent the same devices:

        claude mcp add duzz -- duzz mcp
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/duzz version").strip
  end
end
