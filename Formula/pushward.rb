class Pushward < Formula
  desc "Command-line client for PushWard notifications, Live Activities and widgets"
  homepage "https://github.com/mac-lucky/pushward-cli"
  url "https://github.com/mac-lucky/pushward-cli/archive/refs/tags/v1.17.0.tar.gz"
  sha256 "ab3a75a4aa5ec984b66e0ef4d49d8a7b520dbd25d981deeada48dcc9fbf678fd"
  license "MIT"
  head "https://github.com/mac-lucky/pushward-cli.git", branch: "main"

  bottle do
    root_url "https://github.com/mac-lucky/homebrew-tap/releases/download/pushward-1.17.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "1507491c70b3fd8672a0d984e5657e406fd70f2a3e43241fe1db1672a7f3d510"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "f40930a404270171543dd098e205581bd02c3116357476080f77b356de5be1ae"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "9c99bbaaf7e6a7aa3b6acba61841cfec22fb370a70ae898fd685fd07a5bf2ab8"
    sha256 cellar: :any,                 x86_64_linux:  "a4468e271ab47240c1b563e6075dab10d535fee7fa05b4cedccb8718f03936f1"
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
