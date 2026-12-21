class MixLlmProxy < Formula
  desc "Unified local LLM gateway with failover and terminal UI"
  homepage "https://github.com/jsenjobs/mix_llm_proxy"
  url "https://github.com/jsenjobs/mix_llm_proxy/releases/download/v0.1.8/mix-llm-proxy-aarch64-apple-darwin.tar.gz"
  sha256 "4f5cb28038d3996a8b3411b78c393a81ab7a3a5ce5c97a8741bb2562db2f1ef7"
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
