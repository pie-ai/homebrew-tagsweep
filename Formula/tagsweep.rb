# Template rendered by .github/workflows/release.yml and pushed to
# pie-ai/homebrew-tagsweep. Do not edit the copy in the tap by hand.
class Tagsweep < Formula
  desc "Delete old tags from a self-hosted Docker registry"
  homepage "https://github.com/pie-ai/tagsweep"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/pie-ai/tagsweep/releases/download/v#{version}/tagsweep-aarch64-apple-darwin.tar.gz"
      sha256 "1d6a255c219d7b4a8b6d04e5db1c5f72fbfe51b34e3555aaa013b7db865a8849"
    end
    on_intel do
      url "https://github.com/pie-ai/tagsweep/releases/download/v#{version}/tagsweep-x86_64-apple-darwin.tar.gz"
      sha256 "9c917e9bfa3d868aa8e6e905a67eb4060bde626ce324fc1081f779e45454bbbc"
    end
  end

  # Homebrew on Linux: the same statically linked musl binaries the Debian
  # packages carry.
  on_linux do
    on_arm do
      url "https://github.com/pie-ai/tagsweep/releases/download/v#{version}/tagsweep-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2563e6659734f70ee7bc82831f012ab2a45726f1642e8f606ddd0daa1015c6f1"
    end
    on_intel do
      url "https://github.com/pie-ai/tagsweep/releases/download/v#{version}/tagsweep-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a3875f0c2ce572181a5dbbab951fab4d9e0eaf580d122c67c239e813261072c"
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
