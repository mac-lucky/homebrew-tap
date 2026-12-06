class Pushward < Formula
  desc "Command-line client for PushWard notifications, Live Activities and widgets"
  homepage "https://github.com/mac-lucky/pushward-cli"
  url "https://github.com/mac-lucky/pushward-cli/archive/refs/tags/v1.22.0.tar.gz"
  sha256 "631d4ca7b329de929361b59f29128c66d75e2c82dcda71ccfe743d4af9a2c4a2"
  license "MIT"
  head "https://github.com/mac-lucky/pushward-cli.git", branch: "main"

  bottle do
    root_url "https://github.com/mac-lucky/homebrew-tap/releases/download/pushward-1.22.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "5fba7e079192614caec85dbb70df170eda5cd31313e2144d658113cb126db9c3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "a3a92d1df9fa8c515a361fee29ee2c261fdeef24022e87e4e7ba7d0416f1d0ae"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "ce545dee79230e91f9844d57ec091369281b929a5932ead4e5040b81be78b27b"
    sha256 cellar: :any,                 x86_64_linux:  "c2bf6b9ec44d7eeb15ff54e6d515d89be5acd61bea038075d3d34d966ebcd530"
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
