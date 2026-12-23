class Edgee < Formula
  desc "Edgee's CLI that runs in your terminal"
  homepage "https://github.com/edgee-ai/edgee"
  version "0.22.1"
  license "Apache-2.0"
  head "https://github.com/edgee-ai/edgee.git", branch: "main"

  # SHA256 checksums by platform
  SHA256_BY_PLATFORM = {
    "aarch64-apple-darwin" => "a36d85c40a58b4ca241c5c9fd91b57acec524a009bdb9d2c6cf5e1ad5c56e1d3",
    "x86_64-apple-darwin" => "1bb0b85781e6293142e7eadd46bfc3027ee35195d7ff3661090e817a13cad9bc",
    "aarch64-unknown-linux-gnu" => "52541f7425aa78130ca0aed01f6c2281068884014bfdd3f2a8aa93c6f7e1e21a",
    "x86_64-unknown-linux-gnu" => "34c74bfb01cd0853d1aa53bf4bd50bfecaa766a8704c236085918b4640636e40"
  }.freeze

  on_macos do
    arch = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    platform = "#{arch}-apple-darwin"
    url "https://github.com/edgee-ai/edgee/releases/download/v#{version}/edgee.#{platform}"
    sha256 SHA256_BY_PLATFORM[platform]
  end

  on_linux do
    arch = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    platform = "#{arch}-unknown-linux-gnu"
    url "https://github.com/edgee-ai/edgee/releases/download/v#{version}/edgee.#{platform}"
    sha256 SHA256_BY_PLATFORM[platform]
  end

  def install
    # Find the downloaded binary file
    binary = Dir["#{buildpath}/edgee.*"].first
    raise "Binary not found" unless binary
    
    bin.install binary => "edgee"
    chmod 0555, bin/"edgee"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edgee --version")
  end
end
