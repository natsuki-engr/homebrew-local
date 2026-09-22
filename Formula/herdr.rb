class Herdr < Formula
  desc "Agent multiplexer that lives in your terminal (fork build)"
  homepage "https://herdr.dev"
  version "0.9.1-local.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/natsuki-engr/herdr/releases/download/v0.9.1-local.1/herdr-macos-aarch64"
      sha256 "f121b3cb6ad7f91642f611aac68e82dcfc0d8c0895b94cd739411ea5a6c800de"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/natsuki-engr/herdr/releases/download/v0.9.1-local.1/herdr-linux-x86_64"
      sha256 "bd8fc9664617f7850634d3a2ab72ba2682ab82343e42dc28ee9cf89cd05f59b6"
    end
    on_arm do
      url "https://github.com/natsuki-engr/herdr/releases/download/v0.9.1-local.1/herdr-linux-aarch64"
      sha256 "f4522d714b8fe2c9024f63df9dd9ec1f3d08f06387c7653017a6d5d3246a0a65"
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
