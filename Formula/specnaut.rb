class Specnaut < Formula
  desc "AI project scaffolding CLI with auto-chained workflow, review, and backlog"
  homepage "https://specnaut.com"
  version "9.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v9.5.0/specnaut-macos-arm64"
      sha256 "81c74181c569a0b4053553ecb1bcfdab389d7c1a3614610110273dcc8c07e386"
    end
    on_intel do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v9.5.0/specnaut-macos-x64"
      sha256 "72cf29170e4fd3d615ebf12e7ed309d10d99cf11813ef5daa6a6ea6f73848ed8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v9.5.0/specnaut-linux-arm64"
      sha256 "21d1547d19de071467773e2f56f389403066744233ca09ac9c200d683547f6b4"
    end
    on_intel do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v9.5.0/specnaut-linux-x64"
      sha256 "0e2f9a6da6afcc11123de5155455db254477f18f44df1c47eb1e4b728170f50e"
    end
  end

  def install
    bin.install Dir["specnaut-*"].first => "specnaut"
  end

  test do
    assert_match(/^specnaut #{version}/, shell_output("#{bin}/specnaut --version"))
  end
end
