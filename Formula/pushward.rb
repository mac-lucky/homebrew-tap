class Pushward < Formula
  desc "Command-line client for PushWard notifications, Live Activities and widgets"
  homepage "https://github.com/mac-lucky/pushward-cli"
  url "https://github.com/mac-lucky/pushward-cli/archive/refs/tags/v1.18.0.tar.gz"
  sha256 "25b74f71ece028e1fd36c738f4501f8e623502a4a7c49a5fc132c12ade32abc5"
  license "MIT"
  head "https://github.com/mac-lucky/pushward-cli.git", branch: "main"

  bottle do
    root_url "https://github.com/mac-lucky/homebrew-tap/releases/download/pushward-1.18.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "6e01f2cc45cfb39f22c4a832250176c419ece46acdab6ca98fdfe4dbb3381b6d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "3b4145ebd71bd17d2c0fe714c97783b4b180105e753d7fc24d8c3b330c7c7773"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "418da7a901418eba144061a364904dd40571cafc80129543ae35e73f7a3e7f0c"
    sha256 cellar: :any,                 x86_64_linux:  "299dd0764811fb22cd44d9dd57325e6877205c2bf2ba0507a19d46ab367c92b3"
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
