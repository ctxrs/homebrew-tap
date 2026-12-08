class Ctx < Formula
  desc "Search agent history, blame code, map repositories, and filter tool output"
  homepage "https://ctx.rs"
  license "Apache-2.0"
  version "2.7.0"

  on_macos do
    on_arm do
      url "https://github.com/ctxrs/ctx/releases/download/v2.7.0/ctx-macos-arm64",
          using: :nounzip
      sha256 "3908f97ee3aaa6ac069a0ced910ed36407b8f8b14354eb0873fd49c70d39ab9e"
    end

    on_intel do
      url "https://github.com/ctxrs/ctx/releases/download/v2.7.0/ctx-macos-x64",
          using: :nounzip
      sha256 "06602ca498cf65699d0582637180c4607153c2c31d8aa227ee081c6f853c9641"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ctxrs/ctx/releases/download/v2.7.0/ctx-linux-x64",
          using: :nounzip
      sha256 "4808c7795b2b3de801372f6c190b368d2be716a3b2bbb2d3cd1c383a1a7c9ccb"
    end

    on_arm do
      url "https://github.com/ctxrs/ctx/releases/download/v2.7.0/ctx-linux-aarch64",
          using: :nounzip
      sha256 "52630e9917c8bed8fe74997b411752b01d9eba73b88e66455a99b30d522fd808"
    end
  end

  def install
    bin.install Dir["ctx*"].first => "ctx"
  end

  test do
    system bin/"ctx", "--version"
  end
end
