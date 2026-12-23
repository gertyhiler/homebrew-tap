class Wh < Formula
  desc "Navigate repositories, worktrees and dependencies across agent workspaces"
  homepage "https://github.com/gertyhiler/workspace-harness"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.18.0/wh_0.18.0_darwin_arm64.tar.gz"
      sha256 "83a2838286263a4f822d7dec41d586af5a6efd476e54cdcf032c69480d5bbc93"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.18.0/wh_0.18.0_darwin_amd64.tar.gz"
      sha256 "b00f1a49faf8c5f6c57d9473155cd3047106cd6aeef92fd3aaf74a5627c94a77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.18.0/wh_0.18.0_linux_arm64.tar.gz"
      sha256 "9f937f840c67c18cec57cb40b361c74716a28e37e90ccac7ad952c8705ecdcd2"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.18.0/wh_0.18.0_linux_amd64.tar.gz"
      sha256 "055fffc5f2bcb983bea8a697c6674b49014a9093abf4753cb674889758072bab"
    end
  end

  def install
    bin.install "wh"
    fish_completion.install "wh.fish"
    pkgshare.install "examples"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/wh --version").strip
    assert_match "worktree", shell_output("#{bin}/wh --help")
    assert_match "purge", shell_output("#{bin}/wh completion fish")
    ENV["WH_HOME"] = (testpath/"registry").to_s
    studio = pkgshare/"examples/studio"
    system bin/"wh", "attach", studio/".workspace-harness", studio
    inventory = JSON.parse(shell_output("#{bin}/wh workspaces --cwd #{studio} --json"))
    current = inventory.fetch("items").select { |row| row.fetch("current") }
    assert_equal ["studio"], current.map { |row| row.fetch("id") }
    assert_match "services/reservations", shell_output("#{bin}/wh resolve booking --cwd #{studio}")
  end
end
