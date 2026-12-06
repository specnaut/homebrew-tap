class Specnaut < Formula
  desc "AI project scaffolding CLI with auto-chained workflow, review, and backlog"
  homepage "https://specnaut.com"
  version "10.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.0.0/specnaut-macos-arm64"
      sha256 "c691ff7dbc10cbc09709ea246336f6a88113021423b7f2a75c7938fc781f0cf4"
    end
    on_intel do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.0.0/specnaut-macos-x64"
      sha256 "4ca3df101db4da7fa13f0faa9c7d205b2e391cba494df5116b6064e363bbfd73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.0.0/specnaut-linux-arm64"
      sha256 "add0709809e4c0dd2df696335030c7404b9bb1d743911574bf8d523623abb4a3"
    end
    on_intel do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.0.0/specnaut-linux-x64"
      sha256 "9e520c14a4b5c02bfe0917c604059b5016181d66da47421af851b0a27b0ba59a"
    end
  end

  def install
    bin.install Dir["specnaut-*"].first => "specnaut"
  end

  test do
    assert_match(/^specnaut #{version}/, shell_output("#{bin}/specnaut --version"))
  end
end
