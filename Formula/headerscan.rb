class Headerscan < Formula
  desc "Zero-dependency Go CLI to audit HTTP security headers, cookies, and redirect chains"
  homepage "https://github.com/rfc1180/headerscan"
  url "https://github.com/rfc1180/headerscan/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "7c34d59e2e1d08bc7a38f2a7e7e54e4fcb81cd489eb4c4c229fd6731e6524d28"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "headerscan", shell_output("#{bin}/headerscan --help 2>&1")
  end
end
