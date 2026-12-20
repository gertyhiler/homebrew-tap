class Wh < Formula
  desc "Navigate repositories, worktrees and dependencies across agent workspaces"
  homepage "https://github.com/gertyhiler/workspace-harness"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.12.0/wh_0.12.0_darwin_arm64.tar.gz"
      sha256 "8682a4591aa9c4141f41bd8eeece95578da535c664274d688df3bf1817860c63"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.12.0/wh_0.12.0_darwin_amd64.tar.gz"
      sha256 "fb32ea0a7fb4dada191ff140a3a3e50ef81028d4b504590d1f533ee0eda5ebb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.12.0/wh_0.12.0_linux_arm64.tar.gz"
      sha256 "fc9a0e530f253576d100e9cc805350c53703c1b6e56a634d9bc16871253900a6"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.12.0/wh_0.12.0_linux_amd64.tar.gz"
      sha256 "a08309eff9de402b9c41dffd955f77e918987ca91f2c2700862fb7fa7e1a687f"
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
