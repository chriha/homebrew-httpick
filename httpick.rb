# typed: strict
# frozen_string_literal: true

# Written by scripts/formula.sh in chriha/httpick. Changes here are lost with the next release.
class Httpick < Formula
  desc "Terminal interface for the .http files in your repository"
  homepage "https://github.com/chriha/httpick"
  # Homebrew would read 64 from the file name.
  version "0.1.1"
  license "MIT"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/chriha/httpick/releases/download/v0.1.1/httpick_0.1.1_darwin_arm64.tar.gz"
      sha256 "964de0b6060c201ecd5c50c609831f9b86eec1f7f3d926c433c730bc50b78f3b"
    end
    on_intel do
      url "https://github.com/chriha/httpick/releases/download/v0.1.1/httpick_0.1.1_darwin_amd64.tar.gz"
      sha256 "826399bc510995f7edb057f0c2b48c810c59a7f21c64a7b51c9550a0941b4c01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chriha/httpick/releases/download/v0.1.1/httpick_0.1.1_linux_arm64.tar.gz"
      sha256 "43e4ef53f73a2e979124a910170c58ba7fe2a17314475b89ff2066ba4090db89"
    end
    on_intel do
      url "https://github.com/chriha/httpick/releases/download/v0.1.1/httpick_0.1.1_linux_amd64.tar.gz"
      sha256 "927d3f19b6bca3455e67e0f8173ffb2eb4c85f832a57291f08f516a39eabca6a"
    end
  end

  def install
    bin.install "httpick"
    prefix.install "licenses"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/httpick --version")
  end
end
