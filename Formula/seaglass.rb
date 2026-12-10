class Seaglass < Formula
  desc "Browserless Mermaid-to-SVG and high-DPI PNG CLI powered by Pele and resvg"
  homepage "https://github.com/manojkarthick/seaglass"
  url "https://registry.npmjs.org/@manojkarthick/seaglass/-/seaglass-0.1.0.tgz"
  sha256 "1406ad195134f16a817253f118650691d4ecb090f5b70c2746e45fa1900b522a"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seaglass --version")
  end
end
