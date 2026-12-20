class Wh < Formula
  desc "Navigate repositories, worktrees and dependencies across agent workspaces"
  homepage "https://github.com/gertyhiler/workspace-harness"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.10.0/wh_0.10.0_darwin_arm64.tar.gz"
      sha256 "78e9d68f825d859c5b4a76bcb7bf90a0bfe69e3e20a55da52d9f5718bc39060c"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.10.0/wh_0.10.0_darwin_amd64.tar.gz"
      sha256 "53b12e4e209a234a06aff87c4287fc281f9a052528b8c34dbf1f8a3e868b0fc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.10.0/wh_0.10.0_linux_arm64.tar.gz"
      sha256 "a44c5698ffd67289af365d4094ebdba70d03d137aaad3d7fdf493c98e54ebbfa"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.10.0/wh_0.10.0_linux_amd64.tar.gz"
      sha256 "4230ae47adb212c5ec050e1fd75f4ebea05e8d18a076d6c8fdb3d7e8c9b96d82"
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
