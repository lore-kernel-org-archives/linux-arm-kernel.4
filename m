Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0F3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M2DznsbJ;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LcJMfxKs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=++rH0/012y6T0UpJ6Adk2jYsjDW3PvB5CxE5lKB0HKE=; b=M2DznsbJyuRH8MyJsqa8kkypuP
	6lPpyfPxTZlVQUI7IBNdH8UG4rdbIhKwRjCxcd/eNMK3Xv/2h7dmQv23MUsPHqp7QT+LA01PkrXHm
	EyuhpNyXdFdOWNkwQxWiAVFK9VG4rhVuiquC2GuaXs+3EzE2+mS03+X7mRphBQOF6GZQFaliLxmbH
	rfdsAjLD75zi6cbGSLwgfRClxdcEpy0r92eQmqjtltaW45Y7ToP8clL4Ewl8kIv+goeaE+J1VGRW5
	AmmoS5JZZBOElHJB9ZPR5X5OIlBz6ZDwjXYj3H9qAQ0YfBYAMDFnazAoMH1eI3YIWumDl3h7bS8cc
	7QIDN3oA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUYw-000000051KU-2TSI;
	Mon, 07 Dec 2026 08:59:10 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUYt-000000051Ja-2iFy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:59:09 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1849178f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 00:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1796633945; x=1797238745; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=++rH0/012y6T0UpJ6Adk2jYsjDW3PvB5CxE5lKB0HKE=;
        b=LcJMfxKsawxTNGDHL8bq+UAUQFOv7tTxOL+F4/xXikvtxBDaICMmXVQg/rmvmB0lI1
         VP9Rc0xEtGyHPaslC5FwvGa0qUXAkxm8jbqiKsocR/BWSq1aN3aruytO4w213+UQXQBD
         l5p7uin/ZJZuzfGG2ZeuYob824f1TSFJ05MzzLj20zn/iW+aGWg7zUC4pIzVsujUIYwo
         BXlk/G7/hdKjdSyvsD1CUF0PzMJ9KJNjjjGb7YosF80A2VJNPUNZR5sJKwGmLNukKHQ2
         Cc4X50EXNDOoEK3qbU6P7GJikmmFrEfC3W5G/UMHSlNb4beglcEqT3dnY71R9QEQwWww
         o8Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633945; x=1797238745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++rH0/012y6T0UpJ6Adk2jYsjDW3PvB5CxE5lKB0HKE=;
        b=lqvkW0hZPy7SPgoCtHL2dbRKmouI+/nmyeisnVEnxCx1yEnRfMu0k6wkK6lF+TzIwz
         vVEztu8zEocHiICukUHysicD33Wnhqi7qh1x8io+9qDXbMSOFwSDq6TlKwrtFzQ+Cipl
         fChgv9XrMO6U50n7ucXZ+5N/TWE5ADSw2eOyzkLa1BfWUy2dm8Oa4/5t5XeJdv1FTzMM
         ZWSgqHOBSve91Ptxu/FSMsPQUQnSStZw6vdNTYiixtKbl+Xon1V/M1PyfeBBw2vMvnZW
         flhF2DpFtuRPC/exYHYQ9ro4fKufhUjZUe6+CSl9beJLVld1EreYAYQJa8W2f2M03SXQ
         FZSQ==
X-Forwarded-Encrypted: i=1; AL+hErFvSWAeQo+dmxv3Dt2x9OOVRlNa+Z9KFMVlE4nR5p5Eo4j0PeS6kfz5C7B4Yk02/l39qWNQ3xvC/4+nH9w7zNBf@lists.infradead.org
X-Gm-Message-State: AB4q+uFgstm1MZIC4CRC8TDtJ4q5zoF7P+Y0UnDdVevRq7BofiLwo7nh
	x0BbYEEBZa9SnQD3J/UwUOZMCIdoCrxVGSUtum3l5Xgmy8DYXbhy30AcQpF8gxpQR5Q=
X-Gm-Gg: AZFdTZc9k1cm/Dh3717zh6p5+R+RW1vMgSwhnjEbtZl0zkjypymBjAGY03RE3PIKVQx
	XR3FP4JbuSRZc79ZLjYwUI+xhhbRhanuliVFEFD/GRABAg2J6dQsMgScFOfq5XLPXfC4/O23mhw
	83q69xniuuClSDA/uxabMOalURIDn152Mv4zOvij80Tmv12Sp1DFdvAjdvYmp8XpPiCDaqLI4A4
	9CVDXqzsC1bnl7vAkheeZjb59462Jrbe7bXeeQlALkOTDimYW7nGJmufKpnu1VWQZeeMuZMey/B
	MufRB/rp9KjLBNQmJP/Phw/pBNtE/MKKzSUaCgrl3Ep2sBBiX03J2LMm5hq+sCVjyQH1R9o6xgJ
	Alc/sRev61be+7OF8KjdJrmDxK1eDTFVyUShwMAoadqMlKBGt1ucbN8huEVeJqXYYyXdCUnj8hc
	QEZefT9EbpEDvyghnhqMgQJ3HITd0wAo8I0BGlsiov5748u4y2TMOMO1c/aTJYUKya4XwCmNE7/
	76nDppTq5C2M5kMHG7YNJx89p6VMv43hSWEhPIjuTvXZladj+iSXp6UT8UzKlXDL3z5rsQ2OPQB
	Z1zmG8c1Jc9pR0ASn9LSM0qVqBIbld1mS2RdVH6B5PaTQsrScHE/rIH6FB7N
X-Received: by 2002:a05:6000:2c13:b0:494:bf39:21a5 with SMTP id ffacd0b85a97d-4d1e8611ea0mr18060012f8f.10.1796633944618;
        Mon, 07 Dec 2026 00:59:04 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm22505161f8f.54.2026.12.07.00.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:04 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>,
	Qin Jian <qinjian@sunmedia.com.cn>,
	soc@kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Andrew Gaylard <ag@ffroot.co.za>
Subject: [PATCH v6 0/6] ARM: sunplus: add Tibbo LTPP3G2 board support
Date: Mon,  7 Dec 2026 10:58:42 +0200
Message-ID: <20261207085848.397481-1-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005907_796755_28CB915F 
X-CRM114-Status: GOOD (  17.49  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Tibbo LTPP3G2 is a board based on the Sunplus SP7021 SoC:
https://tibbo.com/store/tps/ltpp3g2.html
It is the platform that underpins Tibbo's industrial IoT products.

This series adds board support:

 - Patch 1: vendor prefix for Tibbo Technology.
 - Patch 2: document tibbo,ltpp3g2 compatible string in the SP7021
             board binding.
 - Patch 3: add device tree nodes for SP7021 peripherals that have
             drivers (PWM, watchdog, eMMC), plus a label on the
             gpio-leds node so board DTS files can override it.
             Also: move memory@0 to the DTSI (512MB is fixed in the
             SP7021 package), and remove unused board-specific pinmux
             nodes (emac_pins, sdcard_pins) from the DTSI.
 - Patch 4: enable SMP via PSCI 0.2 (SMC) on the SP7021.
 - Patch 5: add the board DTS for the LTPP3G2, covering eMMC, a bit-banged
             I2C bus, PWM, watchdog, and two GPIO LEDs.
 - Patch 6: update sp7021_defconfig to enable the drivers used by the
             LTPP3G2 and correct a few defaults.

All six patches are acked: patches 1 and 2 by Conor Dooley, patches 3
to 6 by Qin Jian (SP7021 platform maintainer). SoC maintainers, could
you perhaps take this series through the soc tree?

Tested on LTPP3G2 hardware on next-20261204.

Changes in v6:
 - rebase on next-20261204
 - collect the Acked-by tags from Conor Dooley and Qin Jian
 - use the usual subject prefixes: "ARM: dts:", "ARM: sunplus:",
   "ARM: configs:"
 - patch 6: put sp7021_defconfig in "make savedefconfig" order, and
   drop CONFIG_ARM_PSCI and CONFIG_NVMEM (both are selected by other
   options); the resulting .config is unchanged

Changes in v5:
 - fix a problem reported by sashiko-bot:
   - update patch 3's commit message to explain the removal of emac_pins
     and sdcard_pins (unused board-specific nodes not belonging in the
     SoC DTSI) and the move of emmc_pins to the board DTS

Changes in v4:
 - fix problems reported by sashiko-bot
   - fix PSCI method: use smc (confirmed by boot log: "SMC Calling Convention v1.0")
   - move board-specific mmc0 properties (bus-width, non-removable, etc.)
     from the SoC DTSI to the LTPP3G2 board DTS
 - fix similar problems, i.e. nodes that don't belong in the DTSI
   - move emmc_pins pinmux node from the SoC DTSI to the board DTS
   - remove unused emac_pins and sdcard_pins from the SoC DTSI
   - move memory@0 to the SoC DTSI (512MB is fixed in the SP7021 package)

Changes in v3:
 - fix problems noted by Krzysztof Kozlowski
   - put the Tibbo vendor prefix in correct alphabetical order
   - remove bootargs from chosen
   - name DTS nodes correctly
 - fix problems reported by sashiko-bot
   - add tibbo,ltpp3g2 compatible string to sunplus,sp7021.yaml
   - rename i2c_tps to i2c
   - rename system-led to led-0
   - rename sg-led to led-1
   - add the missing pinmux node: pins_uart3
   - fix pins_i2ctps: use SPPCTL_PCTL_L_OU1|ODR, not L_OUT|ONV|ODR
   - fix pins_btuart: remove SPPCTL_PCTL_L_ONV from BT UART RTS
 - don't disable CONFIG_SMP, instead enable CONFIG_ARM_PSCI
   and add psci to sunplus-sp7021-achip.dtsi
 - increase i2c-gpio,delay-us from 1 to 5

Changes in v2:
 - fix issues spotted by sashiko-bot.

v5: https://lore.kernel.org/all/20260924164922.117236-1-ag@ffroot.co.za/

Andrew Gaylard (6):
  dt-bindings: vendor-prefixes: Add Tibbo
  dt-bindings: arm: sunplus: add Tibbo LTPP3G2 board compatible string
  ARM: dts: sunplus: add PWM, watchdog and MMC nodes to SP7021 DTSI
  ARM: sunplus: enable SMP via PSCI on SP7021
  ARM: dts: sunplus: add Tibbo LTPP3G2 board
  ARM: configs: sp7021: fix defaults and enable existing device drivers

 .../bindings/arm/sunplus,sp7021.yaml          |   2 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   6 +
 arch/arm/boot/dts/sunplus/Makefile            |   5 +-
 .../dts/sunplus/sunplus-sp7021-achip.dtsi     |   9 +
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    |   4 -
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 193 ++++++++++++++++++
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi |  74 +++----
 arch/arm/configs/sp7021_defconfig             |  30 +++
 9 files changed, 276 insertions(+), 49 deletions(-)
 create mode 100644 arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.53.0


