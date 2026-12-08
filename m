Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9A9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PSP2woBE;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=pbR8FzoK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fSxSYjR0G01ozYyzumOK7qg797d3+vVOKOrDbaxM2pU=; b=PSP2woBECtznqTvND/K2iOX4li
	g3z5b3qOj0qbhmPTiVwJOyOiGtn20rGdmvjZqjjuRAx8Yi4wybQQUdAb+H4bDfP5evcLOmz4rxVAo
	UbNh5YUFpfZneqZ8oewg+Yu+6f95xpf811boUKixn+kxJ0pspDXeD5b+G+JrDyeCczaWr/FK0dWrZ
	qFAgcl/sMa/jKbcfwacSARWypWuqc8Tif5iWFlRmqg01em6/n4xCCmk3JlUxJ3A655kAsEt3vAZQy
	NaUe60ImeHRgue7lma/KOb8zmJ3GCHisnvPnkizKPOhI1j9lYWnOajd5780CD1xx09CDOVG9PECiq
	E/avAxJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasWT-00000008ltA-1TFW;
	Tue, 08 Dec 2026 10:34:13 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasWP-00000008lsR-3tfY;
	Tue, 08 Dec 2026 10:34:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:In-Reply-To:References;
	bh=fSxSYjR0G01ozYyzumOK7qg797d3+vVOKOrDbaxM2pU=; b=pbR8FzoKUFaojrXZ218lqPGUzm
	wbSmXbANdCd0ynng9pWDXj6D9aPVzT3VrS+oxXQuFDm2Ht//zd+JAeHOF3b7Cxm3KkiZs5Ok7Vkhe
	LRvAl98IBRCPyTmor0Gd523kazMXR1ICdBiR1yMrVYotQ1hGihK0JH9MUJs+jF8VfPOqfPT/wSZaV
	R+/E6QJXmDkIa6ISaQJeSvS6lCZv97F4LvrWf1sz0nItKHkY87ELPzfFX6p2R9FeUkyllvaWZH/ga
	Jn11i+ulD5JepdNlI7Tu3Fub4vSv4ksodFEvXhlSIuDLpKZhw4jJY5lQIHZ9SVyHHGE9DbHH/tqJC
	snAEN38Q==;
From: Heiko Stuebner <heiko@sntech.de>
To: arm@kernel.org
Cc: soc@kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] Rockchip dts64 changes for 7.5 #2
Date: Tue, 08 Dec 2026 11:34:06 +0100
Message-ID: <xsEQq-QpSdeml0THAvavCQ@sntech.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_023410_292116_B9CB0F8D 
X-CRM114-Status: GOOD (  13.91  )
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
X-Spam-Status: No, score=-21.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi soc maintainers,

please find below a 2nd part of Rockchip dt changes for arm64
for the next merge window.


Please pull.

Thanks
Heiko


The following changes since commit 30eb5fd93649928b9e4149d24fa182c8521fdc20:

  arm64: dts: rockchip: Enable all CPU OPPs on Kobol Helios64 (2026-11-13 2=
1:35:29 +0100)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git =
tags/v7.5-rockchip-dts64-2

for you to fetch changes up to e42edb4815efdd4bc402d99c409ae494d0f52c53:

  arm64: dts: rockchip: Add rk356x eDP controller and phy nodes (2026-12-04=
 14:45:29 +0100)

=2D---------------------------------------------------------------
New boards: Forlinx OK3568-C on Forlinx FET3568-C SoM, FriendlyElec
NanoPi NEO3 Plus, Axelera Embedded 111c

New peripherals: RK3566/RK3568 eDP, DFI (DDR load monitoring) on RK3576

And of course a number of board-specific bits and pieces.

=2D---------------------------------------------------------------
Alexey Charkov (4):
      arm64: dts: rockchip: Describe the Type-C port on RK3576 EVB1
      arm64: dts: rockchip: Describe NanoPi M5 Ethernet PHYs by their ID
      arm64: dts: rockchip: Drop NanoPi M5 PHY reference clocks
      arm64: dts: rockchip: Enable ALDPS on NanoPi M5 Ethernet PHYs

Chris Morgan (2):
      arm64: dts: rockchip: Add cpu-idle-states for RK356x
      arm64: dts: rockchip: describe PCIe RTL8111 ethernet on Indiedroid No=
va

Coia Prant (5):
      arm64: dts: rockchip: fix GMAC clock parents on 9Tripod X3568 v4
      arm64: dts: rockchip: fix GMAC clock parents on Graperain G3568 v2
      arm64: dts: rockchip: fix GMAC clock setup on BPI-R2 Pro
      arm64: dts: rockchip: fix GMAC clock parent on Photonicat
      arm64: dts: rockchip: fix modem power supply topology on Photonicat

Damon Ding (1):
      arm64: dts: rockchip: Add rk356x eDP controller and phy nodes

Dmitry Yashin (4):
      dt-bindings: arm: rockchip: add Forlinx FET3568-C
      arm64: dts: rockchip: add Forlinx FET3568-C
      arm64: dts: rockchip: add Forlinx OK3568-C
      arm64: dts: rockchip: add FIT-PCIE-SATA overlay

Heiko Stuebner (1):
      Merge branch 'v7.5-shared/clkids' into v7.5-armsoc/dts64

Igor Velkov (2):
      arm64: dts: rockchip: Name the GPIO lines on Kobol Helios64
      arm64: dts: rockchip: Enable SD UHS-I modes on ROCK Pi 4

Jan Sch=C3=A4r (1):
      arm64: dts: rockchip: Enable HDMI RX for Orange Pi 5 Ultra

Jonas Karlman (2):
      dt-bindings: arm: rockchip: Add FriendlyElec NanoPi NEO3 Plus
      arm64: dts: rockchip: Add FriendlyElec NanoPi NEO3 Plus board

Krzysztof Kozlowski (1):
      arm64: dts: rockchip: Correct double space in rk3576-anbernic-rg

Leonard Lausen (1):
      arm64: dts: rockchip: Fix GPU domain supply on NanoPi M5

Midgy BALON (1):
      arm64: dts: rockchip: describe the Ethernet PHY LEDs on rk3568-rock-3b

Nicolas Frattaroli (4):
      dt-bindings: clock: rk3588: add PCLK_DDR_MON_CH clocks
      dt-bindings: clock: rk3576: add more DFI clocks
      arm64: dts: rockchip: add dfi clocks on RK3588
      arm64: dts: rockchip: add DFI node to RK3576

Patrick Barsanti (3):
      dt-bindings: vendor-prefixes: Add Axelera AI
      dt-bindings: arm: rockchip: Add Axelera Embedded 111c
      arm64: dts: rockchip: Add Axelera Embedded 111c

Pufan Jin (2):
      arm64: dts: rockchip: add USB-C PD support to LubanCat 4
      arm64: dts: rockchip: add USB-C DP altmode support to LubanCat 4

Tim Surber (1):
      arm64: dts: rockchip: Fix HDMI RX 5V detection pin on CM3588 NAS

 .../devicetree/bindings/arm/rockchip.yaml          |  13 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/rockchip/Makefile              |   8 +
 .../boot/dts/rockchip/rk3399-kobol-helios64.dts    |  74 ++
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4.dtsi |   7 +-
 .../boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts  |  96 +++
 .../boot/dts/rockchip/rk3568-9tripod-x3568-v4.dts  |   4 +-
 arch/arm64/boot/dts/rockchip/rk3568-bpi-r2-pro.dts |   4 +-
 arch/arm64/boot/dts/rockchip/rk3568-fet3568-c.dtsi | 332 +++++++++
 .../dts/rockchip/rk3568-graperain-g3568-v2.dts     |   4 +-
 .../rockchip/rk3568-ok3568-c-fit-pcie-sata.dtso    |  16 +
 arch/arm64/boot/dts/rockchip/rk3568-ok3568-c.dts   | 566 ++++++++++++++
 arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts |   4 +-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts    |  34 +
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi      |  61 ++
 .../dts/rockchip/rk3576-anbernic-rg-vita-pro.dts   |   2 +-
 arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts   | 150 +++-
 arch/arm64/boot/dts/rockchip/rk3576-nanopi-m5.dts  |  16 +-
 arch/arm64/boot/dts/rockchip/rk3576.dtsi           |  13 +-
 .../dts/rockchip/rk3588-axelera-embedded-111c.dts  | 810 +++++++++++++++++=
++++
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi      |   4 +
 .../rockchip/rk3588-friendlyelec-cm3588-nas.dts    |   4 +-
 .../boot/dts/rockchip/rk3588-orangepi-5-ultra.dts  |  17 +
 .../boot/dts/rockchip/rk3588s-indiedroid-nova.dts  |  15 +
 .../arm64/boot/dts/rockchip/rk3588s-lubancat-4.dts | 172 ++++-
 include/dt-bindings/clock/rockchip,rk3576-cru.h    |   6 +
 include/dt-bindings/clock/rockchip,rk3588-cru.h    |   4 +
 27 files changed, 2416 insertions(+), 22 deletions(-)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3528-nanopi-neo3-plus.dts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3568-fet3568-c.dtsi
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3568-ok3568-c-fit-pcie-s=
ata.dtso
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3568-ok3568-c.dts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-axelera-embedded-11=
1c.dts




