class Wh < Formula
  desc "Navigate repositories, worktrees and dependencies across agent workspaces"
  homepage "https://github.com/gertyhiler/workspace-harness"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.11.0/wh_0.11.0_darwin_arm64.tar.gz"
      sha256 "b4c34672bb1b2c90987b4e22219189f316a2bc3db07794600ab5d0bd532c66d1"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.11.0/wh_0.11.0_darwin_amd64.tar.gz"
      sha256 "305e478a2c5bff8a2642ba7d827f540323561c2c9b7b69a995090a11eb163923"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.11.0/wh_0.11.0_linux_arm64.tar.gz"
      sha256 "9e6f19f69c16738c734ca5199b851f49e03ab7e6a5b02e1c536fc484b5fdca43"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.11.0/wh_0.11.0_linux_amd64.tar.gz"
      sha256 "6e33f28de2d60c8353786a229874e3253ef5aa57b08a65743969b56bbfd3ae26"
    end
  end

  def install
    bin.install "wh"
    fish_completion.install "wh.fish"
    pkgshare.install "examples"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/wh --version").strip
    assert_match "purge", shell_output("#{bin}/wh completion fish")
    ENV["WH_HOME"] = (testpath/"registry").to_s
    studio = pkgshare/"examples/studio"
    system bin/"wh", "attach", studio/".workspace-harness", studio
    assert_match "studio", shell_output("#{bin}/wh workspaces --json")
    assert_match "services/reservations", shell_output("#{bin}/wh resolve booking --cwd #{studio}")
  end
end
