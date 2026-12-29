Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB34606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2s5F/IG7;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Mzd/bIQz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IMwQ4E+83fkY/NAoPPI3s3Z8j/xG0LIpckI3A4f5dmQ=; b=2s5F/IG7AGB1AddaCAMGePET6X
	k/j9cE6PBiCcOHQpA1SNOHlXg5RqzWM77s6STZEZ45uY4MwtbGoI9sDNinMXbfDxoWZccfvAE3oYX
	+7vIM9jnkuHgv2A+gPqW30FKvZdrCt+2hjiNh6EUkAjUCwBM9obtA323Ks6FBjQY0NVZb1nIcuXHP
	25rkx7wedpElSU8ImN2UMGtT4XBiWaS891bLFHgQipJOTM71XkUKA8+d3Tt5Nq8rYhsiPA8Snb5/s
	PIYoS8kuqA9wC3bsLaq3ALaLmsNq2RIR8Xet7LI2sotyLO4PNDop9pWcOY/S35QNQ1JsukFXWnOfz
	ZY0WDEgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWrS-00000003z0G-1YCN;
	Tue, 29 Dec 2026 13:03:30 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWrO-00000003yzp-44n4
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:03:28 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-ce48a9322f6so1105150a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798549405; x=1799154205; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IMwQ4E+83fkY/NAoPPI3s3Z8j/xG0LIpckI3A4f5dmQ=;
        b=Mzd/bIQzS6eb7D2AlH3Q3qDi//yB4wHmyvn7T6n3bZu9a1Yu9xOOd3el72i7Xt01v1
         IXLN1Xt6TuE9uZxOwFqrDjJ2R892Oa1PhkBoycp220eP2RpDw2JnRB1i5+/1MZ0phptn
         X8nrgs3nMbMCME9pJS+mRRQvAqDG0N+HsIHiAqdXr3O7T4oz/gB8TmpB1c7RZshwH3iZ
         UPT1fC0x2AwREbJf5tyz6Fmj+lpeJmgRprOOG3X955WxoD2Fx1Kd1mCVtAVn3wumqYv9
         CdFWsXXwS2yzd33rTFAKn75/RQVXzRW0oYzk5Xdq/SCmt0esaC9Ec19AQctWglg+I/d5
         ZtJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549405; x=1799154205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMwQ4E+83fkY/NAoPPI3s3Z8j/xG0LIpckI3A4f5dmQ=;
        b=JEWIhD8Mr1SDFnHNxAmG/TQskasnWvJniFbb0Ug3x5+KdLvXk/N3zaQ1DL9pzJ6Z6J
         D+F9sxj5L9azEMgV8cBGLyH4aWHY0RbwoqM6fEXDxdBmvZytHD4niTsKQqhH6Y+Ti+/A
         Gsc7+xbabsFZcl723jrmboJ8o7ZlxTuqMX71Fx49/x73OC/N4B/rW1/nIHYpQL8e5GUM
         3t/CdAuYSpWvZEcQ4xjzs2F+cEonbG8gmfhpkIOGaGIqRpVfm7DQZ4B83uroMojlUOwY
         7HYqj1CzADQnZka+AEmM6ZzwhC7l+U5UrqKBcRCupfPV/NtUbAW3e6iM9Tiqhyw4oPgq
         Xl7w==
X-Forwarded-Encrypted: i=1; AL+hErFwY3ecvHPQtMOZxhykrxjs2JpYb3I38Bb8t0gQI/YfTYw5sgR6czspb5Muo0XLTXE/VhqDngSkY5+idGksATra@lists.infradead.org
X-Gm-Message-State: AB4q+uE6asxITjV5iUMcqgKRD2poupmg9O6UNBE7FyG6SkZz0VlUkQNk
	+kk30yQOH1C/8gl7w4MkEwYfjc9IUA5VizAcFs7utsrz/BCUl2LEtGQubEDwHb+UWY8=
X-Gm-Gg: AZFdTZdzI3VvLdR0TxFdNkwZWYNGy/R9UPvDBWpxLDIxl7novemrXmPo1Pb3fvmOmUj
	WeUe1OXNwxWVcUvXgdzZmAc1KjErg/czHwIqODHdIXuDIBEvUszrFVf67w+WAs7nEBxTBpNCNYf
	Joq5XJIHsLCMvlGYoDH4ezdMRHCWuDE8eH7CEZOlwjxI2VkH/emdZeVy3CLtwsB1GqXfjas1RNu
	ZFx56HCY+wcIj18dTrwbzNgi29UcE4FCPy0zvCRSgGaIlV+VPy1gX+J3TP3RDk41ZUO9othG6Ax
	SdsHvhLxuCaDWJlW4lILEgFVoDEkWIEz7SWUqZZY3WbpWjL18Ni6KQz0j0/lQaHDGfUcoozjw5N
	M2KSmJUOJj4HOQLjFt2Zit3+3pfp+UtStKfrFfQ0Z6mJe5izoXAJdlwV/BQFj7mh1EPWA2SBbiI
	CBjvrB7JpNW6KBFX2MVoE2QW3wJOxV8DwCtWcqqkWiZWXrgdFkd52GYTLvLUYEEXv+nBdwU5tB/
	2LPISkHGJL/Vaa+kXbfhtywp1wtVTAdh+LShOhU53yX8YWjaiYDzUlPRIDM4/ESlwBsv6Uu+b3v
	BTTHGTfMG+KXlhHFZO5e9pnbUt8XE6Qg1b7ipAq3sPbf4pMhLkUsUf2zz19KGCIuhmKR43ok5w/
	qkUFA
X-Received: by 2002:a17:90b:4d86:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3bbbb4514ffmr16266407a91.20.1798549404837;
        Tue, 29 Dec 2026 05:03:24 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm26176353a91.15.2026.12.29.05.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:03:24 -0800 (PST)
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
Subject: [PATCH v7 0/6] ARM: sunplus: add Tibbo LTPP3G2 board support
Date: Tue, 29 Dec 2026 15:03:05 +0200
Message-ID: <20261229130311.189856-1-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_050327_067889_4286CECD 
X-CRM114-Status: GOOD (  23.56  )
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
             drivers (PWM, watchdog, eMMC).
             Also: move memory@0 to the DTSI (512MB is fixed in the
             SP7021 package), remove unused board-specific pinmux
             nodes (emac_pins, sdcard_pins) from the DTSI, and move
             the gpio-leds node to the Demo V3 board DTS.
 - Patch 4: enable SMP via PSCI 0.2 (SMC) on the SP7021.
 - Patch 5: add the board DTS for the LTPP3G2, covering eMMC, a bit-banged
             I2C bus, a PWM buzzer, watchdog, and two GPIO LEDs.
 - Patch 6: update sp7021_defconfig to enable the drivers used by the
             LTPP3G2 (now including the PWM and pwm-beeper drivers for the
             buzzer) and correct a few defaults.

Patches 1 and 2 are acked by Conor Dooley, and patch 4 by Qin Jian
(SP7021 platform maintainer). Qin Jian's acks on patches 3, 5 and 6
are dropped because those patches changed in v7.  Qin, please could
you take another look at them?

Tested on LTPP3G2 hardware on next-20261221: PSCI/SMP (4 CPUs), eMMC,
watchdog, GPIO LEDs, and the PWM buzzer as a pwm-beeper. The I2C EEPROM
sits in a socket for the user to fit, and was not fitted on the test
board, so its node is untested. I don't have a Demo V3 board, so I
checked its DTB with dtbs_check and compared it with the v6 DTB.

Changes in v7:
 - rebase on next-20261221
 - patch 5: describe the PWM buzzer with a pwm-beeper node
 - patch 6: enable CONFIG_PWM and CONFIG_PWM_SUNPLUS, and
   CONFIG_INPUT_PWM_BEEPER for the buzzer
 - drop Qin Jian's Acked-by from patches 3, 5 and 6, which have now changed
 - fixes for sashiko-bot's review of v6:
   - patch 2: mention in the commit message that I'm adding myself as a
     maintainer of the binding
   - patch 3: move the gpio-leds node and its pinmux from the SoC DTSI to
     the Demo V3 board DTS, rename its LED node to led-0, and use
     color:function instead of the label
   - patch 3: mention in the commit message that the Demo V3 LED is renamed
     in sysfs from system-led to red:heartbeat
   - patch 5: give the LTPP3G2 its own gpio-leds node, use color/function
     instead of label (the LEDs are now red:heartbeat and green:disk in
     sysfs), and drop the unused "sleep" pinctrl state
   - patch 5: drop the pins_gpio_nobinded hog and pins_bt_reset: their
     zero-flag GPIO entries had no effect; the bootloader doesn't route
     the L2SW LED functions to pins 30 and 39 on this board.
   - patch 5: put the MAINTAINERS entry in alphabetical order
   - patch 5: drop the uart1 to uart4 overrides and their pin groups: the
     UARTs are disabled, and two groups silently overrode the SoC DTSI's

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

v6: https://lore.kernel.org/soc/20261207085848.397481-1-ag@ffroot.co.za/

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
 .../dts/sunplus/sunplus-sp7021-achip.dtsi     |   9 ++
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    |  22 +++-
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 120 ++++++++++++++++++
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi |  82 ++++--------
 arch/arm/configs/sp7021_defconfig             |  34 +++++
 9 files changed, 222 insertions(+), 60 deletions(-)
 create mode 100644 arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.53.0


