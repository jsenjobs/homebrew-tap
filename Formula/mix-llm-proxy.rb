class MixLlmProxy < Formula
  desc "Unified local LLM gateway with failover and terminal UI"
  homepage "https://github.com/jsenjobs/mix_llm_proxy"
  url "https://github.com/jsenjobs/mix_llm_proxy/releases/download/v0.1.8/mix-llm-proxy-aarch64-apple-darwin.tar.gz"
  sha256 "d1db8cc13ff1c99fa3917d9a2f202303888edaf3c5e5bfa6ed61021146706729"
  version "0.1.8"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "mix-llm-proxy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mix-llm-proxy --version")
  end
end
