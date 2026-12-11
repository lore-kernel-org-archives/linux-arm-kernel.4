Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A2A606A692
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 08:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yRUCMvVC;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=rET4Uw6R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RFjpvsBEQDrRhT7gUE4rg7DrkzWnfAjZYItoYj+zLq8=; b=yRUCMvVCdHuq8quANnM4xkMURi
	4zfshM+2Vwm4lGIzda1FCGMOMZlvur8LtMZ4Qhmfaaig5bX2lktlIHaCmka0VbEEgI72t2Mz0U4oG
	Vp5ghKBjTSRy2Cjzw425EJUthnFWAa90je1Z+SPTuYl804rmV+bszWw62zL4WM7XBI2ob/vJvYEQJ
	2XyJ7VU5QLBMk7vvrbOg5JxjzQRBYAJFDzRy+P/Rz1ATeWRHK59tr+6SGZ6bvH4i2sOeQ8lejRckr
	ZgAfyWNQsBD5wPfow7EgzDR8BgiVo+46KHEgtZWUKpY+ixnrjfJ+b90UU8ZbZkpkCqIxNYijAwGRp
	sx+eHrNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwP3-000000007N4-1qmL;
	Fri, 11 Dec 2026 08:54:57 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwOu-000000007Jo-0ZKt
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 08:54:52 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id CF9AF4015B;
	Fri, 11 Dec 2026 19:54:30 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796979270;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=RFjpvsBEQDrRhT7gUE4rg7DrkzWnfAjZYItoYj+zLq8=;
	b=rET4Uw6Rt+O7RsYdFYb0rSzOc2jyosn3tmmd3tCfucbnyBhn+zu3BK20cWCrIyaxtE4Ok8
	4WGL6ya6256/4u7yJsH7qudjzaQm7cBZE7WvPFo4dFpSet1Yke2gmRvY66PgbyrK+/DvYw
	za2t0dg8M4kxKdFHEXh1iOzquKjh257OAo+S+kdMBOuLS6vetS8Cna22tbEoZGuqeHFNpx
	y4VSWe3o4jsgxkoacvCf86sJBgOtAZ2B85mZ9zFBn4+thcJUjgoIeSfWAlp/2dWdob9lEq
	C/Va9jjwfSfgUDZykYSqZdxQcyUHUyNU+o+B7PNVqo3couk9co2q/BJk5HTTaA==
X-GPT-Reason: legitimate. The email is a technical kernel patch
	submission (Linux kernel development) which perfectly aligns with
	the personal/professional context of the recipient (alastair@d-silva.org).
	It contains highly specific technical data (device tree bindings,
	SoC registers, and commit hashes) and links to the authoritative
	kernel.org domain, which is consistent with the sender's identity
	and the content of the message, showing no signs of marketing, phishing,
	or scam tactics.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v4 0/2] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support
Date: Fri, 11 Dec 2026 19:54:28 +1100
Message-ID: <20261211085430.3084217-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_005449_272160_145DC01C 
X-CRM114-Status: GOOD (  10.45  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add initial devicetree support for the Xunlong OrangePi 4 Pro board
(Allwinner A733 / sun60i-a733).

This series enables the UART0 serial console, SD card (MMC0), the
AXP318W PMIC on R-I2C0 with all regulators and pin bank supplies, the
external HYM8563 RTC on R-I2C2, the 32.768 kHz RTC clock, and the
status LED. Audio, WiFi, USB, and Ethernet are omitted for follow-on
series.

This series is rebased on linux-next (next-20261209) and builds on the
following unmerged prerequisite series:
- [PATCH v2] clk: sunxi-ng: a733: Keep SCP firmware bus clocks enabled
  https://lore.kernel.org/r/20261112-a733-fwclk-v2@gmail.com
- [PATCH v4 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
  https://lore.kernel.org/r/20261203024338.13729-1-pmazzini@gmail.com
- [PATCH v9 5/5] regulator: axp20x: add support for the AXP318W
  https://lore.kernel.org/r/20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com
- [PATCH v2 0/4] serial: 8250_dw: Allwinner A733 UART support
  https://lore.kernel.org/r/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com
- [PATCH v3] dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733
  https://lore.kernel.org/r/20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com
- [PATCH v7 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support
  https://lore.kernel.org/r/20261203-a733-cubie-a7s-dt-v7-0@gmail.com

Tested on OrangePi 4 Pro V1.3.2:
- make dt_binding_check and make CHECK_DTBS=y pass with zero warnings.
- Boots cleanly to /bin/sh over UART0 (ttyS0 base_baud = 1500000) with
  internal sun6i-rtc (rtc0), external HYM8563 RTC on R-I2C2 (rtc1,
  verified time set/readback via hwclock), pinctrl (all pin bank
  supplies resolved), AXP318W PMIC, green status LED (heartbeat on PB6),
  and PMUs initialized.
- MMC0 hotplugs and reads cleanly in 4-bit SD High Speed mode (50 MHz).

Changes in v4:
- Rebase onto linux-next (next-20261209) and A733 SoC DTSI v7; drop
  merged pinctrl voltage-mode v4 and AXP318W MFD/binding prerequisites.
- Collect Acked-by: Rob Herring (Arm) <robh@kernel.org> on patch 1/2.
- Address Chen-Yu Tsai's review on patch 2/2:
  - Add &pio and &r_pio pin bank power supplies.
  - Switch AXP318W to interrupts-extended and list all input supplies.
  - Fix dcdc2 to 0.8 V (vdd-sys), rename swout2 to vcc-3v3 (without
    always-on), add dcdc1, and describe all remaining AXP318W
    regulators (with empty nodes for unused ones).
  - Add CPU supplies, 32.768 kHz RTC clock (&osc32k / &rtc), green
    status LED (PB6), and external HYM8563 RTC on R-I2C2 (without
    interrupt, matching the vendor DT).
  - Enable cap-sd-highspeed and cap-mmc-highspeed on &mmc0.
- Link to v3: https://lore.kernel.org/r/20261130052956.216825-1-alastair@d-silva.org

Alastair D'Silva (2):
  dt-bindings: arm: sunxi: Add Xunlong OrangePi 4 Pro
  arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro board

 .../devicetree/bindings/arm/sunxi.yaml        |   5 +
 arch/arm64/boot/dts/allwinner/Makefile        |   1 +
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 371 ++++++++++++++++++
 3 files changed, 377 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts


base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
prerequisite-patch-id: 19691099774bd3dc41f56585c03ddefb7bdc6f9c
prerequisite-patch-id: 192b542778975589c1f14253d7c8e231e2d107b2
prerequisite-patch-id: 02639240b498c48b74ca3e93d51adee8a026d9ae
prerequisite-patch-id: c6889699a6dc13c336ce4cf4659e21b551e9a9fc
prerequisite-patch-id: 090c5ff78d4e2150804aa8d294581cd338b1e971
prerequisite-patch-id: af0aebcae7c38d58354925119c412178b5821b5e
prerequisite-patch-id: beb8a098ba14724e316ff243bdf8e00e729243c1
prerequisite-patch-id: 63342c5ec38e8eb9e55c8c74d3c5a81a630d5f69
prerequisite-patch-id: 1dc8d70f80674c98b2b15d09556dd27f643b20da
prerequisite-patch-id: 80a1590722e9c90f88ebd4ff32bfd011536ec27f
prerequisite-patch-id: 129550332baee9791b32a09885add2ddd776ee69
prerequisite-patch-id: 6b539b0c08c83ce3a1cf46772e85e6ce35f1e21b
prerequisite-patch-id: 308f6e6258700e6e4bfd2b2073003d1e2485768f
prerequisite-patch-id: ff5cb9843a5ccff53d0b074c7b7bc9b53e08b22e
-- 
2.53.0


