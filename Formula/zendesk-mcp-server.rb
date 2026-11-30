class ZendeskMcpServer < Formula
  desc "Unofficial Model Context Protocol server for the Zendesk API"
  homepage "https://github.com/balcsida/zendesk-rs"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/balcsida/zendesk-rs/releases/download/v0.7.1/zendesk-mcp-server-aarch64-apple-darwin.tar.gz"
      sha256 "6d61006f20d840bcd9d5fbf08880eba87ba7114f31652a98e50e088a72122cb4"
    end

    on_intel do
      url "https://github.com/balcsida/zendesk-rs/releases/download/v0.7.1/zendesk-mcp-server-x86_64-apple-darwin.tar.gz"
      sha256 "eadbb095451ba6c9228edc13b2cec6fbbc78c85766811b8eae48ebabf8a760f1"
    end
  end

  def install
    bin.install "zendesk-mcp-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zendesk-mcp-server --version")
  end
end
