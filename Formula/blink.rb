class Blink < Formula
  desc "Local-first plain-text outliner, notebook, and structured Markdown CLI"
  homepage "https://github.com/noodlemind/blink"
  version "0.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/noodlemind/blink/releases/download/v0.12.1/blink-macos-arm64"
      sha256 "9df95b1562d25701cd344b6d500b982f56f8d210207fc07ba47f78dc548ddbb2"
    end

    on_intel do
      url "https://github.com/noodlemind/blink/releases/download/v0.12.1/blink-macos-x86_64"
      sha256 "95f5a2c34e70fd9b23b88555628ced3ea7efc0fa28f43dbf3478eaa6274adda2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/noodlemind/blink/releases/download/v0.12.1/blink-linux-x86_64"
      sha256 "f325bf343c5a8861e8192a6ca53f306c9d9907b2192ee5a53e0b74b5c15a8ff9"
    end
  end

  def install
    asset = if OS.mac? && Hardware::CPU.arm?
      "blink-macos-arm64"
    elsif OS.mac?
      "blink-macos-x86_64"
    else
      "blink-linux-x86_64"
    end
    bin.install asset => "blink"
  end

  test do
    ENV["BLINK_HOME"] = testpath/"blink-home"
    ENV["BLINK_CACHE_DIR"] = testpath/"blink-cache"
    assert_match "blink #{version}", shell_output("#{bin}/blink --version")
    shell_output("#{bin}/blink ++ \"homebrew test note\"")
    assert_match "homebrew test note", shell_output("#{bin}/blink search homebrew")
  end
end
