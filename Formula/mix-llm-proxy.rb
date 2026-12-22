class MixLlmProxy < Formula
  desc "Unified local LLM gateway with failover and terminal UI"
  homepage "https://github.com/jsenjobs/mix_llm_proxy"
  url "https://github.com/jsenjobs/mix_llm_proxy/releases/download/v0.1.12/mix-llm-proxy-aarch64-apple-darwin.tar.gz"
  sha256 "ef985dc12f1c8307fd663b2e846bcbcafb37aa89cc46f6502cd2fc75d501f530"
  version "0.1.12"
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
