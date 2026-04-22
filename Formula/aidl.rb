class Aidl < Formula
  desc "CLI-first search and download manager"
  homepage "https://github.com/Mai8304/aidl"
  version "0.1.4"
  license "MIT"

  on_linux do
    disable! date: "2026-04-21", because: "the Homebrew formula is only supported on macOS"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Mai8304/aidl/releases/download/v0.1.4/aidl_0.1.4_darwin_arm64.tar.gz"
      sha256 "8f279f76b07b49b43cf418cd7b181246e9f380304312512b430c9690979c84a8"
    else
      url "https://github.com/Mai8304/aidl/releases/download/v0.1.4/aidl_0.1.4_darwin_amd64.tar.gz"
      sha256 "26e05519157c2ebd2d5e28c3e526848830dd87d8f01341822bd45fc93d9a2505"
    end
  end

  def install
    bin.install "aidl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aidl version")
  end
end
