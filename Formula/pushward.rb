class Pushward < Formula
  desc "Command-line client for PushWard notifications, Live Activities and widgets"
  homepage "https://github.com/mac-lucky/pushward-cli"
  url "https://github.com/mac-lucky/pushward-cli/archive/refs/tags/v1.20.0.tar.gz"
  sha256 "1020ed6395e958b87c86f27ffd3e149b1cf654ab36dc0004070ed200af92c2ce"
  license "MIT"
  head "https://github.com/mac-lucky/pushward-cli.git", branch: "main"

  bottle do
    root_url "https://github.com/mac-lucky/homebrew-tap/releases/download/pushward-1.19.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "3540b736383758ac16b3caee951faed8834734549bed231cdfbd42272b138da1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e5528a74a2fd491b5b6d5878843ecb9c8999b1d2135334f691c04301dc01ae3f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "8fe00764d543a1ab231ac576ad016b39beab388220803b827f8f9ab7cbde4721"
    sha256 cellar: :any,                 x86_64_linux:  "2d2548bd1f574035475c84771f56d9998b52f7e0021c622f242c4b6143ab2e4b"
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
