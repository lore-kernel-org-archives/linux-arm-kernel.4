Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E852C606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NA4Gyl66;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=srw1CtvE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OItf/lyX8g0+zGDlXLMiv4J4001lqvNvYAylm+x6iNQ=; b=NA4Gyl66CRxS6R+mc1BAq0XU6o
	LAu+i/ucxi7mANkXveEBWCzrdE1oDGrU+zGJS1LQGkqUlVJgN2US9aRjEK6t8J0w+5mBfS2gaUKsT
	yR7SGoIZ5i65vnEhhKMN9NBlZqfo0yFT6X9FQb+9T5w9shTQU6pyd51xC8voTZ1pYszqU0hiZFeuG
	8XdD1PJkf1f+/Py7NNRTV92ZZBg+jvSrqCY5as6h17IbXIYY+S9fnQDGYyXLT/aN3HyGXmu9mQe2t
	4TWIMKq8dtgDDSOHpO9SWdSdeOaWM73G2FjbzzkT5VfjZ6By8t0qUW7xt03IC5PEAjPV6jRV5JULJ
	bzi+b+Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgM7-0000000Fok4-1aRE;
	Thu, 10 Dec 2026 15:46:51 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgM3-0000000Foj9-2mKn;
	Thu, 10 Dec 2026 15:46:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:In-Reply-To:References;
	bh=OItf/lyX8g0+zGDlXLMiv4J4001lqvNvYAylm+x6iNQ=; b=srw1CtvEU30Q1qTY5yY9StaCZs
	dX9JOPbC1AMCFtdFj2dq/zh1OggXGpHz7TaKQ4Xkv3a1OqFXElJ/GA5oR9ER8E+wymaqnSB1gy2hv
	Bj0oLCNzoX9tPp3tZ3pu6lllv0zpCOo3UbVbi+x45iWjjzPVF4dybefAP5N9VMS5jdRfB8T6vI5cH
	nA54UYnb60OTL9CsZutzEXXDcEjCL833RhE9kCDUz7RfdcfMpbaSHcR59bDOiGFnuXL0hhBOHCtek
	3QSZSw+MuXUzF59+SmXojSLvSFZOvlVvheBstBuPwDJ4MNurvzKhf3dZIO8ceU3KO4MBgefO+xaVf
	pQYFYH/g==;
From: Heiko Stuebner <heiko@sntech.de>
To: arm@kernel.org
Cc: soc@kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] Rockchip dts32 changes for 7.5
Date: Thu, 10 Dec 2026 16:46:44 +0100
Message-ID: <Oux4kJLHSvagSi-q1mRfHA@sntech.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_074647_859033_21451EC4 
X-CRM114-Status: GOOD (  13.06  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi soc maintainers,

please find below a collection of 32bit devicetree changes for 7.5, so
for the next merge window.

I guess the most interesting addition here is the new RK3506 SoC with
three Cortex-A7 cores and some boards using it.


Please pull.

Thanks
Heiko


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git tags/v7.5-rockchip-dts32-1

for you to fetch changes up to 743ba54aef42bc937f304ec421e0dc8dd3368385:

  ARM: dts: rockchip: Add virtual and hypervisor timer irqs to rv1103b (2026-12-09 15:43:32 +0100)

----------------------------------------------------------------
New SoC: RK3506 triple-core Cortex-A7
New boards: ArmSoM Forge1, Luckfox Lyra variants

Virtual+hypervisor irqs on rv1103b and a bunch of per-board changes
and cleanups.

----------------------------------------------------------------
Detlev Casanova (3):
      ARM: dts: rockchip: Rename rk3066a HDMI audio card
      ARM: dts: rockchip: Rename rk3288-miqi HDMI audio card
      ARM: dts: rockchip: Rename rk3288-tinker HDMI audio card

Jonas Karlman (8):
      dt-bindings: soc: rockchip: grf: Add RK3506 compatibles
      ARM: dts: rockchip: Add support for RK3506
      dt-bindings: arm: rockchip: Add Luckfox Lyra boards
      ARM: dts: rockchip: Add Luckfox Lyra and Lyra Plus boards
      ARM: dts: rockchip: Add Luckfox Lyra Ultra board
      ARM: dts: rockchip: Add Luckfox Lyra Zero W board
      dt-bindings: arm: rockchip: Add ArmSoM Forge1
      ARM: dts: rockchip: Add ArmSoM Forge1 board

Krzysztof Kozlowski (1):
      ARM: dts: rockchip: Replace spaces indentation with tabs on rk3229-xms6

Shawn Lin (1):
      ARM: dts: rockchip: Remove cap-mmc-highspeed from Omega4 sdmmc0

Weihong Guan (1):
      ARM: dts: rockchip: Add virtual and hypervisor timer irqs to rv1103b

 .../devicetree/bindings/arm/rockchip.yaml          |  14 +
 .../devicetree/bindings/soc/rockchip/grf.yaml      |   6 +
 arch/arm/boot/dts/rockchip/Makefile                |   7 +-
 arch/arm/boot/dts/rockchip/rk3066a.dtsi            |   2 +-
 arch/arm/boot/dts/rockchip/rk3229-xms6.dts         |   4 +-
 arch/arm/boot/dts/rockchip/rk3288-miqi.dts         |   2 +-
 arch/arm/boot/dts/rockchip/rk3288-tinker.dtsi      |   2 +-
 .../boot/dts/rockchip/rk3506-luckfox-lyra-plus.dts |  31 ++
 arch/arm/boot/dts/rockchip/rk3506-luckfox-lyra.dts |   9 +
 .../arm/boot/dts/rockchip/rk3506-luckfox-lyra.dtsi | 123 +++++
 arch/arm/boot/dts/rockchip/rk3506-pinctrl.dtsi     | 594 ++++++++++++++++++++
 arch/arm/boot/dts/rockchip/rk3506.dtsi             | 614 +++++++++++++++++++++
 .../dts/rockchip/rk3506b-luckfox-lyra-ultra.dts    |  31 ++
 .../dts/rockchip/rk3506b-luckfox-lyra-zero-w.dts   |  23 +
 .../boot/dts/rockchip/rk3506b-luckfox-lyra.dtsi    |  99 ++++
 .../boot/dts/rockchip/rk3506j-armsom-forge1.dts    | 223 ++++++++
 arch/arm/boot/dts/rockchip/rv1103b-omega4.dtsi     |   1 -
 arch/arm/boot/dts/rockchip/rv1103b.dtsi            |   4 +-
 18 files changed, 1781 insertions(+), 8 deletions(-)
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506-luckfox-lyra-plus.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506-luckfox-lyra.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506-luckfox-lyra.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506-pinctrl.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506b-luckfox-lyra-ultra.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506b-luckfox-lyra-zero-w.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506b-luckfox-lyra.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rk3506j-armsom-forge1.dts




