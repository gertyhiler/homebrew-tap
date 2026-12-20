class Ph < Formula
  desc "Audit project workflows and guide agents with an offline handbook"
  homepage "https://github.com/gertyhiler/project-harness"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.2/ph_0.2.2_darwin_arm64.tar.gz"
      sha256 "b2666f4c8a8eb7533c0a3dbee4b9519417577c816801fc124b02bff28dda5311"
    end

    on_intel do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.2/ph_0.2.2_darwin_amd64.tar.gz"
      sha256 "0eac1f6cf20cf7a71505a0443a65cf68739b5340b2cb8241cc70509c927c1883"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.2/ph_0.2.2_linux_arm64.tar.gz"
      sha256 "e4cf72fca7ce73cae9f2fb4e6beb339b1d27cf3114b8aeb6c811cc256dfee350"
    end

    on_intel do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.2/ph_0.2.2_linux_amd64.tar.gz"
      sha256 "da8e2315315e0e9a018067ef71f5438c655bf8ee4977c912568be019fe1bdda2"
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
