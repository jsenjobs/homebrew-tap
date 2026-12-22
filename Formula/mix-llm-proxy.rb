class MixLlmProxy < Formula
  desc "Unified local LLM gateway with failover and terminal UI"
  homepage "https://github.com/jsenjobs/mix_llm_proxy"
  version "0.1.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jsenjobs/mix_llm_proxy/releases/download/v0.1.14/mix-llm-proxy-aarch64-apple-darwin.tar.gz"
      sha256 "6c8f7063ede474fbb0f090a6a5fe7fd4ca51466603448487ff876ef24521ace7"
    else
      url "https://github.com/jsenjobs/mix_llm_proxy/releases/download/v0.1.14/mix-llm-proxy-x86_64-apple-darwin.tar.gz"
      sha256 "0d7fae28d45f4655145aa2ece89da2c338b3002720db2cac1dcc87c6a35d54bd"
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
