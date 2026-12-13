Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF10E606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 01:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vWUo7S/l;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=No+5LDRG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=p7Hr1AAIZ6Q9L/FKm5x59TS/0Xs0vA1Wa2MSvN4dTQ8=; b=vWUo7S/lcLcWGwY5wgoJPlij13
	V6gSYQSEFuq5I83nuf4SC6N77pEOxhPHm9u3Hi/djAQtOjA41QojsJ7QcKi5H/M219P/+iQiDFg+N
	s4hNkht7I8q8k+KpQzwNOGFp3HPRM6/sxKDbc2NgmRMIUiX1Hm2N3Gz+jgxOe2hvCZhcGYMq1QG0Q
	0M2sI1wIV++T7wHtUDZvFPJ2yWhaKWam+/DJ87h4DdKYsxG10PNffDARga4P9+oUfeSoFArqkrody
	pGechIfNRIbqPvr+BdDlG/Uv/TfMcKqI9GKFH94HKw3mGLrPUQZiRuEURQX0BGsfz9wsThVD+O1Lx
	83VEs/tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYRC-00000003qG2-1MOZ;
	Sun, 13 Dec 2026 01:31:42 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYR8-00000003qF4-3MIL
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 01:31:41 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id DC5754036F;
	Sun, 13 Dec 2026 12:31:27 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797125487;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=p7Hr1AAIZ6Q9L/FKm5x59TS/0Xs0vA1Wa2MSvN4dTQ8=;
	b=No+5LDRGsYz2OAQnYftT4h7cnxfq9QwR09goWjffik9w7mITs0MQMKHuchmgcwCQnFv6Gw
	REBX8kyaVJGIEG2E7AFn6HLYXQdhSAcXVsFNxd3IlHRKuJPBh6V70GQNtxenu9kxEBfmCJ
	oGC8Tinzfjhm9T0W959/bSyCHBEa8ONOQqVPK3faR7VBy5kZw0cXHFKOOL6qi0b2i7JVmO
	Ey9N94oGY8Z390CP10FeL2DKnqRMIpLbNw7EtnKCfRW5dSPQBTk459ydLpAikdqyzej/TT
	XO9/jJ34Ymqi+r8Y5QUFv9859q7nwEUG16e6n40K+/NHEnkfqCldQbXtmxnE8A==
X-GPT-Reason: legitimate_transactional: The email is a technical
	kernel patch submission which perfectly matches the expected behavior
	for a technical/development role. The sender (alastair@d-silva.org)
	is providing a specific technical update regarding USB 2.0 host
	support for the Allwinner A733 SoC, featuring a detailed changelog,
	commit hashes, and links to lore.kernel.org. There are no signs
	of phishing, marketing, or urgency; the content is highly specialized,
	and the link targets (kernel.org) are consistent with the stated
	topic of Linux kernel development.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 0/8] Add Allwinner A733 USB 2.0 host support
Date: Sun, 13 Dec 2026 12:31:19 +1100
Message-ID: <20261213013127.3204917-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_173139_041771_B2F1BE4A 
X-CRM114-Status: GOOD (  12.83  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds USB 2.0 host support (EHCI and OHCI) for the Allwinner
A733 (sun60i-a733) SoC and enables USB1 on the Xunlong OrangePi 4 Pro
and Radxa Cubie A7A, A7S, and A7Z. USB 3.0 (DWC3, u2phy, ComboPHY) is
left for a separate series.

Expected result: the A733 USB 2.0 PHY, EHCI, and OHCI host controllers
probe without clk_ignore_unused, enable the USB1 VBUS regulator where
present, and enumerate USB 2.0 devices with full DMA transfers.

Tested on the Xunlong OrangePi 4 Pro with a USB 2.0 hub and a SanDisk
Ultra Fit flash drive (31.9 MiB/s sequential reads via dd, 15/15
ehci1/ohci1 unbind/rebind cycles passing at 480 Mbps, bus-otg gated off,
and mbus-msi-lite2 held by the host controllers). The Radxa Cubie A7A,
A7S, and A7Z board patches are compile- and dtbs_check-tested from their
published schematics.

Changes since v2 (https://lore.kernel.org/r/20261130011623.3475209-1-alastair@d-silva.org):
- Drop the USB PHY binding and sun4i-usb driver patches and rebase onto
  Vinicius Pedrosa's A733 USB PHY v4 series (Rob Herring, Vinicius Pedrosa).
- Replace the generic-ehci/generic-ohci binding changes with dedicated
  allwinner,sun60i-a733-ehci.yaml and allwinner,sun60i-a733-ohci.yaml
  schemas, drop generic-ehci/generic-ohci from the dtsi, and add the A733
  compatibles to ehci-platform and ohci-platform (Rob Herring).
- Rebase onto next-20261209, Enzo Adriano's A733/Cubie v7 series, and
  OrangePi 4 Pro v4.

Changes since v1 (https://lore.kernel.org/r/20261127100808.2292229-1-alastair@d-silva.org):
- Drop the CCU patch marking mbus-msi-lite2 as CLK_IS_CRITICAL and pass
  CLK_MBUS_MSI_LITE2 directly in ehci0/ohci0/ehci1/ohci1 (Daniel Golle).
- Increase EHCI_MAX_CLKS to 5 in ehci-platform (Daniel Golle).
- Enable USB 2.0 host on Radxa Cubie A7A, A7S, and A7Z.

Prerequisites (on top of linux-next next-20261209):
- arm64: dts: allwinner: add A733 and Radxa Cubie A7 support
  https://lore.kernel.org/r/20261203-a733-cubie-a7s-dt-v7-0@gmail.com
- arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support
  https://lore.kernel.org/r/20261211085430.3084217-1-alastair@d-silva.org
- phy: sun4i-usb: A733 USB PHY binding and OTG bus clock
  https://lore.kernel.org/r/20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com

Alastair D'Silva (8):
  dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
  usb: ehci-platform: Add Allwinner A733 support
  usb: ohci-platform: Add Allwinner A733 support
  arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
  arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host
  arm64: dts: allwinner: sun60i-a733-cubie-a7a: Enable USB 2.0 host
  arm64: dts: allwinner: sun60i-a733-cubie-a7s: Enable USB 2.0 host
  arm64: dts: allwinner: sun60i-a733-cubie-a7z: Enable USB 2.0 host

 .../usb/allwinner,sun60i-a733-ehci.yaml       | 77 +++++++++++++++++
 .../usb/allwinner,sun60i-a733-ohci.yaml       | 72 ++++++++++++++++
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 24 ++++++
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 24 ++++++
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 12 +++
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 23 ++++++
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 82 +++++++++++++++++++
 drivers/usb/host/ehci-platform.c              |  3 +-
 drivers/usb/host/ohci-platform.c              |  1 +
 9 files changed, 317 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
 create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml


base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
prerequisite-patch-id: 80a1590722e9c90f88ebd4ff32bfd011536ec27f
prerequisite-patch-id: 129550332baee9791b32a09885add2ddd776ee69
prerequisite-patch-id: 6b539b0c08c83ce3a1cf46772e85e6ce35f1e21b
prerequisite-patch-id: 308f6e6258700e6e4bfd2b2073003d1e2485768f
prerequisite-patch-id: ff5cb9843a5ccff53d0b074c7b7bc9b53e08b22e
prerequisite-patch-id: 309a5a3ca5b216915907263dea7024263abf1d1c
prerequisite-patch-id: 9075c62d5a61b61934c4561d9a2514d0ca84e03a
prerequisite-patch-id: 9bfd06e3bbf0cc03659e71165473ff68e7a940d1
prerequisite-patch-id: d9fd75116ce4f0311c1f34d3423305a579460144
prerequisite-patch-id: d140b14b3e7a281653443aaa07efef2c819bb08f
-- 
2.53.0


