class Wh < Formula
  desc "Navigate repositories, worktrees and dependencies across agent workspaces"
  homepage "https://github.com/gertyhiler/workspace-harness"
  version "0.6.0"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v#{version}/wh_#{version}_darwin_arm64.tar.gz"
      sha256 "0d0499402bde6ddfa5736153d56aa925d86d2874c93e0aafefe6279a1efeefe2"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v#{version}/wh_#{version}_darwin_amd64.tar.gz"
      sha256 "f12e5d83448f162282fca79364783638b1b07363b4739237cf6f71e637485612"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v#{version}/wh_#{version}_linux_arm64.tar.gz"
      sha256 "0159bfeeb85e3fb3f8181b81a8576c1d443644b6e79f41452ced9852386f4c33"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v#{version}/wh_#{version}_linux_amd64.tar.gz"
      sha256 "e5c8b2d4be828a8ee1df5fe3f605d027d938299c4b49e410d9e065f95eb1211c"
    end
  end

  def install
    bin.install "wh"
    pkgshare.install "examples"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/wh --version").strip
    ENV["WH_HOME"] = (testpath/"registry").to_s
    studio = pkgshare/"examples/studio"
    system bin/"wh", "attach", studio/".workspace-harness", studio
    assert_match "services/reservations", shell_output("#{bin}/wh resolve booking --cwd #{studio}")
  end
end
