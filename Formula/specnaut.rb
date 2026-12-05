class Specnaut < Formula
  desc "AI project scaffolding CLI with auto-chained workflow, review, and backlog"
  homepage "https://specnaut.com"
  version "9.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v9.5.1/specnaut-macos-arm64"
      sha256 "19b3f1f76998fa8e8a1e400076ffff5ea68a289a6a43e616034e6a902c028ec2"
    end
    on_intel do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v9.5.1/specnaut-macos-x64"
      sha256 "d1ed9a1f290bf2fc1ec49a55f2ee29c14439e784fcaf2ff0bd323113c1db1448"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v9.5.1/specnaut-linux-arm64"
      sha256 "f27b0d4cd15c763ac84ad686b121df41dadc7193e427a2cfc895cefeeb64895e"
    end
    on_intel do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v9.5.1/specnaut-linux-x64"
      sha256 "7e168948a549980e1da4f47044761f83dcb3b85cd4549abb1eab282a45bfc15a"
    end
  end

  def install
    bin.install Dir["specnaut-*"].first => "specnaut"
  end

  test do
    assert_match(/^specnaut #{version}/, shell_output("#{bin}/specnaut --version"))
  end
end
