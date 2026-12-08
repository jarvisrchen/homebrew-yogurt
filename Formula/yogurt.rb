class Yogurt < Formula
  desc "Local-first meeting copilot -- Granola's UX, your machine."
  homepage "https://github.com/jarvisrchen/yogurt-releases"
  version "4.3.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jarvisrchen/yogurt-releases/releases/download/v4.3.0/yogurt-aarch64-apple-darwin.tar.gz"
      sha256 "64f18bd4fbb6ea2d833f90132812f735745520782635106dfd53992b0d9b88e8"
    else
      url "https://github.com/jarvisrchen/yogurt-releases/releases/download/v4.3.0/yogurt-x86_64-apple-darwin.tar.gz"
      sha256 "ab5b0b0a21d317934d60d981bd00667053591b2126f1452c947d98804d6e3625"
    end
  end

  def install
    bin.install "yogurt"
    # llama.cpp's, sherpa-onnx's, and onnxruntime's dylibs, which the binary finds at @executable_path/../libexec.
    # Not lib/: Homebrew's ggml formula owns lib/libggml*, and brew link would collide.
    libexec.install Dir["libexec/*"]
    # The native libraries' and Parakeet's license texts.
    doc.install Dir["licenses/*"]
  end

  test do
    assert_match(/\Ayogurt #{Regexp.escape(version.to_s)}( \(\d{4}-\d{2}-\d{2}\))?\z/, shell_output("#{bin}/yogurt --version").strip)
  end
end
