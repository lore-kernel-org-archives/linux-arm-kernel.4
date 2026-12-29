Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D950606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 13:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jdpl0AIN;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MCwKNmYA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/xLRP9alKPNm/90etDXDTTE8rW22ZTjorWqMSqV/EKQ=; b=jdpl0AINpDmgYADpYgr8gV0LCV
	OZw4DczHlS1XiVHT1mpCK7K0f/h5pZ555BmbsPt4zmVjJMSyulpmlvlzWwzi1N+XyYllCw/t+Wzr7
	cb0XZ8aMyt6zmC95wTJbjhvDE/Qz2BOlfDF/LsvxxGBYcZty9PPRxyA0RkupW+yOmo4SbQ6k4GjVW
	EDaB72Wd6YuPplUE9SqvVvZZRXSQ6DvylI3qAErIpP46gsk4DoKTb0GvJ1C+W4MmzzS0vlEKFQY6r
	nir2HPSfrV4DTm6CnRnD/4kTx7Fs45DapH2AHuwFbMxnMjcVdapMtoh6qiObXHQDZIxxxGUORKeSK
	q0LLwdjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXbq-0000000425r-3L9R;
	Tue, 29 Dec 2026 13:51:26 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXbn-0000000425W-2DTg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 13:51:24 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38aa42d64daso10524292eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 05:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798552282; x=1799157082; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/xLRP9alKPNm/90etDXDTTE8rW22ZTjorWqMSqV/EKQ=;
        b=MCwKNmYAPi55ZgZ13QwJ8h5lug7nXkPfYUrKRID0GQiTsAIpRqbwVufwg0F7Gywv8b
         Q2hxY92hQjgH38P/D4JAcG5/R94Oqjm5ZURY0+Jz++JSnnjiEbIuI3KSFE+JrU+aqBsb
         1zanFWRV4FKt0DAtkM4op5Rc+cktV+Hq5xP4vWoS8pwgdG0dahsuaGHdW3jzyp5DjBZ9
         8/j5mG86RoYEE3p9oGLOYtPtfUWOVAZ87lwepKtepM/W/NQnHKBcvpbVZZgQLPbNpR/u
         Bcc+4ucUFurNal1eJILM0L+P6mSOfB+PGqq5vVhp13KwOrnwak6T9b8E80EW3xd2awHy
         UhVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552282; x=1799157082;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/xLRP9alKPNm/90etDXDTTE8rW22ZTjorWqMSqV/EKQ=;
        b=Pwpr6WWjWl/dSDf0bMFhMEBV+PXYb0/yiRAUaR0vxKemPNe+p1R1yxEe5xsCv5vpcA
         aExjy9Lqnl1Lr760C9NN+rwrGEjUBXsTZ1C3J+pvXZVG3GqaXfVikueik0+ngMywgi4W
         6zWIYkFoHLl2fqgHojRTlbRDZhNIqH6e77Dhqg7rKjRZYLwXutR1daG0A83to2cttpB4
         RSxDrl4N9f7uqJseET6THRRmR6FH3oiAVcRSIVQF+OGVjGb6dfy+9Xhun7T96da6iQvc
         YfK1y6z/oH1A1H4XFLDMIyTNsMNSHlfsPjgGCFEOxQhx9UmeK62RsQ9dgKPl4UaA9ad3
         M8gg==
X-Forwarded-Encrypted: i=1; AL+hErEiRbfQbHQyk70u7wjgUCWPDeA9bauaw9yuwdPrJvssSKPcz7DIjFlIRL8tz7CAB8w9SgHyaMYYBqF8za7Dx3Lm@lists.infradead.org
X-Gm-Message-State: AB4q+uEQ+cMf/88jkhbRVgg/ntRu3XWKgcT8IVlERKIrj2XH1XtkHPcT
	HRJBWoW+F5P0ykCzEJxqt+GG25YXv8gT8NkNe+WKSsHtIFC/Jzd2AGIUHUghHichRiU=
X-Gm-Gg: AZFdTZds2/YsQRplqxM30wcsF0N6YwPu6xtHGAeKM3EgH/j1dHNSo7xYI80BL3cAKVt
	z21ZVHLUexP/ULXivZKF3vRvI/JzYhNo8zuSDghWNXOIyMK8nPV32ddwa+ItoaRHikcLyHLZxdx
	/kt5FIjOECrar6jT6W7RxQVNWp9WQ1QcNxHQHFYVNleh0XDJBIZ3odky8K8Sc+53u/+G10BUDvX
	BdxkIBtEZ4CUIC4wX7yqo0UsxODzz/skJFVvTt3lLv5VVW4SHfgh8OqXLaCpPxF+OPBpOfhFsfq
	vE28PqTV+h+wHTW22vQCTTsmn5UlLPG9kUSQvlPRsYMUDgxKl0ViQMh+JGTMDY4cNrnmtu4g2+q
	mzF11wTNXtUw+qmpYSRxkMfIWwSBb5fL9iSe9jtQFwbJSg5mJrEix0yt+ifA+ym1cCil6wwYtec
	NKXFtgGX5aGE21sGhoEDOsWOdUSOoGQXLmQdPFRSL5CbR8Le7kQB5RASwWrxUtLHHc0mI13T6vU
	FqgIDwPz1Dt8I8ttP54Ar2Db/S+tmJx4YXWnmYsx+4J/O7ZaqWkpikYeK8GAfvz93tVcgvjTyxZ
	rn+hon7q2KjQrx/JZ7qbMKyqb8YYTNTdfdUGBFaTf6pjK/u+jU70sNG6F2Ms3wvzX3ITyG8xz34
	FDGmV
X-Received: by 2002:a05:7300:80d6:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-38b183470famr36660737eec.13.1798552282444;
        Tue, 29 Dec 2026 05:51:22 -0800 (PST)
Received: from localhost ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm63428700eec.28.2026.12.29.05.51.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:22 -0800 (PST)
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
Subject: [PATCH v8 0/6] ARM: sunplus: add Tibbo LTPP3G2 board support
Date: Tue, 29 Dec 2026 15:51:01 +0200
Message-ID: <20261229135107.209293-1-ag@ffroot.co.za>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_055123_575987_F83AB5AC 
X-CRM114-Status: GOOD (  24.42  )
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
were dropped in v7 because those patches changed. Qin, please could
you take another look at them?

Tested on LTPP3G2 hardware on next-20261221: PSCI/SMP (4 CPUs), eMMC,
watchdog, GPIO LEDs, and the PWM buzzer as a pwm-beeper. The I2C EEPROM
sits in a socket for the user to fit, and was not fitted on the test
board, so its node is untested. I don't have a Demo V3 board, so I
checked its DTB with dtbs_check and compared it with the v6 DTB.

Changes in v8:
 - fixes for the sashiko-bot review of v7:
   - patch 3: keep the label of the Demo V3 LED next to color/function,
     so that its sysfs name stays system-led
   - patch 5: drop disable-wp from the eMMC node: it does not apply to
     eMMC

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

v7: https://lore.kernel.org/soc/20261229130311.189856-1-ag@ffroot.co.za/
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
 .../dts/sunplus/sunplus-sp7021-demo-v3.dts    |  23 +++-
 .../dts/sunplus/sunplus-sp7021-ltpp3g2.dts    | 119 ++++++++++++++++++
 arch/arm/boot/dts/sunplus/sunplus-sp7021.dtsi |  82 +++++-------
 arch/arm/configs/sp7021_defconfig             |  34 +++++
 9 files changed, 222 insertions(+), 60 deletions(-)
 create mode 100644 arch/arm/boot/dts/sunplus/sunplus-sp7021-ltpp3g2.dts


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.53.0


