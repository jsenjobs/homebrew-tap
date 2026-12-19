class MixLlmProxy < Formula
  desc "Unified local LLM gateway with failover and terminal UI"
  homepage "https://github.com/jsenjobs/mix_llm_proxy"
  url "https://github.com/jsenjobs/mix_llm_proxy/releases/download/v0.1.5/mix-llm-proxy-aarch64-apple-darwin.tar.gz"
  sha256 "09ed7ac0e9fffebe1db873711ea3e4a76f447498a6d58db7628f2f55cfedfa49"
  version "0.1.5"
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
