Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A16B606A69C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GH6JBCpY;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wLATJBhO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IaM6TFuwdxK0LpnaoH6Xbm0Ip4cDvbpWZvQbjJpYdk0=; b=GH6JBCpYjHOYsW
	guOnHP6DP95pLd2qHZKxNGIivajKywR8MDmtOtncYqsfQeWm16kO1p+TNaVbAd+PZ+s6hfWS+ubpA
	qBypCzaGMaEoqgB5Cii2dCjjJdN9JuFDrVwALBGGaWTCOB4nXDQsK7B7aC9s19fihgzSXG0dUwq70
	wte8PWX6DeUr1n1u68X9zaBmE6oxEOkLi9a9VUGuDv/gPF1YYsm7BAgDxRs7N5uwM0gjlWvJbg5WK
	h0eBB7RhU8VRlFVpuPndtDVJSkIoedng0pyZ6JcR+8H/d6n2/vZEryP8qNx577K/UjEfatp2HvSh9
	yv2Fgvp8b/WaO+MJ/TJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbp-0000000FdT0-49Ra;
	Thu, 10 Dec 2026 14:59:02 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbb-0000000Fd9o-0GEX;
	Thu, 10 Dec 2026 14:58:56 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C32D8C026E3;
	Thu, 10 Dec 2026 14:58:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3B1C7604ED;
	Thu, 10 Dec 2026 14:58:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BCBF711ED0BE5;
	Thu, 10 Dec 2026 15:58:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914721; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IaM6TFuwdxK0LpnaoH6Xbm0Ip4cDvbpWZvQbjJpYdk0=;
	b=wLATJBhOz7/gD8CY6C2FfsHfhmt7rljbuN+5W2PjFVvNJgktBF0ckLLHbhPqXoTrNRov7u
	O22sJFoAHT9r7zQsztlqot6QD/3YlO16hhkTBGnNoikNc+/qezJyHb5hPAJTVnxcfXctYD
	Bqs/5k+uNzHecwMk1ZE1xkZuc3eNI95HNH1opyEiNd2uTI9pp84SAsun58kFWNah1Sgm3U
	ZEkTQbyVjWL5ANxD7dkg4XEPbLOuD/mdNdQQQKupo+7IbLvdtY5tdqgDGlVNi3MW40z9HL
	kwZhqbjac7Unmccn4r1+R+Kjcm+9Fu7oel7nI9Xi/AQBjte4zwWqNjfFeP3Mew==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:16 +0100
Subject: [PATCH v3 08/21] phy: cadence-torrent: drop diag_tx_drv from DP
 voltage coeff
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phy-cadence-torrent-ng-v3-8-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065849_359245_61AEDB22 
X-CRM114-Status: GOOD (  12.41  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every valid voltage swing and pre-emphasis combination uses 0x0003 for
DRV_DIAG_TX_DRV. Remove the redundant diag_tx_drv member from the
DisplayPort voltage coefficient table and write that value directly
when configuring the transmitter.

Rename the coefficient structure and table to tp_dp_vltg_coeff and
tp_dp_vltg_coeff_table to match the driver's naming scheme.

No functional change intended.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 65 ++++++++++++-------------------
 1 file changed, 25 insertions(+), 40 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 367e6d82d3ca..383d834e70ea 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -445,9 +445,7 @@ static const struct cdns_torrent_vals *cdns_torrent_get_tbl_vals(const struct cd
  * coefficients, for particular voltage swing and pre-emphasis level. Values
  * are shared across all physical lanes.
  */
-struct coefficients {
-	/* Value of DRV_DIAG_TX_DRV register to use */
-	u16 diag_tx_drv;
+struct tp_dp_vltg_coeff {
 	/* Value of TX_TXCC_MGNFS_MULT_000 register to use */
 	u16 mgnfs_mult;
 	/* Value of TX_TXCC_CPOST_MULT_00 register to use */
@@ -458,49 +456,37 @@ struct coefficients {
  * Array consists of values of voltage-related registers for sd0801 PHY. A value
  * of 0xFFFF is a placeholder for invalid combination, and will never be used.
  */
-static const struct coefficients vltg_coeff[4][4] = {
+static const struct tp_dp_vltg_coeff tp_dp_vltg_coeff_table[4][4] = {
 	/* voltage swing 0, pre-emphasis 0->3 */
-	{	{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x002A,
-		 .cpost_mult = 0x0000},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x001F,
-		 .cpost_mult = 0x0014},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0012,
-		 .cpost_mult = 0x0020},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0000,
-		 .cpost_mult = 0x002A}
+	{
+		{ .mgnfs_mult = 0x002A, .cpost_mult = 0x0000 },
+		{ .mgnfs_mult = 0x001F, .cpost_mult = 0x0014 },
+		{ .mgnfs_mult = 0x0012, .cpost_mult = 0x0020 },
+		{ .mgnfs_mult = 0x0000, .cpost_mult = 0x002A },
 	},
 
 	/* voltage swing 1, pre-emphasis 0->3 */
-	{	{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x001F,
-		 .cpost_mult = 0x0000},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0013,
-		 .cpost_mult = 0x0012},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0000,
-		 .cpost_mult = 0x001F},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF}
+	{
+		{ .mgnfs_mult = 0x001F, .cpost_mult = 0x0000 },
+		{ .mgnfs_mult = 0x0013, .cpost_mult = 0x0012 },
+		{ .mgnfs_mult = 0x0000, .cpost_mult = 0x001F },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
 	},
 
 	/* voltage swing 2, pre-emphasis 0->3 */
-	{	{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0013,
-		 .cpost_mult = 0x0000},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0000,
-		 .cpost_mult = 0x0013},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF}
+	{
+		{ .mgnfs_mult = 0x0013, .cpost_mult = 0x0000 },
+		{ .mgnfs_mult = 0x0000, .cpost_mult = 0x0013 },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
 	},
 
 	/* voltage swing 3, pre-emphasis 0->3 */
-	{	{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0000,
-		 .cpost_mult = 0x0000},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF}
+	{
+		{ .mgnfs_mult = 0x0000, .cpost_mult = 0x0000 },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
 	}
 };
 
@@ -1448,11 +1434,10 @@ static void tp_dp_set_voltages(const struct tp_data *tp_data, const struct tp_li
 		tp_reg_set_bits(reg_base, TX_DIAG_ACYA, TX_DIAG_ACYA_HBDC_MASK);
 
 		tp_reg_write(reg_base, TX_TXCC_CTRL, 0x08A4);
-		val = vltg_coeff[dp->voltage[lane]][dp->pre[lane]].diag_tx_drv;
-		tp_reg_write(reg_base, DRV_DIAG_TX_DRV, val);
-		val = vltg_coeff[dp->voltage[lane]][dp->pre[lane]].mgnfs_mult;
+		tp_reg_write(reg_base, DRV_DIAG_TX_DRV, 0x0003);
+		val = tp_dp_vltg_coeff_table[dp->voltage[lane]][dp->pre[lane]].mgnfs_mult;
 		tp_reg_write(reg_base, TX_TXCC_MGNFS_MULT_000, val);
-		val = vltg_coeff[dp->voltage[lane]][dp->pre[lane]].cpost_mult;
+		val = tp_dp_vltg_coeff_table[dp->voltage[lane]][dp->pre[lane]].cpost_mult;
 		tp_reg_write(reg_base, TX_TXCC_CPOST_MULT_00, val);
 
 		/*

-- 
2.56.1


