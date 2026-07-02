# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# 引入 cmake 构建支持和 git-r3 源码克隆支持
inherit cmake git-r3

DESCRIPTION="Implementation of all proxy protocols using modern c++"
HOMEPAGE="https://github.com/jackarain/proxy"

# 配置 Git 仓库和指定的 gentoo 分支
EGIT_REPO_URI="https://github.com/jackarain/proxy.git"
EGIT_BRANCH="gentoo"

LICENSE="Boost-1.0"
SLOT="0"
# Live ebuild 必须将 KEYWORDS 保持为空
KEYWORDS=""

IUSE="bundled-boost"

# zlib 和 openssl 常规依赖
RDEPEND="
	dev-libs/openssl:=
	sys-libs/zlib:=
	!bundled-boost? ( dev-libs/boost:= )
"
DEPEND="${RDEPEND}"

src_configure() {
	local mycmakeargs=(
		-DENABLE_SYSTEM_ZLIB=ON                               # 强行开启
		-DENABLE_SYSTEM_OPENSSL=ON                            # 强行开启
		-DENABLE_SYSTEM_BOOST=$(usex bundled-boost OFF ON)   # 如果不 bundled，就开启 system
	)
	cmake_src_configure
}
