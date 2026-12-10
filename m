Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504B0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CKI1v3Yz;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=TrV7cwGJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hBTe1omZ++SDfg+iLKanUTpgWDc9BzBIk45C2h+SwjI=; b=CKI1v3YzLoz9P31Py65LKXX1FL
	oVzyN7/ZMPZuKuMr/DSrnV1PvbqIDK9jUZljeSbNNjHsUwi1XkGh+MS/cmX6yfBWYI5mqJgzuhZ6p
	XPqMWEktuVz1sia2re8Flsij3jHmUrZnmcQmagDrRFnm4Y6Uy6hcWM384OfPOVSFYp0DRc3WKltKZ
	MmQJADNMwx5TWqBiUupjEu02GJC3zQQtj/kuIiwyKTzk8XNENDpvrJZjuJFKDqIkrOMZqeh0UBD4J
	r98Dy32Zl7bp8cH3EcN2TJIj2shrmhxiSLuFo9SSuFqEXvq/PoKW1Ve8BSIE3DxZceuIAsm3UTUlD
	WiNywMkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgPP-0000000FpdR-1HYR;
	Thu, 10 Dec 2026 15:50:15 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgPJ-0000000Fpbm-2pXl;
	Thu, 10 Dec 2026 15:50:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:In-Reply-To:References;
	bh=hBTe1omZ++SDfg+iLKanUTpgWDc9BzBIk45C2h+SwjI=; b=TrV7cwGJLvn9/Sm/ZtbMA/NqOO
	I41iTDKxgCRifOFy3O4JKkytb0L/fG1PISMzVlzgEg/nPOLlAN+rBbP67KagUCXRDcoFMQGg3ao+V
	R/+f2A1YqqBs1r9bae/p4YeOcPrb2zMBaBADfWgoK0+3WwoExOfRttyRdHKjRUncYAO+Oqyev6QKP
	Rl8nr/3e7+Fo32cv//xhwrPSEielU6hvTehriHBc1t7uIQQxAan/VJBHTdBVdbdFXYJrFUCRila+i
	ZlBCxN2ReQXpMpcB/K72wkm28xK6bs0l4dpwUjQ4HHJtTrioLKJXYpERVRqMNh5TE0f564YudsqsM
	ruLeiWpQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: arm@kernel.org
Cc: soc@kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] Rockchip dts64 changes for 7.5 #3
Date: Thu, 10 Dec 2026 16:50:07 +0100
Message-ID: <fL9-NARITYGgQ_Oui_-z2g@sntech.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_075009_718665_399B4F91 
X-CRM114-Status: GOOD (  16.23  )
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

please find below a 3nd part of Rockchip dt changes for arm64
for the next merge window.

And as we're on -rc7 (or close to), I think this should be all for
7.5 too now.

Please pull.

Thanks
Heiko


The following changes since commit e42edb4815efdd4bc402d99c409ae494d0f52c53:

  arm64: dts: rockchip: Add rk356x eDP controller and phy nodes (2026-12-04 14:45:29 +0100)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git tags/v7.5-rockchip-dts64-3

for you to fetch changes up to 3130811628a9e030116ea98c9802da48f3a0ba19:

  arm64: dts: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit (2026-12-08 22:34:00 +0100)

----------------------------------------------------------------
New board: Seeed Studio reComputer RK3576 Dev Kit, FriendlyElec
NanoPC-T6 Plus, ALIENTEK QuarkPi-CA2.

New peripheral: thermal handling for RK3308

A number of changes correct or add DP-altmode definitions for a number
of boards. And the usual bits and bops of per board changes.

----------------------------------------------------------------
Abduwaris Nurmemet (1):
      arm64: dts: rockchip: fix SDIO Wi-Fi on the Sakura Pi RK3308B

Arun Iyengar (4):
      arm64: dts: rockchip: Fix the order of the RK3588 AV1 decoder resets
      arm64: dts: rockchip: use rgmii-id for the Orange Pi 5/5B ethernet PHY
      arm64: dts: rockchip: add the SPI NOR flash supply on Orange Pi 5
      arm64: dts: rockchip: Add USB-C DP AltMode for Orange Pi 5/5B

Bob Hui (2):
      dt-bindings: arm: rockchip: Add ALIENTEK QuarkPi-CA2
      arm64: dts: rockchip: Add ALIENTEK QuarkPi-CA2

Cenk Uluisik (1):
      arm64: dts: rockchip: Enable Wi-Fi and Bluetooth on Orange Pi 5B

Chris Morgan (1):
      arm64: dts: rockchip: Add Battery Gauge to Anbernic Vita-Pro

Christopher Hoover (2):
      arm64: dts: rockchip: Add TSADC and thermal zones to rk3308
      arm64: dts: rockchip: Enable the TSADC on rk3308-rock-pi-s

Chukun Pan (1):
      arm64: dts: rockchip: enable Type-C for 100ASK DshanPi A1

Coia Prant (3):
      arm64: dts: rockchip: add rk3568 XPCS node
      arm64: dts: rockchip: add rk3568-photonicat RGMII PHY LEDs
      arm64: dts: rockchip: enable SGMII LAN port on rk3568-photonicat

Dang Huynh (1):
      arm64: dts: rockchip: Add CD GPIO to Orange Pi 5/5B/5Pro

Daniele Briguglio (3):
      arm64: dts: rockchip: fix LED colors on yy3588
      arm64: dts: rockchip: add GPU and NPU power domain supplies on yy3588
      arm64: dts: rockchip: use the I2S0 MCLK output gate for the yy3588 codec

Diederik de Haas (3):
      dt-bindings: arm: rockchip: Add FriendlyElec NanoPC-T6 Plus
      arm64: dts: rockchip: Move sound cards to board files for NanoPC-T6
      arm64: dts: rockchip: Add support for FriendlyElec NanoPC-T6 Plus

Igor Velkov (4):
      arm64: dts: rockchip: Lower the SPI flash frequency on ROCK Pi 4A/B/C
      arm64: dts: rockchip: Enable SDR104 on the ODROID-M1 SD card
      arm64: dts: rockchip: Add the watchdog reset to RK3399
      arm64: dts: rockchip: Keep the PCIe power of Kobol Helios64 on

Jiaxing Hu (1):
      arm64: dts: rockchip: Add Bluetooth to ArmSoM CM5

Ricardo Pardini (2):
      dt-bindings: arm: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit
      arm64: dts: rockchip: Add Seeed Studio reComputer RK3576 Dev Kit

Sebastian Reichel (11):
      arm64: dts: rockchip: Fix USB-C DP AltMode vdo
      arm64: dts: rockchip: Fix USBDP ports for LubanCat 5IO board
      arm64: dts: rockchip: Fix USBDP ports for Indiedroid Nova
      arm64: dts: rockchip: Add USB-C DP AltMode for RK3588 EVB1
      arm64: dts: rockchip: Add USB-C DP AltMode for ROCK 5B family
      arm64: dts: rockchip: Add USB-C DP AltMode for ArmSom Sige5
      arm64: dts: rockchip: Add USB-C DP AltMode for Gameforce Ace
      arm64: dts: rockchip: Add USB-C DP AltMode for RG-Vita-Pro
      arm64: dts: rockchip: Add USB-C DP AltMode for CM5-IO
      arm64: dts: rockchip: Add USB-C DP AltMode for Firefly ITX 3588J
      arm64: dts: rockchip: Add USB-C DP AltMode for RK3588 Jaguar

Sylvain LE FLOCH (2):
      arm64: dts: rockchip: Enable PCIe for the M.2 slot on NanoPi Zero2
      arm64: dts: rockchip: Fix the microSD's default sample phase on NanoPi Zero2

 .../devicetree/bindings/arm/rockchip.yaml          |   11 +
 arch/arm64/boot/dts/rockchip/Makefile              |    3 +
 arch/arm64/boot/dts/rockchip/rk3308-rock-pi-s.dts  |    4 +
 .../boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts  |   12 +
 arch/arm64/boot/dts/rockchip/rk3308.dtsi           |   70 ++
 arch/arm64/boot/dts/rockchip/rk3399-base.dtsi      |    1 +
 .../boot/dts/rockchip/rk3399-kobol-helios64.dts    |    1 +
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4a.dts |    2 +-
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4b.dts |    2 +-
 arch/arm64/boot/dts/rockchip/rk3399-rock-pi-4c.dts |    2 +-
 .../boot/dts/rockchip/rk3528-nanopi-zero2.dts      |   16 +
 arch/arm64/boot/dts/rockchip/rk3568-odroid-m1.dts  |    1 +
 arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts |   75 +-
 arch/arm64/boot/dts/rockchip/rk3568.dtsi           |    9 +
 .../boot/dts/rockchip/rk3576-100ask-dshanpi-a1.dts |   94 +-
 .../dts/rockchip/rk3576-anbernic-rg-vita-pro.dts   |  100 +-
 .../boot/dts/rockchip/rk3576-armsom-cm5-io.dts     |   88 +-
 .../arm64/boot/dts/rockchip/rk3576-armsom-cm5.dtsi |   30 +
 .../boot/dts/rockchip/rk3576-armsom-sige5.dts      |   78 +-
 .../boot/dts/rockchip/rk3576-recomputer-devkit.dts | 1169 +++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi      |    3 +-
 arch/arm64/boot/dts/rockchip/rk3588-evb1-v10.dts   |   92 +-
 .../boot/dts/rockchip/rk3588-firefly-itx-3588j.dts |   93 +-
 arch/arm64/boot/dts/rockchip/rk3588-jaguar.dts     |  182 ++-
 .../boot/dts/rockchip/rk3588-lubancat-5io.dts      |   32 +-
 .../boot/dts/rockchip/rk3588-nanopc-t6-lts.dts     |   39 +
 .../boot/dts/rockchip/rk3588-nanopc-t6-plus.dts    |   91 ++
 arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6.dts  |   39 +
 arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6.dtsi |   36 +-
 .../boot/dts/rockchip/rk3588-rock-5b-5bp-5t.dtsi   |   84 +-
 .../boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts  |   13 +-
 .../boot/dts/rockchip/rk3588s-gameforce-ace.dts    |   94 +-
 .../boot/dts/rockchip/rk3588s-indiedroid-nova.dts  |   33 +-
 .../arm64/boot/dts/rockchip/rk3588s-lubancat-4.dts |    2 +-
 .../boot/dts/rockchip/rk3588s-orangepi-5-5b.dtsi   |   92 +-
 .../boot/dts/rockchip/rk3588s-orangepi-5.dtsi      |   10 +
 .../boot/dts/rockchip/rk3588s-orangepi-5b.dts      |   88 ++
 .../boot/dts/rockchip/rk3588s-quarkpi-ca2.dts      | 1230 ++++++++++++++++++++
 38 files changed, 3827 insertions(+), 194 deletions(-)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3576-recomputer-devkit.dts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-nanopc-t6-plus.dts
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588s-quarkpi-ca2.dts




