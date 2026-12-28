# SPDX-FileCopyrightText: 2026 amivuln contributors
# SPDX-License-Identifier: CC0-1.0
class Amivuln < Formula
  desc "Backport-aware CVE check for binaries, services and packages on this host"
  homepage "https://github.com/nubian-ibex/amivuln"
  url "https://github.com/nubian-ibex/amivuln/releases/download/v1.10.2/source.tar.gz"
  sha256 "28fa38414c90f26914ea38a3b2a8536f5f077e916a9be7c373b0e8fee89c1df0"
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
