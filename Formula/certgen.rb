class Certgen < Formula
  desc "Zero-dependency Go CLI to generate local dev TLS certificates and private CAs with SANs"
  homepage "https://github.com/rfc1180/certgen"
  url "https://github.com/rfc1180/certgen/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "1f1fd848a454938fc3f8a2371e0e73ed8f2f4c9c8c2f09ed91223e23419ab9bb"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "certgen", shell_output("#{bin}/certgen --help 2>&1")
  end
end
