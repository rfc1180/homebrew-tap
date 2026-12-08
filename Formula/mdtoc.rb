class Mdtoc < Formula
  desc "Zero-dependency Go CLI to generate and CI-check GitHub-compatible Markdown tables of contents"
  homepage "https://github.com/rfc1180/mdtoc"
  url "https://github.com/rfc1180/mdtoc/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f1be113f8c54d313495409d2b5787e5d370593aaf4bb13380fd70118f62926f1"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "mdtoc", shell_output("#{bin}/mdtoc --help 2>&1")
  end
end
