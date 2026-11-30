Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFCA606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 05:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pfrxGfqn;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=K7vEfOlz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7pBLsvmBD8o0izWrQTmYkFxkwUYlJGByLWXIVZ3MBu0=; b=pfrxGfqnR4WiL05iTMnm4nOOGx
	RNVpoKbeWGJDqBhlR8WBPRzsNUpML9nVECULuOtFtsSDXRTa70KImGhLD7G4pCVvOjNq+QF9imtPE
	Urq2icOO1BVVCOcHsU8wgT5o9FBJQAaEBa9p1TOMi+CafQoTrLIh7zrRpX1L7qSYk8EflV1NZlqXU
	3iRudQvSKF1heVi3NvXCyHzB0l7RD0p3+xDExoAHuOeajJLKqu0VMj1N0i8dteNeAUmnapPpay3Dw
	0LXa8vjFbP1/IRbHqPEbrbjiLIphw9fvdjdYpLidWL7wAQIACTaCJKjQnuWJvwVRmm3AFLtkILrzu
	qAyCabzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtsv-00000003GJL-031w;
	Mon, 30 Nov 2026 05:25:05 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtsr-00000003GIM-47OF;
	Mon, 30 Nov 2026 05:25:03 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 2B41C411A9;
	Mon, 30 Nov 2026 16:24:50 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016290;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7pBLsvmBD8o0izWrQTmYkFxkwUYlJGByLWXIVZ3MBu0=;
	b=K7vEfOlzy2MAjbBrw6tGDKwDj7fbVHDaJ53YA54ZglijTB/ne2jNMjQpRcmm5bmKKJQN0x
	7Vu8UHGiIZFoflQEaQJPDCKMuZQ1xn2iK5Sxc6F18Zgwj4//1yQYRRDU5sjqjUEmac21Aw
	pPsrZlb90vFPTsYEVeEpEpmZ014o8NeTZBD/vIQuuf2lab7XPpZ3TLrn1bK73mw0krvV7B
	ql1ZYUIPvC4iY3jxuFuGmsIsCRnLNdpsbmRq4JSiajq3k5yJGzvAtrpXz3092VK9iaQQrf
	2AtcoBiup89oX71Q5IYYkYUgvW9tBlRXI4Hi3/hE7L9pU55k15arej8CIhd8Hg==
X-GPT-Reason: legitimate; the email is a technical software patch
	for the Linux kernel, which aligns with the expected content for
	a technical/personal mailbox; the sender's domain (d-silva.org)
	matches the "From" header; the URLs provided (lore.kernel.org)
	are legitimate technical infrastructure domains; there are no signs
	of urgency, phishing, or unsolicited marketing.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Lee Jones <lee@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 0/9] Add Allwinner A733 (sun60i) PCIe and Combo PHY support
Date: Mon, 30 Nov 2026 16:24:41 +1100
Message-ID: <20261130052450.177136-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_212502_173488_664DF32E 
X-CRM114-Status: GOOD (  10.15  )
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

Add Devicetree bindings, drivers, SoC nodes, and board enablement for
the Allwinner A733 (sun60i) Cadence Combo PHY 1 and DesignWare PCIe
Root Complex controller.

Tested on Orange Pi 4 Pro with a Micron NVMe SSD (1344:5410) on cold
boot and warm boot (after U-Boot pci enum):
- PCIe Gen3 x1 (8.0 GT/s) link up
- 9 MSI-X queues and Root Port PME/AER on legacy INTx
- Uncached direct read (476 MB/s) and write with SHA-256 verification
- Root filesystem booted from /dev/nvme0n1p1

Radxa Cubie A7A, A7S, and A7Z board nodes match their published
schematics and compile cleanly; they are not yet hardware-tested.

Patches 5-9 depend on:
- "[PATCH v6 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support"
  https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com
- "[PATCH v2 0/2] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support"
  https://lore.kernel.org/r/20261127065343.1449675-1-alastair@d-silva.org
- "[PATCH v2] arm64: dts: allwinner: sun60i-a733: Add PCK-600 power domain controller"
  https://lore.kernel.org/r/20261130005242.3366676-1-alastair@d-silva.org

Changes since v1:
- Rebase onto linux-next (next-20261127) and update renamed DesignWare
  PCIe DBI register macros.
- Drop unused phy.h include from allwinner,sun60i-a733-combophy.yaml.
- Depend on standalone PCK-600 power domain controller patch.
- Enable PCIe on Orange Pi 4 Pro, Radxa Cubie A7A, A7S, and A7Z.
- Drop deprecated Assisted-by tags.
- Add base-commit and prerequisite-patch-id metadata.

Alastair D'Silva (9):
  dt-bindings: phy: allwinner,sun60i-a733-combophy: Add binding
  phy: allwinner: Add Allwinner A733 Cadence Combo PHY driver
  dt-bindings: PCI: allwinner,sun60i-a733-pcie: Add binding
  PCI: sunxi: Add Allwinner A733 DesignWare PCIe host controller driver
  arm64: dts: allwinner: sun60i-a733: Add PCIe and Combo PHY nodes
  arm64: dts: allwinner: orangepi-4-pro: Enable PCIe
  arm64: dts: allwinner: cubie-a7a: Enable PCIe
  arm64: dts: allwinner: cubie-a7s: Enable PCIe
  arm64: dts: allwinner: cubie-a7z: Enable PCIe

 .../devicetree/bindings/mfd/syscon.yaml       |   1 +
 .../pci/allwinner,sun60i-a733-pcie.yaml       | 187 +++++++
 .../phy/allwinner,sun60i-a733-combophy.yaml   |  84 +++
 MAINTAINERS                                   |  16 +
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   |  21 +
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   |  21 +
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   |  21 +
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  |  26 +
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi |  76 +++
 drivers/pci/controller/dwc/Kconfig            |  15 +
 drivers/pci/controller/dwc/Makefile           |   1 +
 drivers/pci/controller/dwc/pcie-sunxi.c       | 505 ++++++++++++++++++
 drivers/phy/allwinner/Kconfig                 |  13 +
 drivers/phy/allwinner/Makefile                |   1 +
 drivers/phy/allwinner/phy-sun60i-combophy.c   | 372 +++++++++++++
 15 files changed, 1360 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pci/allwinner,sun60i-a733-pcie.yaml
 create mode 100644 Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml
 create mode 100644 drivers/pci/controller/dwc/pcie-sunxi.c
 create mode 100644 drivers/phy/allwinner/phy-sun60i-combophy.c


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
prerequisite-patch-id: 309a5a3ca5b216915907263dea7024263abf1d1c
prerequisite-patch-id: b27be6461a0725baf9c6accc3815859e4e485f17
prerequisite-patch-id: b302709123a938272f5ddc8f88e269c0ef3e7cf3
-- 
2.53.0


