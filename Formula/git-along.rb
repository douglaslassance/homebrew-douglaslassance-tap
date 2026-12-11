class GitAlong < Formula
  desc "Keep your team in sync on what's being worked on across Git clones"
  homepage "https://github.com/douglaslassance/git-along"
  # Top-level URL is the Apple Silicon binary — the default and the URL
  # brew readall uses on every platform context (satisfying its
  # "formula requires a URL" check). depends_on :macos prevents actual
  # installation on Linux. on_macos > on_intel overrides for Intel macOS.
  url "https://github.com/douglaslassance/git-along/releases/download/1.1.0/git-along-1.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "4aeb78c01192cee115cb39108da682b24eb8a897c30efdb1a091778165caec46"
  license "MIT"
  # Restarted at 1.0.0 when Gitalong became Git Along, so gitalong 1.1.0 still upgrades.
  version_scheme 1

  livecheck do
    url :stable
    strategy :github_latest
  end

  # macOS-only on Homebrew. Linux users install with `cargo install --git`.
  depends_on :macos

  on_macos do
    on_intel do
      url "https://github.com/douglaslassance/git-along/releases/download/1.1.0/git-along-1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "9fb526e35d481b36447935228ed876e069870ca037c07240a1e9789021a855b2"
    end
  end

  def install
    bin.install "git-along"
    man1.install Dir["man/*.1"]
  end

  test do
    assert_match "git-along version", shell_output("#{bin}/git-along version")
    assert_path_exists man1/"git-along.1"
  end
end
