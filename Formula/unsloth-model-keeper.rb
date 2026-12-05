class UnslothModelKeeper < Formula
  desc "Keep selected Unsloth Studio models loaded with a systemd user timer"
  head "file://#{File.expand_path("..", __dir__)}", using: :git, branch: "main"

  depends_on :linux

  def install
    bin.install "unsloth-model-keeper"
  end

  def caveats
    <<~EOS
      Run `unsloth-model-keeper configure` to choose which models to keep loaded.

      To remove its user timer, service, and saved API key before uninstalling:
        unsloth-model-keeper unregister --purge
    EOS
  end

  test do
    assert_match "keep", shell_output("#{bin}/unsloth-model-keeper --help").downcase
  end
end
