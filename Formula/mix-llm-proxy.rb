class MixLlmProxy < Formula
  desc "Unified local LLM gateway with failover and terminal UI"
  homepage "https://github.com/jsenjobs/mix_llm_proxy"
  version "0.1.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jsenjobs/mix_llm_proxy/releases/download/v0.1.14/mix-llm-proxy-aarch64-apple-darwin.tar.gz"
      sha256 "2789c6c3db7c9c00b1ac41ce4f02b5fe0683a0f5ef0ab3ae24ec4c8b1ca9d48a"
    else
      url "https://github.com/jsenjobs/mix_llm_proxy/releases/download/v0.1.14/mix-llm-proxy-x86_64-apple-darwin.tar.gz"
      sha256 "f90d88b0be12ad653578c70d56fe860327141173145f1bdbefa3b9bdc704b70b"
    end
  end

  depends_on :macos

  def install
    bin.install "mix-llm-proxy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mix-llm-proxy --version")
  end
end
