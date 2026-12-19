class MixLlmProxy < Formula
  desc "Unified local LLM gateway with failover and terminal UI"
  homepage "https://github.com/jsenjobs/mix_llm_proxy"
  url "https://github.com/jsenjobs/mix_llm_proxy/releases/download/v0.1.0/mix-llm-proxy-aarch64-apple-darwin.tar.gz"
  sha256 "dd763fb82ef63dff15253efc036b4d06d61dbc31edaaee981d6895262110cffa"
  version "0.1.0"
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
