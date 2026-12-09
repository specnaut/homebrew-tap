class Specnaut < Formula
  desc "AI project scaffolding CLI with auto-chained workflow, review, and backlog"
  homepage "https://specnaut.com"
  version "10.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.3.0/specnaut-macos-arm64"
      sha256 "b68b57153e3b5d24ae3e0bc7e99ec24dc14e866f89cd9f88d0b1edb5a76c2270"
    end
    on_intel do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.3.0/specnaut-macos-x64"
      sha256 "5ce84b364d969a1671d6864e734e73643d80dc921055e1650e1173fc994974ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.3.0/specnaut-linux-arm64"
      sha256 "b894a9c03f48d17196af691649934a837ada769c06f86f5621c7f1ca0b85fcd0"
    end
    on_intel do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.3.0/specnaut-linux-x64"
      sha256 "660c572cbf22d214ad1c0ab3deae938bdf60f305aceebae95ad517e19d8a6447"
    end
  end

  def install
    bin.install Dir["specnaut-*"].first => "specnaut"
  end

  test do
    assert_match(/^specnaut #{version}/, shell_output("#{bin}/specnaut --version"))
  end
end
