# Template rendered by .github/workflows/release.yml and pushed to
# pie-ai/homebrew-tagsweep. Do not edit the copy in the tap by hand.
class Tagsweep < Formula
  desc "Delete old tags from a self-hosted Docker registry"
  homepage "https://github.com/pie-ai/tagsweep"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/pie-ai/tagsweep/releases/download/v#{version}/tagsweep-aarch64-apple-darwin.tar.gz"
      sha256 "5da44ce2f3d1a6ac8272290b8877aaac35922a58545a7d7ac98de3b5bf5e92b3"
    end
    on_intel do
      url "https://github.com/pie-ai/tagsweep/releases/download/v#{version}/tagsweep-x86_64-apple-darwin.tar.gz"
      sha256 "5a59cc64d97f586dd39763692a30639ba1d429f183441af28e82048702b20c0a"
    end
  end

  # Homebrew on Linux: the same statically linked musl binaries the Debian
  # packages carry.
  on_linux do
    on_arm do
      url "https://github.com/pie-ai/tagsweep/releases/download/v#{version}/tagsweep-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4df1a0c9c878c99ea768e2bd630c66e64e4f189ff7b77dea3de6f5b85b51ae87"
    end
    on_intel do
      url "https://github.com/pie-ai/tagsweep/releases/download/v#{version}/tagsweep-x86_64-unknown-linux-musl.tar.gz"
      sha256 "417384011643ea835a19162a72dd72f5893459611f7a00e9df95639875f90395"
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
