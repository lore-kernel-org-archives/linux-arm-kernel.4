Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFCD606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 01:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RN1cTHOr;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=GEeNGpbS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OKPFrQvADMJM6ZmV1ixRWf2SSmK2kA+e3MUYj8Voo1M=; b=RN1cTHOrR7HPdA3VN/WaSqU5Fa
	RjOsSUXIfDVKi2FwkMbPeDEOIeCUtfVtRS/i7w5uwNMVG0RydAkq/AFiT6dIRS7loTVnfgLuv43iF
	8IhsjKydWMP1sgYltR2yDLbZVbi8Ybq3ijpWPIHC8Z3djJQuqEHkqcowwen23cJFlNtPJZ/7gr8QE
	2swEIkQoiUGlEFpyrLgvkoqcBi6+lXyYOPWD/AsXPDFna0u6RKGIa7FNBR7Xwu/cNadwZGoZITncn
	zYOqaPB/cLrvjdEsJYdW5C0xzK5REjX0nLKxgc/aJL/WQq7qcL0BjA3bESxlUy57QoSOOmimTWjOL
	8ClFcpnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqDg-00000002paE-3h4D;
	Mon, 30 Nov 2026 01:30:16 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqDc-00000002pYt-46s6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 01:30:15 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id ACC27411A9;
	Mon, 30 Nov 2026 12:30:02 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796002202;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=OKPFrQvADMJM6ZmV1ixRWf2SSmK2kA+e3MUYj8Voo1M=;
	b=GEeNGpbS+aVWkEdwXECNAhlQo41WkAkj6DHOrfZFp5BjUrA+oLxMWIRKZ6RZE2atBDq5vq
	pTR8FwEfNhtO91RVff7BqlcEnWmTDq6eitHkIitJbMvUkuFufdpD0OltUh4un9peHqq0wL
	SvJhy3qis97BJiOZpgb5rlPTAat3ZTm+ud1/SFycQTKo5FSs6ErIo4jW8WorWDsqtC0/ic
	JN0L/P9Tb/RqWu0jq82tD/dezAlNbvmtg3XKVdzUVCgpE1ySAAdo6F3vwTo2Jt0A3FS8So
	5yOlJTU3JX9KVzQhQNmGZlS/z5K9NCvGOyHpj8kCtsDg82Z7k5pqA6c3pcgUAQ==
X-GPT-Reason: legitimate_transactional_technical_notice; the message
	is a standard Linux kernel patch submission which perfectly aligns
	with the recipient's personal/technical profile (alastair@d-silva.org);
	it contains specific technical details including commit hashes,
	prerequisite patch IDs, and links to kernel.org; the sender identity
	(alastair@d-silva.org) matches the content and the From domain;
	and there are no signs of phishing, urgency, or unsolicited marketing.
From: Alastair D'Silva <alastair@d-silva.org>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 0/7] net: stmmac: dwmac-sun55i: Enable Orange Pi 4 Pro GMAC0 Ethernet
Date: Mon, 30 Nov 2026 12:29:55 +1100
Message-ID: <20261130013002.3513695-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_173013_167198_55107B57 
X-CRM114-Status: UNSURE (   9.86  )
X-CRM114-Notice: Please train this message.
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

This series enables Gigabit Ethernet (GMAC0) on the Allwinner A733
Xunlong Orange Pi 4 Pro board on top of linux-next/master and BayLibre's
A733 GMAC210 series.

The goal is working 1000BASE-T RGMII Ethernet with mainline drivers and
bindings. Tested on the Orange Pi 4 Pro with a YT8531 PHY (DHCP, ping,
and iperf3 at 1Gbps/Full).

Depends-on:
1. "pinctrl: sunxi: use automatic voltage detection on A733" (v4)
   https://lore.kernel.org/r/20261125-a733-pinctrl-v4@gmail.com
2. "pinctrl: sunxi: number the IRQ banks from the first one that has IRQs" (v3)
   https://lore.kernel.org/r/20261124215048.42074-1-pmazzini@gmail.com
3. "arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support"
   https://lore.kernel.org/r/20261125124407.4098345-1-alastair@d-silva.org
4. "net: stmmac: Add support for Allwinner A733 GMAC210" (v3)
   https://lore.kernel.org/r/20260923-allwinner-a733-gmac-support-v3-0-15735155a789@baylibre.com

Changes in v2:
- Rebase onto linux-next/master (20261125), the merged A733 CCU/pinctrl
  drivers, the unmerged pinctrl/board prerequisites above, and BayLibre's
  A733 GMAC210 v3 series, dropping duplicated patches.
- Replace the msi-lite0 CLK_IS_CRITICAL CCU patch with explicit
  ahb-msi-lite0 and mbus-msi-lite0 clocks in the A733 GMAC binding,
  dwmac-sun55i.c, and sun60i-a733.dtsi.
- Add allwinner,rgmii-clk-ext binding and dwmac-sun55i support so
  external 125 MHz PHY TX clocking works on Orange Pi 4 Pro without
  breaking Cubie A7A.
- Enable RGMII RX clock inversion (SYSCON_ERXIE, BIT(4)) on A733 GMAC210
  and downgrade RGMII_ID to RGMII_TXID (and RGMII_RXID to RGMII) so the
  PHY only adds TX delay.
- Switch Orange Pi 4 Pro DTS to phy-mode = "rgmii-id" with
  allwinner,rgmii-clk-ext, add reg_swout1/reg_swout2, and drop all
  tx/rx-internal-delay-ps overrides.

Alastair D'Silva (7):
  dt-bindings: net: allwinner,sun8i-a83t-emac: Add
    allwinner,rgmii-clk-ext
  dt-bindings: net: allwinner,sun8i-a83t-emac: Add A733 MSI-Lite0 clocks
  net: stmmac: dwmac-sun55i: Support external RGMII TX clock
  net: stmmac: dwmac-sun55i: Invert RGMII RX clock on A733 GMAC210
  net: stmmac: dwmac-sun55i: Enable optional MSI-Lite0 clocks on A733
  arm64: dts: allwinner: sun60i-a733: Add GMAC0 node
  arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable GMAC0
    Ethernet

 .../net/allwinner,sun8i-a83t-emac.yaml        | 12 ++++-
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 37 ++++++++++++++++
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 44 +++++++++++++++++++
 .../ethernet/stmicro/stmmac/dwmac-sun55i.c    | 32 +++++++++++++-
 4 files changed, 122 insertions(+), 3 deletions(-)


base-commit: 9437046953b2fb3bf55b36582450ea0267df82a7
prerequisite-patch-id: 19691099774bd3dc41f56585c03ddefb7bdc6f9c
prerequisite-patch-id: 85db03df3394cdcb2780a0da122a74b2c1fe220d
prerequisite-patch-id: a3e883da50bf03e8f522444def66fec7f996ffbe
prerequisite-patch-id: c6889699a6dc13c336ce4cf4659e21b551e9a9fc
prerequisite-patch-id: ef2f0344452092edb2221b93c44a3e82cb896a2d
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
prerequisite-patch-id: 55e543b9854c7ae2fa86969233d05ccadd3792e9
prerequisite-patch-id: 463b21ab2f50d9ef706fe54a55fb01270855dcb7
prerequisite-patch-id: efb7309a2e35618925b9363c3edff3c429017245
prerequisite-patch-id: e1c857f17ead345129f7ab2becf256c92d26db9d
prerequisite-patch-id: 6e1b76fe66a2c780cb0a387ca34ce5256a753f24
prerequisite-patch-id: 33c19efa1b8c4c074e68af16059964b3c1db5d11
-- 
2.53.0


