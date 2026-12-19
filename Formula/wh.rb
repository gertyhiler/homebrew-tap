class Wh < Formula
  desc "Navigate repositories, worktrees and dependencies across agent workspaces"
  homepage "https://github.com/gertyhiler/workspace-harness"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.8.0/wh_0.8.0_darwin_arm64.tar.gz"
      sha256 "9cd982bc12c1149cfe71a872d6ff72fe0bd19801d3cbda945e4cbabd2e7fa728"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.8.0/wh_0.8.0_darwin_amd64.tar.gz"
      sha256 "5f0dc42fb76b05ab04ae42107730cd0abda12cb8985e0fd9cd69e45f8ff39e45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.8.0/wh_0.8.0_linux_arm64.tar.gz"
      sha256 "f0638c26e5edfc6fae568f956559471a8be2deb720d80270cb92308b897099bc"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.8.0/wh_0.8.0_linux_amd64.tar.gz"
      sha256 "d42d29f7dc41c5efc623fa02da2a516ac0d74c7e5524823b2e4ec9d7664d4358"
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
    assert_match "services/reservations", shell_output("#{bin}/wh resolve booking --cwd #{studio}")
  end
end
