Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FAD9606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 05:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qf8JfRws;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=k2jGOay7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=h/BepKK/kysnqbl8TWQGR93FrLfKK8/rfyHrcQD4lSM=; b=Qf8JfRwsApzqd6ikqjTXqwV2eP
	jKieE84KY5q5eOu3Sj6p4O0ZQLg9y0+Av4XWiuzgyJnM+RZcwo5zU3uNHo//AhKh3YcCLdDzSqngp
	rMMOCrcDg6yUqSA8SnRie+neE/biOrXHjV23Z5euR2VX5SnPbCZxrPSLLZla37hFrg4q0lxsTnyAC
	h2iTC4YfCUK9DU6LiU+oWUf3SVA6GhAHioFm5uo6ZE6BaJW16A/8bjNs4I/7ebxUZnXUcil3yhGsS
	ZSKkeSkLG3TK1LZtqnvq04S9UaY8wKsp6hIMjVTmsQ3Z2xl98iUR+/uPyQ54PXVMyygVZd7o9R80P
	DjjK6axQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtxq-00000003Hiz-1Hoe;
	Mon, 30 Nov 2026 05:30:10 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtxn-00000003Hid-0LsB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 05:30:08 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 32507411A9;
	Mon, 30 Nov 2026 16:29:56 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016596;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=h/BepKK/kysnqbl8TWQGR93FrLfKK8/rfyHrcQD4lSM=;
	b=k2jGOay7AG0xyzcl6Vp2hAM3wroCVodj5a1BAfyCVT6Jib+E7C2fYEQyWckn8uldut3Gsy
	W25rqmVj8bG4lV4lUpgyhDhLP+CvB6zN5NskMldSkH5OU4qtXRdgVNJyqJ5YQFqWblIa1P
	HdZ2vezzombcI6jEgzRhBHqTEbkktvauK43xM47SIyYnVHJN45Og5O0CTxjcfg2KPh5D5B
	yluceli7MfxINtaz3sLiLQK6rDmlgnRFH81qBQERICgsgy2hcRZds3nIPu2h4J64CvR9hV
	+dHrCoTtVBSDTHQKmkoQIfxjV8s4N2f3/IAhrxovPlcwsT+9wnL5tYU0cxuNbw==
X-GPT-Reason: legitimate_transactional_technical_patch_submission_The
	email is a technical kernel patch submission that perfectly aligns
	with the personal mailbox of alastair@d-silva.org, containing highly
	specific devicetree configuration details for hardware support.
	The From domain (d-silva.org) matches the intended recipient, and
	the content utilizes professional Linux kernel mailing list conventions
	(e.g., [PATCH v3] subject line, prerequisite-patch-id, and lore.kernel.org
	links). There are no signs of phishing, urgency, or marketing; it
	is a standard technical contribution to an open-source project.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 0/2] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support
Date: Mon, 30 Nov 2026 16:29:54 +1100
Message-ID: <20261130052956.216825-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_213007_755079_28FD5639 
X-CRM114-Status: GOOD (  11.72  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add initial devicetree support for the Xunlong OrangePi 4 Pro board
(Allwinner A733 / sun60i-a733).

This series enables the UART0 serial console, SD card (MMC0), and the
AXP318W PMIC on R-I2C0. Audio, WiFi, USB, and Ethernet are omitted for
follow-on series.

This series is rebased on linux-next (next-20261127) and builds on the
following unmerged prerequisite series:
- [PATCH v2] clk: sunxi-ng: a733: Keep SCP firmware bus clocks enabled
  https://lore.kernel.org/r/20261112-a733-fwclk-v2@gmail.com
- [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
  https://lore.kernel.org/r/20261124215048.42074-1-pmazzini@gmail.com
- [PATCH v4] pinctrl: sunxi: use automatic voltage detection on A733
  https://lore.kernel.org/r/20261125-a733-pinctrl-v4@gmail.com
- [PATCH v9 0/5] regulator: Add X-Powers AXP318W PMIC support
  https://lore.kernel.org/r/20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com
- [PATCH v2 0/4] serial: 8250_dw: Allwinner A733 UART support
  https://lore.kernel.org/r/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com
- [PATCH v6 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support
  https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com

Tested on OrangePi 4 Pro V1.3.2:
- make dt_binding_check and make CHECK_DTBS=y pass with zero warnings.
- Boots cleanly to /bin/sh over UART0 (ttyS0 base_baud = 1500000) with
  RTC, pinctrl, AXP318W PMIC, MMC0, and PMUs initialized; SDHC card
  verified on MMC0.

Changes in v3:
- Rebase onto linux-next (next-20261127) and AXP318W v9.
- Drop no-1-8-v on &mmc0 per Andre Przywara's review.
- Switch &mmc0 vmmc-supply from reg_dldo1 (1.8 V eFuse supply) to
  reg_swout2 (3.3 V VCC-CARD) per the V1.3.2 schematic.
- Change &mmc0 cd-gpios from GPIO_ACTIVE_LOW to GPIO_ACTIVE_HIGH
  (with GPIO_PULL_UP), verified on live hardware.
- Link to v2: https://lore.kernel.org/r/20261127065343.1449675-1-alastair@d-silva.org

Alastair D'Silva (2):
  dt-bindings: arm: sunxi: Add Xunlong OrangePi 4 Pro
  arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro board

 .../devicetree/bindings/arm/sunxi.yaml        |  5 ++
 arch/arm64/boot/dts/allwinner/Makefile        |  1 +
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 72 +++++++++++++++++++
 3 files changed, 78 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
prerequisite-patch-id: 19691099774bd3dc41f56585c03ddefb7bdc6f9c
prerequisite-patch-id: cdfb39a40db2a16f92458a1b49ad6192e8aa69d6
prerequisite-patch-id: a3e883da50bf03e8f522444def66fec7f996ffbe
prerequisite-patch-id: c6889699a6dc13c336ce4cf4659e21b551e9a9fc
prerequisite-patch-id: b5871e4b44b9b1eb7304601cf984a646bbdbbb86
prerequisite-patch-id: c598480f753e36b7f6230129b864c559b9f185d5
prerequisite-patch-id: f86b468a896a40f132adfcba885700327dff1bc5
prerequisite-patch-id: a733e6bbf6de77dd9f260e65912894fd4d97aa78
prerequisite-patch-id: 090c5ff78d4e2150804aa8d294581cd338b1e971
prerequisite-patch-id: af0aebcae7c38d58354925119c412178b5821b5e
prerequisite-patch-id: beb8a098ba14724e316ff243bdf8e00e729243c1
prerequisite-patch-id: 63342c5ec38e8eb9e55c8c74d3c5a81a630d5f69
prerequisite-patch-id: 1dc8d70f80674c98b2b15d09556dd27f643b20da
prerequisite-patch-id: 4555860586ef50f27bf787a23f6ba693e9c3b0d6
prerequisite-patch-id: 0279f281cd59cf54bceee39b0fa4d0b6a7b87c48
prerequisite-patch-id: 14424bd8324b6cae2b8c4d6840df0db626d1385f
prerequisite-patch-id: 7b42728bc8271e5dfd57fffec47a7f5745eff357
prerequisite-patch-id: 74f5c7d066477024a374a789b3180e841398fb07
-- 
2.53.0


