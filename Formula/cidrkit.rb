class Cidrkit < Formula
  desc "Zero-dependency Go CLI for IPv4/IPv6 CIDR subnet math, splitting, merging, and overlap checks"
  homepage "https://github.com/rfc1180/cidrkit"
  url "https://github.com/rfc1180/cidrkit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f15db2532b5ce579928192362a543318ad269aad5d69b173912db7fc93cee574"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "cidrkit", shell_output("#{bin}/cidrkit --help 2>&1")
  end
end
