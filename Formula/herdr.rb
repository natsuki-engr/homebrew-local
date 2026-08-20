class Herdr < Formula
  desc "Agent multiplexer that lives in your terminal (fork build)"
  homepage "https://herdr.dev"
  version "0.8.2-local.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/natsuki-engr/herdr/releases/download/v0.8.2-local.3/herdr-macos-aarch64"
      sha256 "2f68eeb6e89eaa695d101274c12013fb38416d96a381cdde2cd34f67b20560d0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/natsuki-engr/herdr/releases/download/v0.8.2-local.3/herdr-linux-x86_64"
      sha256 "be667b38c533359cb10368d8f39783abb50f472d4d02681ef2e1006e51831ebe"
    end
    on_arm do
      url "https://github.com/natsuki-engr/herdr/releases/download/v0.8.2-local.3/herdr-linux-aarch64"
      sha256 "051a6ef752f62b987b79a0d3a769c1caed7a73d8995c032a91806d4d6e196fbd"
    end
  end

  conflicts_with "herdr", because: "both install a herdr binary"

  def install
    binary = Dir["herdr-*"].first
    odie "no herdr binary found in the download" if binary.nil?
    bin.install binary => "herdr"
    # Release assets download as bare files, so the exec bit is not preserved.
    chmod 0755, bin/"herdr"
    generate_completions_from_executable(bin/"herdr", "completion")
  end

  service do
    run [opt_bin/"herdr", "server"]
    keep_alive true
    log_path var/"log/herdr.log"
    error_log_path var/"log/herdr.log"
  end

  test do
    assert_match "herdr", shell_output("#{bin}/herdr --version")
  end
end
