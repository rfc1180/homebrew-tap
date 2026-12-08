class Headerscan < Formula
  desc "Zero-dependency Go CLI to audit HTTP security headers, cookies, and redirect chains"
  homepage "https://github.com/rfc1180/headerscan"
  url "https://github.com/rfc1180/headerscan/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "383056111ecc08eb0230ea2904f9b72f7e7af3ad00324c00f19f7bf68bdeb278"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "headerscan", shell_output("#{bin}/headerscan --help 2>&1")
  end
end
