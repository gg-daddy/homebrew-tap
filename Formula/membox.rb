class Membox < Formula
  desc "Local shared memory CLI and stdio MCP server for coding agents"
  homepage "https://github.com/gg-daddy/membox"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gg-daddy/membox/releases/download/v0.1.0/membox-0.1.0-macos-arm64.tar.gz"
      sha256 "cc84f6d9995de933a68e93e99ff0e80e97f7cca6f8b1459b29a7f07fda8ff7ab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gg-daddy/membox/releases/download/v0.1.0/membox-0.1.0-linux-x86_64.tar.gz"
      sha256 "ce6b54545b5bf1921421fb9335cc211107f0c451c5d518c5ebe5a12f0b80b0df"
    end

    on_arm do
      url "https://github.com/gg-daddy/membox/releases/download/v0.1.0/membox-0.1.0-linux-arm64.tar.gz"
      sha256 "7ba9aeea63f97111874e4e457a3768561f63f13d371dcada86323f6813ef20a4"
    end
  end

  def install
    bin.install "membox"
  end

  test do
    assert_equal "membox #{version}", shell_output("#{bin}/membox --version").strip
    ENV["MEMBOX_DB"] = "#{testpath}/membox.db"
    system bin/"membox", "remember", "homebrew smoke test", "--topic", "smoke"
    assert_match "homebrew smoke test", shell_output("#{bin}/membox")
  end
end
