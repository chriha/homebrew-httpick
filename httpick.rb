# typed: strict
# frozen_string_literal: true

# Written by scripts/formula.sh in chriha/httpick. Changes here are lost with the next release.
class Httpick < Formula
  desc "Terminal interface for the .http files in your repository"
  homepage "https://github.com/chriha/httpick"
  # Homebrew would read 64 from the file name.
  version "0.2.0"
  license "MIT"

  uses_from_macos "curl"

  on_macos do
    on_arm do
      url "https://github.com/chriha/httpick/releases/download/v0.2.0/httpick_0.2.0_darwin_arm64.tar.gz"
      sha256 "717bd3d0bd91eac09bbfffbf378e5f962436241e5c185a339d91b33b764571a4"
    end
    on_intel do
      url "https://github.com/chriha/httpick/releases/download/v0.2.0/httpick_0.2.0_darwin_amd64.tar.gz"
      sha256 "a0a784ef6666f45f4761baa53da53a926e81634d5825e87cc999b35213e408ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chriha/httpick/releases/download/v0.2.0/httpick_0.2.0_linux_arm64.tar.gz"
      sha256 "ee7c961ba2cdf125ddda9317027d848068c446be57967654785b3639ce803453"
    end
    on_intel do
      url "https://github.com/chriha/httpick/releases/download/v0.2.0/httpick_0.2.0_linux_amd64.tar.gz"
      sha256 "f4db6fac1fded9f250c245d7e95ce2008f08615532ee2a1c84986aae45a81e84"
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
