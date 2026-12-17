class Pushward < Formula
  desc "Command-line client for PushWard notifications, Live Activities and widgets"
  homepage "https://github.com/mac-lucky/pushward-cli"
  url "https://github.com/mac-lucky/pushward-cli/archive/refs/tags/v1.22.1.tar.gz"
  sha256 "f991d666c671094f4b3c87d413ee06a57069e5d8f4a8847e593f8f36f092ba02"
  license "MIT"
  head "https://github.com/mac-lucky/pushward-cli.git", branch: "main"

  bottle do
    root_url "https://github.com/mac-lucky/homebrew-tap/releases/download/pushward-1.22.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "9b8ababeebbaada57dca648c6912dc06d86bc3eb84effa5d0976aac2c5e68b9d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "f040f28d187698ca91af6cc3abd07787d1607cca083b7708657f7533c816a535"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "562a6635c32eb08395d2567313797c5a2ea6f76e6807c6aae679f1e4cf0a68f6"
    sha256 cellar: :any,                 x86_64_linux:  "7064c0d2f1f19bd659b7cfc1d6c701ba0c26d61c7c700a530261792a19bd567d"
  end

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X main.version=#{version}
      -X main.buildDate=#{time.iso8601}
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/pushward"
    generate_completions_from_executable(bin/"pushward", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pushward version")
    # With no key configured it exits 3 (auth) before any network call.
    shell_output("#{bin}/pushward me", 3)
  end
end
