Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2CF606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 22:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d0f/Rj/u;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=eaOtxqow
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dNgyYj2fx7uQzQuDiX8SMs0zEZCUgr6lZFHhCooeI8c=; b=d0f/Rj/uvyfQoBtsvpPujiGNl9
	enO1WXHUz+j5afJoKhR7dxGrMNR4639l4ZpsxgWnaRkJnm8hIhEz2NRl/XG5tS3iNgfcbPd1i+5Y3
	n5ttTT0ASbUNPI5PtZaZEGnMZKuNFPl3tZf0DShWv1/ZMV4gLy/A0rNalEetc1iStmpBtviFlUIH/
	QttZhgl1LC33F2NaFYJ08dJL69lzuM19KgBo+smIgGe7Eo7WUki36nEqe87VfPwaFdvewS+/sXE1r
	+xxKXfOiggR10vEP8R/L5Nx6+KHlRIFa20EtvsxQLQXrIOnl7dMFZF4KeerkB82zHedSw2tjyBCVK
	vEcKBoOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPPf-00000006pjL-47c7;
	Sun, 20 Dec 2026 22:29:56 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPPb-00000006piV-3vB3
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:29:53 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id E8B8A40105;
	Mon, 21 Dec 2026 09:29:37 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=dNgyYj2fx7uQzQuDiX8SMs0zEZCUgr6lZFHhCooeI8c=;
	b=eaOtxqow2pqhzhlh0mtryfA5dfHNgZuIU3R7UqhqflxvIVsem3lqfWJOsB1G6xLYxzZcs/
	yPbeBdqxRK4xfaCl65kIQLEw48LlCjp1T+LYSDqPJL+8GLr+GK+QMEfCJSw9O/DdUnI50k
	XYt5HKlr64ktcQJPtICVbC/NBwKRgTsUci7TXSIVSl4IptS8mSP07pAUp8YHMq/BmOJR0o
	1PNtgUMllNZ3kG5sBMJ9Bv628ZU3UyC+PDVtfeVPh3Xf1wUBR3P8Wy6IVz9aDLeWavA5AJ
	+t0djAJo/PsrhHexEoiefcwfvni00dNLUen0lmiXypN1mj1Q1e9KymbOwCHaPw==
X-GPT-Reason: Legitimate Linux kernel patch cover letter (technical
	mailing-list email), not spam: the subject "[PATCH 0/4] Allwinner A733 AHB clock hierarchy and MSI-Lite MBUS power domains" matches
	a normal kernel development workflow, and the mailbox is the personal
	address alastair@d-silva.org which is also the sender (Alastair
	D'Silva), so there is no brand/role mismatch to evaluate. The only
	URL is a lore.kernel.org / kernel.org link (citing a lore.kernel.org
	mail archive reference), which is fully consistent with the kernel
	patch content rather than a marketing or phishing destination.
	The body contains substantive technical detail (git diffstat of
	6 files, 280 insertions, base-commit SHA, `-- 2.53.0` git signature)
	with no urgency or fear tactics, no credential/card/bank requests,
	no link shorteners or display-vs-target mismatches, and no marketing
	copy, CTAs or unsubscribe blocks. Authentication results (SPF/DKIM/DMARC)
	are not shown in the provided headers, but nothing in the content
	suggests spoofed marketing; classification: legitimate personal/technical
	correspondence.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH 0/4] Allwinner A733 AHB clock hierarchy and MSI-Lite MBUS power domains
Date: Mon, 21 Dec 2026 09:29:33 +1100
Message-ID: <20261220222937.3460442-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_142952_432106_4CEB3058 
X-CRM114-Status: UNSURE (   9.18  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series implements the Allwinner A733 AHB bus-clock hierarchy and
MSI-Lite MBUS bridge power domains discussed in:
https://lore.kernel.org/r/CAGb2v64F8yGc5umw8_o5_qexrWDnt_MaEJMxcqZjqMfZPG7xVg@mail.gmail.com

Goal:
1. Reparent A733 peripheral bus gates under their actual AHB subsystem
   gates in AHB_MAT_CLK_GATING_REG (0x05c0).
2. Model MSI-Lite0, MSI-Lite1, and MSI-Lite2 as power domain providers
   that manage their AHB and MBUS bridge clocks and resets.

Expected result:
Downstream peripheral series (USB 2.0 and GMAC0) enable their subsystem
AHB gate through the clock tree and their shared MBUS bridge through
power-domains, without listing shared bridge clocks directly or marking
them CLK_IS_CRITICAL.

Prerequisites: none (applies cleanly on linux-next next-20261218).

Alastair D'Silva (4):
  clk: sunxi-ng: a733: Reparent peripheral bus gates under AHB subsystem
    gates
  dt-bindings: power: Add Allwinner A733 MSI-Lite MBUS bridge
  pmdomain: sunxi: Add Allwinner A733 MSI-Lite power domain driver
  arm64: dts: allwinner: sun60i-a733: Add MSI-Lite power domain nodes

 .../power/allwinner,sun60i-a733-msi-lite.yaml |  75 +++++++++++++
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi |  36 ++++++
 drivers/clk/sunxi-ng/ccu-sun60i-a733.c        |  89 ++++++++-------
 drivers/pmdomain/sunxi/Kconfig                |  12 ++
 drivers/pmdomain/sunxi/Makefile               |   1 +
 drivers/pmdomain/sunxi/sun60i-msi-lite.c      | 105 ++++++++++++++++++
 6 files changed, 280 insertions(+), 38 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/power/allwinner,sun60i-a733-msi-lite.yaml
 create mode 100644 drivers/pmdomain/sunxi/sun60i-msi-lite.c


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.53.0


