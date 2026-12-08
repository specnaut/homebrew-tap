class Specnaut < Formula
  desc "AI project scaffolding CLI with auto-chained workflow, review, and backlog"
  homepage "https://specnaut.com"
  version "10.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.2.0/specnaut-macos-arm64"
      sha256 "613750f204ccb4d3360efcbec95d7f76798df7515e9fc4f1ffb3f2724f819c6e"
    end
    on_intel do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.2.0/specnaut-macos-x64"
      sha256 "dbe433efc0367375f579cbafc4021e38d664bc989d7970134fc9bba5522a6224"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.2.0/specnaut-linux-arm64"
      sha256 "1e76715b8fb3432a0e2810cde9176c7bcb3f79430e2ada6cc0ca339a12e8d33b"
    end
    on_intel do
      url "https://github.com/specnaut/specnaut-cli/releases/download/v10.2.0/specnaut-linux-x64"
      sha256 "7791f23c86f7e625ed04dcc0f25b684e45ba33ce12ade0cf58d64cf2bcfcf264"
    end
  end

  def install
    bin.install Dir["specnaut-*"].first => "specnaut"
  end

  test do
    assert_match(/^specnaut #{version}/, shell_output("#{bin}/specnaut --version"))
  end
end
