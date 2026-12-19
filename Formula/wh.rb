class Wh < Formula
  desc "Navigate repositories, worktrees and dependencies across agent workspaces"
  homepage "https://github.com/gertyhiler/workspace-harness"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.9.0/wh_0.9.0_darwin_arm64.tar.gz"
      sha256 "13a83af59d2a8da64a1753c81810e02691e356c5973ba090d3f7dab077b74a87"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.9.0/wh_0.9.0_darwin_amd64.tar.gz"
      sha256 "94805547b7e6d53285e5f57bd12258b116e11c5031152b6f456df35dcf5a0331"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.9.0/wh_0.9.0_linux_arm64.tar.gz"
      sha256 "79b9e7acca633e2ce81f5caeded06fbaadc797e9d4a2033a86e871e3d47be70e"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.9.0/wh_0.9.0_linux_amd64.tar.gz"
      sha256 "be1e008ca919763a616f4a63001a67c8a508800f5a6e0994669a077fd26a699a"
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
