class AnthillTasks < Formula
  desc "A task runner that only runs what changed"
  homepage "https://anthill-tasks.nafru.com/en/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/anthill-tasks/releases/download/v0.2.0/anthill-tasks-0.2.0-universal-apple-darwin.zip"
    sha256 "a76dd744c93e33d99cd8fa41f3615c85308430a5825ecc654ff02eca75ce89f1"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/anthill-tasks/releases/download/v0.2.0/anthill-tasks-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4b8587e005090b2b1d0e1d7fee2a1b1673390bd0f68957bb1cf8f648ceb1e055"
  end

  def install
    bin.install "anthill-tasks"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/anthill-tasks --version")
  end
end
