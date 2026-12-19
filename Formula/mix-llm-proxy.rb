class MixLlmProxy < Formula
  desc "Unified local LLM gateway with failover and terminal UI"
  homepage "https://github.com/jsenjobs/mix_llm_proxy"
  url "https://github.com/jsenjobs/mix_llm_proxy/releases/download/v0.1.3/mix-llm-proxy-aarch64-apple-darwin.tar.gz"
  sha256 "5ed60bcbaf8ae43ec917ba99f081e8eb3f0efbd8bfd78a436885ec27ef3f71c2"
  version "0.1.3"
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
