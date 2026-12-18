class Ph < Formula
  desc "Audit project workflows and guide agents with an offline handbook"
  homepage "https://github.com/gertyhiler/project-harness"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.0/ph_0.2.0_darwin_arm64.tar.gz"
      sha256 "cdfd942497b1ae3b82d539d5a893a5c53b8f069457dcdf67e3339b60140e3eef"
    end

    on_intel do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.0/ph_0.2.0_darwin_amd64.tar.gz"
      sha256 "298e3d070afbdf15897dbde4700f18ee1b6b6c9c47b541543c9be787980a46c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.0/ph_0.2.0_linux_arm64.tar.gz"
      sha256 "6b32ea7ec164c24442d1a2f923f01051dfb2628d686a878217871c75c702dbb2"
    end

    on_intel do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.0/ph_0.2.0_linux_amd64.tar.gz"
      sha256 "0a8132976849cac9d30f94b4aa04ec4d09e27708f6e5d7460c645e27974869b4"
    end
  end

  def install
    bin.install "ph"
  end

  test do
    assert_equal "ph #{version}", shell_output("#{bin}/ph --version").strip
    assert_match "ph guide", shell_output("#{bin}/ph start")
    assert_match "inspector.md", shell_output("#{bin}/ph guide list")
    system bin/"ph", "inspect", testpath
  end
end
