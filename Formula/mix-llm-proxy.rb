class MixLlmProxy < Formula
  desc "Unified local LLM gateway with failover and terminal UI"
  homepage "https://github.com/jsenjobs/mix_llm_proxy"
  url "https://github.com/jsenjobs/mix_llm_proxy/releases/download/v0.1.6/mix-llm-proxy-aarch64-apple-darwin.tar.gz"
  sha256 "402fd219ee115fcf8b15a93ae52840d9bb3cce3c3f11c84d333e5b62eae27b84"
  version "0.1.6"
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
