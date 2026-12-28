class Mz < Formula
  desc "Mzizi CLI: add registry components, check the Bundu floor, plan with fundi"
  homepage "https://mzizi.dev"
  license "Apache-2.0"

  base = "https://github.com/mzizi-dev/mzizi-cli/releases/download/v0.18.0"

  on_macos do
    on_arm do
      url "#{base}/mz-aarch64-apple-darwin"
      sha256 "3c0202035175d6988a94dfedfefed57312c3ba19bdfe763f6415204811f7317f"
    end
    on_intel do
      url "#{base}/mz-x86_64-apple-darwin"
      sha256 "75d78579d731d2bc4ebfdaa44ec7981cab00aa74e01eb39f7b6fb63ffac9dddf"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/mz-aarch64-unknown-linux-gnu"
      sha256 "bb6b4fcd1230d09b9304bf42f82e75636f52593cd4905217cdfa22b88fe39567"
    end
    on_intel do
      url "#{base}/mz-x86_64-unknown-linux-gnu"
      sha256 "2046ec56c5f7e32fcdd374408933d903fb3048b989182bf9f53ead686e87eaf7"
    end
  end

  def install
    # The release asset is the bare binary, named mz-<triple>.
    bin.install Dir["mz-*"].first => "mz"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/mz --version").strip
  end
end
