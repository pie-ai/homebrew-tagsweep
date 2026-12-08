# Template rendered by .github/workflows/release.yml and pushed to
# pie-ai/homebrew-tagsweep. Do not edit the copy in the tap by hand.
class Tagsweep < Formula
  desc "Delete old tags from a self-hosted Docker registry"
  homepage "https://github.com/pie-ai/tagsweep"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/pie-ai/tagsweep/releases/download/v#{version}/tagsweep-aarch64-apple-darwin.tar.gz"
      sha256 "a87ad55705726bc1068b594199b839672649ab56831f6f955abcab3bce8d0284"
    end
    on_intel do
      url "https://github.com/pie-ai/tagsweep/releases/download/v#{version}/tagsweep-x86_64-apple-darwin.tar.gz"
      sha256 "8933a127464071b18786f4f7cee96ae2039434c591576321f76f3d9ce1531bd2"
    end
  end

  # Homebrew on Linux: the same statically linked musl binaries the Debian
  # packages carry.
  on_linux do
    on_arm do
      url "https://github.com/pie-ai/tagsweep/releases/download/v#{version}/tagsweep-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6a496ad44df1e5bf0078e2f2b77a1fcb9c07a0e77a50168132a570bca871874e"
    end
    on_intel do
      url "https://github.com/pie-ai/tagsweep/releases/download/v#{version}/tagsweep-x86_64-unknown-linux-musl.tar.gz"
      sha256 "24a8f082e8ab15989ca34c07f51a8da5f1ec280e36b85e7c78b23e0e52d65132"
    end
  end

  def install
    bin.install "tagsweep"
    man1.install "tagsweep.1"
    bash_completion.install "tagsweep.bash" => "tagsweep"
    zsh_completion.install "_tagsweep"
    fish_completion.install "tagsweep.fish"
    doc.install "README.md", "CHANGELOG.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tagsweep --version")
    # Missing rule: a usage error, exit code 2.
    shell_output("#{bin}/tagsweep localhost:5000/app 2>&1", 2)
  end
end
