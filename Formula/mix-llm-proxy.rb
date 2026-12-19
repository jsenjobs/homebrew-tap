class MixLlmProxy < Formula
  desc "Unified local LLM gateway with failover and terminal UI"
  homepage "https://github.com/jsenjobs/mix_llm_proxy"
  url "https://github.com/jsenjobs/mix_llm_proxy/releases/download/v0.1.4/mix-llm-proxy-aarch64-apple-darwin.tar.gz"
  sha256 "b3ce38bef303c54eac19109d4629766abace8b2675e9d7a6703da316770fca0f"
  version "0.1.4"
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
