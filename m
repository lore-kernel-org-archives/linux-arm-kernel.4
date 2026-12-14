Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD1B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pB9vIeyj;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=S9pv2NHa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nr3Pvw3sX34nJvto6p1uTIxEiM9W1OQJfMUU3P0fc6s=; b=pB9vIeyjcV9Z/G
	Wm+s+kctvQBm9UT6acBBp/KJ6fRM+wXAXmlUyGmV5LxRL2eqplh3Mz8Vj/XRFQSPjGkI7Emm/Y5O9
	62M4Qg41+sXS3vfHfNR1KsUWS4dDl4vL9CROLmVzDsP4mSYFddOqHGAOTtYsm97Pd4LPBHFw6gUTV
	n8BqpIoA5eI9rmpzTmfwZ3R7BqgPQ8+lu5GZtaVHNG6YZCjofBFxqpK+B6hKtZ0isDY8IQTa48XyY
	EPjVYWst4iCiJqdw7X+spHDPZz25s2SxoPLXttNNYs9La4OPn99G7i978ZceuR5e02345DEYuoBHC
	lJfVMn6waJ78f7IrYoHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3jx-00000007D6Z-3JOp;
	Mon, 14 Dec 2026 10:57:09 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3jn-00000007CtW-3DOa
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:57:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245928;
	bh=Nr3Pvw3sX34nJvto6p1uTIxEiM9W1OQJfMUU3P0fc6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=S9pv2NHa0/C09lvVYnQY0LioznkU0JeAOVvLivuVoloNZZLYKX9M6fauvt1fsNuCi
	 Dbu4y7ExBDScAPNT82CWXhwaRV0ZP228a9nUFQVU6WSOPArLJoOUJ9NZ6sM/Xpk7bC
	 a5HqfrNOxvKRSM6NqHtywQMbVgipNLnodk/GtIS7ptqHkXyq8cTBW+MtB/MUEmrnIY
	 +HD9yy5/Miovnop2wOpqp/UUJAuGmbgX7lX1QX3KuEWnWTRtE47cwF7C9/NQDSZfC5
	 rPfCikpl3Eg5f431SqfxGqL3VkeLrO4otVP1t6wxBIHQESFixKYQlgVf7KezPyqVCe
	 /u3li0hmN+rtA==
From: Jelly Jia <jelly.jia@cixtech.com>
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
	jelly.jia@cixtech.com
Subject: [PATCH v8 10/15] dmaengine: arm-dma350: Add linked-command pool infrastructure
Date: Mon, 14 Dec 2026 18:56:27 +0800
Message-ID: <20261214105632.1938335-11-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_025700_147519_D1A366DA 
X-CRM114-Status: GOOD (  15.96  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jelly Jia <Jelly.Jia@cixtech.com>

Peripheral command links are fetched by the DMA engine rather than
loaded only by the CPU. Describe their little-endian layout explicitly
and provide a coherent pool with cacheline-aligned allocations.

Embed the command-address metadata in a flexible descriptor array to
avoid a second metadata allocation. Keep CPU-loaded memcpy and memset
commands in native byte order. Hardware command buffers remain separate
coherent pool allocations.

This prepares allocation and release without advertising slave support.

Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 63 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 271e014d0a19..0144b6ed8f8d 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -3,14 +3,19 @@
 // Arm DMA-350 driver
 
 #include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/byteorder/generic.h>
+#include <linux/cache.h>
 #include <linux/cleanup.h>
 #include <linux/dma-mapping.h>
 #include <linux/dmaengine.h>
+#include <linux/dmapool.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/slab.h>
 
 #include "dmaengine.h"
 #include "virt-dma.h"
@@ -177,11 +182,36 @@ enum ch_cfg_memattr {
 	MEMATTR_WB = 0xff
 };
 
+/* Register-update words in the order selected by the slave header. */
+struct d350_slave_cmd {
+	__le32 header;
+	__le32 ctrl;
+	__le64 src_addr;
+	__le64 dst_addr;
+	__le32 xsize;
+	__le32 xsizehi;
+	__le32 src_transcfg;
+	__le32 dst_transcfg;
+	__le32 xaddrinc;
+	__le32 trigincfg;
+	__le64 link_addr;
+} __packed;
+
+struct d350_hw_cmd {
+	struct d350_slave_cmd *cmd;
+	dma_addr_t dma;
+};
+
 struct d350_desc {
 	struct virt_dma_desc vd;
-	u32 command[16];
+	union {
+		u32 command[16];
+		struct d350_slave_cmd slave;
+	};
+	size_t ncmds;
 	size_t bytes;
 	u8 tsz;
+	struct d350_hw_cmd cmds[] __counted_by(ncmds);
 };
 
 struct d350_chan {
@@ -200,6 +230,7 @@ struct d350_chan {
 
 struct d350 {
 	struct dma_device dma;
+	struct dma_pool *cmd_pool;
 	int nchan;
 	int nreq;
 	struct d350_chan channels[] __counted_by(nchan);
@@ -210,14 +241,34 @@ static inline struct d350_chan *to_d350_chan(struct dma_chan *chan)
 	return container_of(chan, struct d350_chan, vc.chan);
 }
 
+static inline struct d350 *d350_chan_to_dmac(struct d350_chan *dch)
+{
+	return container_of(dch->vc.chan.device, struct d350, dma);
+}
+
 static inline struct d350_desc *to_d350_desc(struct virt_dma_desc *vd)
 {
 	return container_of(vd, struct d350_desc, vd);
 }
 
+static void d350_free_cmds(struct d350 *dmac, struct d350_desc *desc)
+{
+	size_t i;
+
+	for (i = 0; i < desc->ncmds; i++) {
+		if (desc->cmds[i].cmd)
+			dma_pool_free(dmac->cmd_pool, desc->cmds[i].cmd,
+				      desc->cmds[i].dma);
+	}
+}
+
 static void d350_desc_free(struct virt_dma_desc *vd)
 {
-	kfree(to_d350_desc(vd));
+	struct d350_desc *desc = to_d350_desc(vd);
+	struct d350 *dmac = d350_chan_to_dmac(to_d350_chan(vd->tx.chan));
+
+	d350_free_cmds(dmac, desc);
+	kfree(desc);
 }
 
 static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
@@ -611,6 +662,11 @@ static int d350_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	dmac->nchan = nchan;
+	dmac->cmd_pool = dmam_pool_create("dma350-cmd", dev,
+					  sizeof(struct d350_slave_cmd),
+					  SMP_CACHE_BYTES, 0);
+	if (!dmac->cmd_pool)
+		return -ENOMEM;
 
 	reg = readl_relaxed(base + DMAINFO + DMA_BUILDCFG1);
 	dmac->nreq = FIELD_GET(DMA_CFG_NUM_TRIGGER_IN, reg);
@@ -641,7 +697,7 @@ static int d350_probe(struct platform_device *pdev)
 	writel_relaxed(reg | INTREN_ANYCHINTR_EN,
 		       base + DMANSECCTRL + NSEC_CTRL);
 
-	/* Would be nice to have per-channel caps for this... */
+	/* Advertise memset only if every usable channel supports wrap. */
 	memset = true;
 	for (int i = 0; i < nchan; i++) {
 		struct d350_chan *dch = &dmac->channels[i];
@@ -676,6 +732,7 @@ static int d350_probe(struct platform_device *pdev)
 		dch->coherent = coherent;
 		dch->vc.desc_free = d350_desc_free;
 		vchan_init(&dch->vc, &dmac->dma);
+
 	}
 
 	if (memset) {
-- 
2.54.0


