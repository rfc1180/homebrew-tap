class Certwatch < Formula
  desc "Zero-dependency Go CLI to audit TLS/SSL certificates, chains, and expiry dates in bulk"
  homepage "https://github.com/rfc1180/certwatch"
  url "https://github.com/rfc1180/certwatch/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "7e0245cc3562edefc6d2240117ea9f93c995e9b7aebbea2d8e5d901e830aed44"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "certwatch", shell_output("#{bin}/certwatch --help 2>&1")
  end
end
