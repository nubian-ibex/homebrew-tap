# SPDX-FileCopyrightText: 2026 amivuln contributors
# SPDX-License-Identifier: CC0-1.0
class Amivuln < Formula
  desc "Backport-aware CVE check for binaries, services and packages on this host"
  homepage "https://github.com/nubian-ibex/amivuln"
  url "https://github.com/nubian-ibex/amivuln/releases/download/v1.11.1/source.tar.gz"
  sha256 "95736e081df1e14a3b3b01d0d1c5e6e281348c27ca35f7596049e631df478a28"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on "rust" => :build
  depends_on :linux

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/amivuln")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/amivuln --version")
  end
end
