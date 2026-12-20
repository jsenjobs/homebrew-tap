class MixLlmProxy < Formula
  desc "Unified local LLM gateway with failover and terminal UI"
  homepage "https://github.com/jsenjobs/mix_llm_proxy"
  url "https://github.com/jsenjobs/mix_llm_proxy/releases/download/v0.1.7/mix-llm-proxy-aarch64-apple-darwin.tar.gz"
  sha256 "07391c538f273a2762e03114c92a163c63650918382effc06f2950f4838ccd36"
  version "0.1.7"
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
