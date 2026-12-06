class Pushward < Formula
  desc "Command-line client for PushWard notifications, Live Activities and widgets"
  homepage "https://github.com/mac-lucky/pushward-cli"
  url "https://github.com/mac-lucky/pushward-cli/archive/refs/tags/v1.21.0.tar.gz"
  sha256 "4b2117dedbb69985e28e4da4603b7894f97ed51fc70e1660ebdfab8f82b55f8d"
  license "MIT"
  head "https://github.com/mac-lucky/pushward-cli.git", branch: "main"

  bottle do
    root_url "https://github.com/mac-lucky/homebrew-tap/releases/download/pushward-1.20.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "8767d0bd7659503383817a3861fcbb2a52d9927b434c63f19d1c00702d72b78f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9020cd72484e48cc56c63d565adca7d96ea423a72b2cd96173588e5ff1a9c5cb"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "006bb6f36c54007675405afef8fa28ab964fa72646fbffd7a52291f6aacf97dc"
    sha256 cellar: :any,                 x86_64_linux:  "81ea2bfc06c26ec3dd06120e65671917937faec9648f50659e0b83066dd9d424"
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
