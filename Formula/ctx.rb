class Ctx < Formula
  desc "Search agent history, blame code, map repositories, and filter tool output"
  homepage "https://ctx.rs"
  license "Apache-2.0"
  version "2.6.0"

  on_macos do
    on_arm do
      url "https://github.com/ctxrs/ctx/releases/download/v2.6.0/ctx-macos-arm64",
          using: :nounzip
      sha256 "7e82f3a924e4aae74d3195ee3813ccbbe213d1a48b09f4fb92332d830c11325d"
    end

    on_intel do
      url "https://github.com/ctxrs/ctx/releases/download/v2.6.0/ctx-macos-x64",
          using: :nounzip
      sha256 "26d9a0641e1de9afbeecec8a629b7a5a62ba734743ed91fc58298aa856e0c8ce"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ctxrs/ctx/releases/download/v2.6.0/ctx-linux-x64",
          using: :nounzip
      sha256 "cf7ef06ea562a85047299236e25a15249fdeb83e0b863abe338ac4b17f7f7de0"
    end

    on_arm do
      url "https://github.com/ctxrs/ctx/releases/download/v2.6.0/ctx-linux-aarch64",
          using: :nounzip
      sha256 "0b0b449b30f8c73f481c547dd9cf75ac7ae2cab61fae0b744fc33cc64e29f07b"
    end
  end

  def install
    bin.install Dir["ctx*"].first => "ctx"
  end

  test do
    system bin/"ctx", "--version"
  end
end
