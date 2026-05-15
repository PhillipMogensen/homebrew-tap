class SshManage < Formula
  desc "Manage SSH aliases and Proton Pass-backed SSH keys"
  homepage "https://github.com/PhillipMogensen/ssh-manage"
  url "https://github.com/PhillipMogensen/ssh-manage/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "9f156a944f1c17b32d3a12b83d515910a43186f1fa6de78180e3aff41a0aa165"
  license "MIT"

  depends_on "uv"

  def install
    (bin/"ssh-manage").write <<~SH
      #!/bin/sh
      exec #{Formula["uv"].opt_bin}/uv tool run --from "ssh-manage @ git+https://github.com/PhillipMogensen/ssh-manage.git@v0.1.1" ssh-manage "$@"
    SH
  end

  test do
    assert_match "usage: ssh-manage", shell_output("#{bin}/ssh-manage --help")
  end
end
