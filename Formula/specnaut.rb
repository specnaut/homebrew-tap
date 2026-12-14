class Specnaut < Formula
  desc "AI project scaffolding CLI with auto-chained workflow, review, and backlog"
  homepage "https://specnaut.com"
  version "11.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v11.0.0/specnaut-macos-arm64"
      sha256 "c7ba945c39c74d7012a4721d0cb58c0a017a3caf3a46c5e030d12caf9ed9f109"
    end
    on_intel do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v11.0.0/specnaut-macos-x64"
      sha256 "d6f12a1c2aa728cd1bc495f8a07823e3994f85f3e3d5732e1ecb14b92a84ce38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v11.0.0/specnaut-linux-arm64"
      sha256 "786281d247af3cb65ac4d9a8de8fa4aa074e0bcec8898fe387218ac22b46eaae"
    end
    on_intel do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v11.0.0/specnaut-linux-x64"
      sha256 "387f71217ef3a80e473a8947e12c35996c173d79592bf1d5fb9fa666c049d1dd"
    end
  end

  def install
    bin.install Dir["specnaut-*"].first => "specnaut"
  end

  test do
    assert_match(/^specnaut #{version}/, shell_output("#{bin}/specnaut --version"))
  end
end
