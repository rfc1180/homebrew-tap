class Certwatch < Formula
  desc "Zero-dependency Go CLI to audit TLS/SSL certificates, chains, and expiry dates in bulk"
  homepage "https://github.com/rfc1180/certwatch"
  url "https://github.com/rfc1180/certwatch/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "be633ed2f4b486d84463768da8db02a349897a8b0aed12f0940dc0e97e69b1ac"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "certwatch", shell_output("#{bin}/certwatch --help 2>&1")
  end
end
