Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2622606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 01:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tAg6nA38;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=EYeCWH+x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c1QwxVnD9nYG6SG2MNZBpdijv6Qv7eqPivai9JWigSU=; b=tAg6nA38Z03cId
	ggP4sIe6XBYPWM5WZsU5XRah/bH0Bt4p9v8UPDCEooyObIAN1kb8AXuzIgrRCax8sirH9CGl2CivJ
	HAyaZWInL92a84fqafsWV+cGgxJzJ5zIM5k1QhFz69xE417H90f2qnHS5EVbAm+MxKlASakGahvG1
	icVf3CWbIm+qyyYpY29fhBq6ib0r+HBl6mDBy7v6bzU8eTzpG+LPdLV51x7HOTpfy2nrBjVbLnjuc
	laBQfyGqWlPeuoR58MfDMksSgs2RyD7yt00lQ9ZMTDC6M+t4Vrs73s+dSVEFH4G1ZemY6sYps28Lw
	yroBwqRI83+OTACQ/s8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqEd-00000002q0c-1W38;
	Mon, 30 Nov 2026 01:31:15 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqEB-00000002pka-2mXi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 01:30:55 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 389B042A36;
	Mon, 30 Nov 2026 12:30:40 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796002240;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=c1QwxVnD9nYG6SG2MNZBpdijv6Qv7eqPivai9JWigSU=;
	b=EYeCWH+xEAvsE8JprnjtJQ1gbpsfYbMc8AUp/zBHsyv/cTZ87JIucFVRpBT6q2ecw0jmh9
	cwb0puMxLSWBsM4Y2p49Mu7pbcgyGsgf2HRDGSjZF70scQVjhLapL/FzE2roB4ys+/sov8
	Vbyl8MbJxZdNb7Sl9eXi9SisgrDGOwXhmDGRISdw96qUV0HvV0SgBVcGEHniBTpAXf8lAI
	n1TZ7u1jwYeYa8NZTlQ8dLpZ8sj/HwUVhWZIaJ19AuiGw4bPD+vdsvxJS+MYT3xf5sg4j5
	g/7DSOGJbYkxVPIsW6d7QcyouY4Jo7Wyz35XTpCUHtXqc8xuDu6T9FxJNqoOGw==
X-GPT-Reason: legitimate; This is a technical software patch notification
	involving Linux kernel networking drivers (net: stmmac). The content
	is highly specific and technical, matching the personal/professional
	context of the recipient's mailbox (alastair@d-silva.org). The
	sender identity (alastair@d-silva.org) perfectly matches the recipient's
	domain and the "Signed-off-by" signature, and there are no phishing
	indicators, urgency, or suspicious URLs.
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
Subject: [PATCH v2 5/7] net: stmmac: dwmac-sun55i: Enable optional MSI-Lite0 clocks on A733
Date: Mon, 30 Nov 2026 12:30:00 +1100
Message-ID: <20261130013002.3513695-6-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130013002.3513695-1-alastair@d-silva.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_173047_851189_AC3957BC 
X-CRM114-Status: GOOD (  14.66  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the optional ahb-msi-lite0 and mbus-msi-lite0 bus fabric clocks
when provided in the A733 GMAC210 device tree node so the shared
MSI-Lite0 fabric remains clocked during clk_disable_unused() without
marking the gates CLK_IS_CRITICAL in the CCU driver.

Assisted-by: LLM
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
index e311d5fccfbb..648e2f9a1b0d 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
@@ -11,6 +11,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/bits.h>
+#include <linux/clk.h>
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -77,10 +78,23 @@ static const struct regmap_config sun60i_a733_regmap_cfg = {
 static int sun60i_gmac210_init_resources(struct platform_device *pdev,
 					 struct sun55i_gmac *gmac)
 {
+	static const char * const msi_clks[] = {
+		"ahb-msi-lite0",
+		"mbus-msi-lite0",
+	};
 	struct device *dev = &pdev->dev;
 	struct reset_control *ahb_reset;
 	void __iomem *base;
 
+	for (unsigned int i = 0; i < ARRAY_SIZE(msi_clks); i++) {
+		struct clk *clk = devm_clk_get_optional_enabled(dev, msi_clks[i]);
+
+		if (IS_ERR(clk))
+			return dev_err_probe(dev, PTR_ERR(clk),
+					     "Failed to enable %s clock\n",
+					     msi_clks[i]);
+	}
+
 	/*
 	 * Get the configuration region out of reset before changing it.
 	 * stmmac core holds the same shared reset but only deasserts it later.
-- 
2.53.0


