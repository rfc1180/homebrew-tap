class Gitpulse < Formula
  desc "Zero-dependency Go CLI for instant local git repository analytics, churn hotspots, and bus factor"
  homepage "https://github.com/rfc1180/gitpulse"
  url "https://github.com/rfc1180/gitpulse/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "46407e54a944b73232623a2074419ff6f0964b63838fcfce98af9ee686ab6a91"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "gitpulse", shell_output("#{bin}/gitpulse --help 2>&1")
  end
end
