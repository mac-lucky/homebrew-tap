class Pushward < Formula
  desc "Command-line client for PushWard notifications, Live Activities and widgets"
  homepage "https://github.com/mac-lucky/pushward-cli"
  url "https://github.com/mac-lucky/pushward-cli/archive/refs/tags/v1.21.0.tar.gz"
  sha256 "4b2117dedbb69985e28e4da4603b7894f97ed51fc70e1660ebdfab8f82b55f8d"
  license "MIT"
  head "https://github.com/mac-lucky/pushward-cli.git", branch: "main"

  bottle do
    root_url "https://github.com/mac-lucky/homebrew-tap/releases/download/pushward-1.21.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "85f4255c0f5e2ffe5bb207c298b1acee07ac75f24fe9f821fca5e257be3876ac"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2db39dd770d2aaae6370d8ff658e2cfe997be4eb6f8860e76e79244e30e83d68"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "dd074fba1f70703907b1b782d1863db7bb35b6288d700eaf24bd64439e8aa754"
    sha256 cellar: :any,                 x86_64_linux:  "26aca4d2f4170803ed9505ca40df4ed10e1d70c63e66fd9f44e0ac580d712d0c"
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
