class Specnaut < Formula
  desc "AI project scaffolding CLI with auto-chained workflow, review, and backlog"
  homepage "https://specnaut.com"
  version "10.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.1.0/specnaut-macos-arm64"
      sha256 "800350338ae4121baf96b41089d83c0d99af992b0ed214f5a5b89df8cee4d949"
    end
    on_intel do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.1.0/specnaut-macos-x64"
      sha256 "ad5494fc4362fb3946adc37cb9722e35d20ca479a7eba93c8d3908d3c6e4f0f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.1.0/specnaut-linux-arm64"
      sha256 "1c826385e0028d925a2730090c15b5c3876db2377cdcbbd5cc1e6f8689180b88"
    end
    on_intel do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.1.0/specnaut-linux-x64"
      sha256 "148611665abd57639f866ca2c125ffafdb8b81630e7d1245855967b9dd3aaa00"
    end
  end

  def install
    bin.install Dir["specnaut-*"].first => "specnaut"
  end

  test do
    assert_match(/^specnaut #{version}/, shell_output("#{bin}/specnaut --version"))
  end
end
