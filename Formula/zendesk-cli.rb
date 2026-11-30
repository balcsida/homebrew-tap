class ZendeskCli < Formula
  desc "Unofficial command-line client for the Zendesk API"
  homepage "https://github.com/balcsida/zendesk-rs"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/balcsida/zendesk-rs/releases/download/v0.7.1/zendesk-aarch64-apple-darwin.tar.gz"
      sha256 "b2fb74d369083f71f3fb19acc476446a6f68e28183635d6090cfa3894c28388c"
    end

    on_intel do
      url "https://github.com/balcsida/zendesk-rs/releases/download/v0.7.1/zendesk-x86_64-apple-darwin.tar.gz"
      sha256 "37e20be12889bcd88baa1bffd1bc61707fbfedb1017cae40ee043a7514517b4c"
    end
  end

  def install
    bin.install "zendesk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zendesk --version")
  end
end
