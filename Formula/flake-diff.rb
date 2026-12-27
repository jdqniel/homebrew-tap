class FlakeDiff < Formula
  desc "Turn flake.lock diffs into readable changelogs"
  homepage "https://github.com/jdqniel/flake-diff"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jdqniel/flake-diff/releases/download/v0.1.0/flake-diff-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "85f497c21a2093779deaec81fa60be2822ddd2595f00a9a6439c8da4893d9d1e"
    end
    on_intel do
      url "https://github.com/jdqniel/flake-diff/releases/download/v0.1.0/flake-diff-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "afc8991584841735a72e676265d5d6ac1fc2e943ead756cb49dcdb92716b8138"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdqniel/flake-diff/releases/download/v0.1.0/flake-diff-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "994eae6e2f2ddf4aaba59a206751e7fdbd7619801524a8286abbc1c543ebfeec"
    end
    on_intel do
      url "https://github.com/jdqniel/flake-diff/releases/download/v0.1.0/flake-diff-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0ac845327c27064d2c1aba0437f9013367a0b8e49810e57b3e6e1c01e0bd9a9f"
    end
  end

  def install
    bin.install "flake-diff"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flake-diff --version")
    (testpath/"flake.lock").write '{"nodes": {"root": {}}, "root": "root", "version": 7}'
    system bin/"flake-diff", "--exit-code", "flake.lock", "flake.lock"
  end
end
