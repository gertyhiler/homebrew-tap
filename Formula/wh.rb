class Wh < Formula
  desc "Navigate repositories, worktrees and dependencies across agent workspaces"
  homepage "https://github.com/gertyhiler/workspace-harness"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.7.0/wh_0.7.0_darwin_arm64.tar.gz"
      sha256 "2140c9f1e953ffd1f78cf97c080f8e5457785315052909264623faf3c7c9eb24"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.7.0/wh_0.7.0_darwin_amd64.tar.gz"
      sha256 "3189835490323fb877c4227b0ec7e78b5efcaf96ca1894b007107212c5137b32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.7.0/wh_0.7.0_linux_arm64.tar.gz"
      sha256 "f424bfc665d126b806a444935a69d6cbc73f6ead04837127fa559222fe6ee4f8"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.7.0/wh_0.7.0_linux_amd64.tar.gz"
      sha256 "e38e99ec41b879e543df5e1cf47ca52dc62294a437a4bceadc4b4fc38bb6562a"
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
