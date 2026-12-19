Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDB6606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jbNSbOi1;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=XQI5Aihg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Oigxdl01dYkh6llpjN1Ko7sAc8WdWuMsMOJGz3Im9Mk=; b=jbNSbOi1ZQcHXx
	t6KWKlY8dLxvunHF9HkqXbqNu85i/oyWNRRAK6z4M0y48Dy6y5cmQ4bzoxI+Rrp+lkRJg5WZdt+yD
	nwJOlFpvGV6yiGPXu2T2ube6TQfAtEbw+jj//E0t/RJ3q+CdDevWGjRMUUpGyQetJgC07+FJ9Bleh
	vvBLqcxbl+jSjLW+m8SVolCRRPRK/ZXLdSfZceAULvEjRveGxaga49xj05DwcDq+fJ4w882mtKgGg
	uOfP7X/mcOhi/WwOhobKCGK2ypIlWBJ0XeF3W0zlEiqO0C0KYGRDHUvXn+OQywUvjpadvqVZ3Q+og
	c0wHH9dNiLV7tpf9ryEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeshK-00000004hSX-27tK;
	Sat, 19 Dec 2026 11:33:58 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesge-00000004h3o-2rab
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:33:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680115;
	bh=Oigxdl01dYkh6llpjN1Ko7sAc8WdWuMsMOJGz3Im9Mk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=XQI5AihgvagrIeN7U9kzT73e+dtVhLrOHgs++37p/N1KQHTQIp0x66MnnqI8b7p0J
	 1hIH4/IMVFy8spFA9uoiCpdncqKW3NbeF9L809ZV3V4xHYov4VNS6wZkcng8xakct7
	 Ss6yEFsVV9fXlddmffUSrSUqFV1RAOGUVjCh5SEfypqZlmx1N30RnfEXnROiND/xRU
	 TuaKaGA5w2BHONXe8xjqJYddqZQp58h7+0hUI/UkeMuj1xcaHYUGAYNU/OXyGNTR5i
	 ZWxjYUpm5xaMwbNduuN9RMwb+l3KVQ3SPX82hPA4EqBWJmqtm+BjRcCl9maGKk/Fed
	 /g57jtVIM+giw==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com,
	joakim.zhang@cixtech.com
Subject: [PATCH v9 15/15] dmaengine: arm-dma350: Support integration clocks and resets
Date: Sat, 19 Dec 2026 19:31:12 +0800
Message-ID: <20261219113112.2900649-16-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_033317_005781_01356EAB 
X-CRM114-Status: GOOD (  12.08  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DMA-350 integrations may gate the controller with a clock or hold it in
reset. Enable an optional clock and deassert an optional reset before
accessing the controller registers.

Use the deasserted reset helper rather than requesting a reset pulse.
This also supports reset controllers that only implement assert and
deassert operations.

Both resources remain optional, so existing integrations without them
are unchanged.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 8df3b84bafeaae9e05099181534d9272e234b505..421685818d486927bf022505f0460443092b41e9 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -8,6 +8,7 @@
 #include <linux/byteorder/generic.h>
 #include <linux/cache.h>
 #include <linux/cleanup.h>
+#include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/dmaengine.h>
 #include <linux/dmapool.h>
@@ -19,6 +20,7 @@
 #include <linux/of_dma.h>
 #include <linux/overflow.h>
 #include <linux/platform_device.h>
+#include <linux/reset.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
 #include <linux/sort.h>
@@ -1267,12 +1269,24 @@ static void d350_free_chan_resources(struct dma_chan *chan)
 static int d350_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	struct reset_control *reset;
+	struct clk *clk;
 	struct d350 *dmac;
 	void __iomem *base;
 	u32 reg;
 	int ret, nchan, dw, aw, r, p;
 	bool coherent, memset;
 
+	clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "failed to enable clock\n");
+
+	reset = devm_reset_control_get_optional_exclusive_deasserted(dev, NULL);
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset),
+				     "failed to deassert reset\n");
+
 	base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(base))
 		return PTR_ERR(base);
-- 
2.54.0


