class Recherche < Formula
  desc "Search your past Claude Code and Codex sessions"
  homepage "https://github.com/manojkarthick/recherche"
  version "0.6.1"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/manojkarthick/recherche/releases/download/v0.6.1/recherche-0.6.1-aarch64-unknown-linux-gnu.zip"
    sha256 "844030674086cda55e49860a83b7c732f5d6bea95da1788e81ff768d90a7e680"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/manojkarthick/recherche/releases/download/v0.6.1/recherche-0.6.1-x86_64-unknown-linux-gnu.zip"
    sha256 "6b24341ff1d86188c2ca1fabcde5546f3b0b7c8b440e2b353a56dab4cd0bc6bd"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/manojkarthick/recherche/releases/download/v0.6.1/recherche-0.6.1-aarch64-apple-darwin.zip"
    sha256 "1c1f3f52af84bd5ea5277d1032273cff3c1d63326968a34ab0b1daa984fcab83"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/recherche" => "recherche"
  end

  service do
    run [opt_bin/"recherche", "serve"]
    keep_alive true
    process_type :background
    log_path var/"log/recherche.log"
    error_log_path var/"log/recherche.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/recherche --version")
  end
end
