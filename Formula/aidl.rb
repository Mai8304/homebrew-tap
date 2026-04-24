class Aidl < Formula
  desc "CLI-first search and download manager"
  homepage "https://github.com/Mai8304/aidl"
  version "0.1.5"
  license "MIT"

  on_linux do
    disable! date: "2026-04-21", because: "the Homebrew formula is only supported on macOS"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Mai8304/aidl/releases/download/v0.1.5/aidl_0.1.5_darwin_arm64.tar.gz"
      sha256 "9267145f0c13799d4f4a28d77e0b46938a66c6b24da0041a079ad444cd89a2bd"
    else
      url "https://github.com/Mai8304/aidl/releases/download/v0.1.5/aidl_0.1.5_darwin_amd64.tar.gz"
      sha256 "c0ad21d6ef7698d667da37b96d01c5395a0a58614f787363671a7445333b617c"
    end
  end

  def install
    bin.install "aidl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aidl version")
  end
end
