Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27232606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 16:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1fUF93x9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PeKAN8QW;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UitQc+M4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=09J6SlXAHaVow5anesph0oxvzPctfoU1RRsTWhK0sdE=; b=1fUF93x9GF+cdZ
	ASTsy8boRZdDVEqLHxKqLiQQlK5XMjV1yYFDOr5H+RjNiIQrzvOZgddhEO5LyyVbc6BTTR8OJMjUx
	yCwB8/Ad43Izbtk8nCcBKWmn1x3nJX2o2Clm3LSSwCy/5vK9Q/lIU8q+eKA7STx1sc64gBTRfFrBA
	AGaGsRMZR2PfhRZv0EpjhZcsAjgE0xnwgPKDdX7X8GE1kQDdA7yTM+wsR6T8AqCyCifnzSAj/l3JE
	WFEdhbEzvGjwJ/Q9LNA/n7mLK0KagVbkc57zZISQwEAENe3hDTsrURVz5XJzQvKFJOsvB34N6ubnG
	2okYa17pjzvz7G8+047Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlz6-0000000BsWB-2Luj;
	Wed, 02 Dec 2026 15:11:04 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlz4-0000000BsT0-3s9d
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 15:11:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=09J6SlXAHaVow5anesph0oxvzPctfoU1RRsTWhK0sdE=; b=PeKAN8QWJ/aIJ/L9t6SHz+//Pw
	fAA/yw3Av2xgBzese2TkFfIRdq7nMe/4QETMF+i4FeyXZwhKt9IsZ8m3tDrDAO+MRl/lTgySkg7Fp
	QbGIQ9HYibqUgUaHONX6qta8ABecs7Yn3O8/aXYcDehjmN3ZN7qeVoBPqfeStkiUwVlKGxpro7+AT
	Ncey+dVI3XbjHaKAER63AkIbbbagkYxcUZMF/nXbXJocNje6+OxOoxit2VtkkCMFNvE+bXgSVblDT
	prHrsvxGxgFYuXT9DuBDc1YpQL7O0MQF6iqWnDaQrQonHgBil+RGQifhPIRFEPZmLHVnADftrfe4v
	ynY382VQ==;
Received: from smtpout-02.galae.net ([185.246.84.56])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlz2-0000000CPt5-02Yk
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:11:01 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9E03C1A180F;
	Wed,  2 Dec 2026 15:10:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 70BEC6075F;
	Wed,  2 Dec 2026 15:10:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6CF4E11EA1C07;
	Wed, 02 Dec 2026 16:10:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796224254; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=09J6SlXAHaVow5anesph0oxvzPctfoU1RRsTWhK0sdE=;
	b=UitQc+M4cSAPASTDnYT2rzedbuo+cTWVaPCM25zF6hsqJ7ma+dFyImrca2stegm6gWWYod
	bCH7ANo17MRzlhGJqYZJ+xrcPBm1G3xn/Plxrd/V/5eJL3vZe9tCcXDjGt80gFoKseO1Wl
	a7/xLOTIv4nzaWf3H9LCxF3+k9BkeauRdDF1K3tSgTmY16g9jU2gIsv01aSO3Aa70c8QL7
	m8VNV+2wlBhhJYqQlSz0Z40fppPni0Fph2bCvIo72rVTFtVPL6O8OQYDG9IBLvehtuXdrm
	/Jvip8HWJgz/e1sQDR0jgGc7UTpji05yZFtL8yHQCGgUZqFnTREkviKrqLW4+g==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Wed, 02 Dec 2026 16:09:00 +0100
Subject: [PATCH v2 15/22] phy: cadence-torrent: factor out DP PLL frequency
 update
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-phy-cadence-torrent-ng-v2-15-0b493387347b@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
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
 Swapnil Jakhade <sjakhade@cadence.com>, Yuti Amonkar <yamonkar@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Chintan Vankar <c-vankar@ti.com>, 
 Abhash Kumar Jha <a-kumar2@ti.com>, 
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
X-CRM114-CacheID: sfid-20261202_151100_169575_73F866BA 
X-CRM114-Status: GOOD (  12.07  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Factor the "DP Rate Change - VCO Output settings" sequence, which was
duplicated at the initial PHY configuration and the link rate-change
paths, into a new tp_dp_update_pll_freq() helper.

No functional change intended.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 40 +++++++++++++++----------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index de4ff3a133ff..8acba13ab827 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -1171,6 +1171,23 @@ static void cdns_torrent_dp_pma_cmn_rate(struct tp_data *tp_data,
 			     XCVR_DIAG_HSCLK_DIV, hsclk_div_val);
 }
 
+static void tp_dp_update_pll_freq(struct tp_data *tp_data, struct tp_link *link,
+				  u32 bit_rate, bool ssc)
+{
+	/* DP Rate Change - VCO Output settings. */
+	if (tp_data->ref_clk_rate == CLK_19_2_MHZ)
+		/* PMA common configuration 19.2MHz */
+		cdns_torrent_dp_pma_cmn_vco_cfg_19_2mhz(tp_data, bit_rate, ssc);
+	else if (tp_data->ref_clk_rate == CLK_25_MHZ)
+		/* PMA common configuration 25MHz */
+		cdns_torrent_dp_pma_cmn_vco_cfg_25mhz(tp_data, bit_rate, ssc);
+	else if (tp_data->ref_clk_rate == CLK_100_MHZ)
+		/* PMA common configuration 100MHz */
+		cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(tp_data, bit_rate, ssc);
+
+	cdns_torrent_dp_pma_cmn_rate(tp_data, link, bit_rate, link->num_lanes);
+}
+
 /*
  * Perform register operations related to setting link rate, once powerstate is
  * set and PLL disable request was processed.
@@ -1203,18 +1220,8 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 
 	ndelay(200);
 
-	/* DP Rate Change - VCO Output settings. */
-	if (tp_data->ref_clk_rate == CLK_19_2_MHZ)
-		/* PMA common configuration 19.2MHz */
-		cdns_torrent_dp_pma_cmn_vco_cfg_19_2mhz(tp_data, dp->link_rate, dp->ssc);
-	else if (tp_data->ref_clk_rate == CLK_25_MHZ)
-		/* PMA common configuration 25MHz */
-		cdns_torrent_dp_pma_cmn_vco_cfg_25mhz(tp_data, dp->link_rate, dp->ssc);
-	else if (tp_data->ref_clk_rate == CLK_100_MHZ)
-		/* PMA common configuration 100MHz */
-		cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(tp_data, dp->link_rate, dp->ssc);
-
-	cdns_torrent_dp_pma_cmn_rate(tp_data, link, dp->link_rate, link->num_lanes);
+	/* Reconfigure registers associated with link rate */
+	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, dp->ssc);
 
 	/* Enable the associated PLL (cmn_pll0_en or cmn_pll1_en) */
 	tp_reg_set_bits(reg_base, PHY_PMA_PLL_RAW_CTRL, pll_mask);
@@ -1564,14 +1571,7 @@ static void cdns_torrent_dp_common_init(struct tp_data *tp_data,
 	 * PHY PMA registers configuration functions
 	 * Initialize PHY with max supported link rate, without SSC.
 	 */
-	if (tp_data->ref_clk_rate == CLK_19_2_MHZ)
-		cdns_torrent_dp_pma_cmn_vco_cfg_19_2mhz(tp_data, link->max_bit_rate, false);
-	else if (tp_data->ref_clk_rate == CLK_25_MHZ)
-		cdns_torrent_dp_pma_cmn_vco_cfg_25mhz(tp_data, link->max_bit_rate, false);
-	else if (tp_data->ref_clk_rate == CLK_100_MHZ)
-		cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(tp_data, link->max_bit_rate, false);
-
-	cdns_torrent_dp_pma_cmn_rate(tp_data, link, link->max_bit_rate, link->num_lanes);
+	tp_dp_update_pll_freq(tp_data, link, link->max_bit_rate, false);
 
 	/* take out of reset */
 	tp_dptx_deassert_phy_reset(tp_data);

-- 
2.56.1


