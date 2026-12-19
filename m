Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A66606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JsM4Fksf;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=SVHxgG8n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z4X4jaEI8l6JjPmkT+IRJJr5xXDr7LLtYsrFgehdnjs=; b=JsM4Fksf84+7Kp
	7mGtvrdleROpoolG7lQq4kCR7tGKHamSyLq8owXJ+2wPGeK+lqB+fkrwmDEctrtie3pLseTbDzV19
	pWxOtimsmhxpNpsemDlFIo6/HeCXPBHNqP8G3/+qOG65Mwtx0dEkyhV+IiXsaP4sJW2cg43dbrxnm
	VZtAe/ziXo8OCKseGdQlCqa7C6bIhrQQtACqv9tYn4uFqmsBLjxTtOvbgJHlcfQYvntYa6pdPm0Bq
	Ocu4OitjBxCIF38+7i78vj3OeRnwgtcSvibH5RuI7tBdpBZoQBqa+SzT6kf8zEFN2R/PzQXcEtiq0
	6Ze9hIN9Ewhhy6rzPhqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesgU-00000004gvo-2IVt;
	Sat, 19 Dec 2026 11:33:06 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesg7-00000004giu-0dwP
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:32:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680081;
	bh=z4X4jaEI8l6JjPmkT+IRJJr5xXDr7LLtYsrFgehdnjs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SVHxgG8ngyfbAyOFkW2lsttdQ6hJvsFd1tzflTQ59Z9XOPUAesoe9KL7xPyomQ0Z7
	 DHX6ATlV1mVjxexTGHDlxFvLST3sWGWqSbGXCEwxD2svGPyQGwZ1bG1Hxr1MUOVd6k
	 u0jg6tQtUH/h/6+d173dlJugdJ4ETxZP23vIwCeoyJDZf2X/5/14w8p61YXSxDnoE0
	 HM2dW8qNL82TDWh+uWPt2A9ByUlrMGLquXYC3u9BhL4eWrX4W19HzoqVNGcQ7C1LbS
	 qvJOs4K/OsDDbBVGXk5hzwVx0BNMGCuo9T24QVMbsbPoQaf12Bi3rUn96V4Y8nOEdB
	 TrOUNSfz/SNeA==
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
Subject: [PATCH v9 10/15] dmaengine: arm-dma350: Add linked-command pool infrastructure
Date: Sat, 19 Dec 2026 19:31:07 +0800
Message-ID: <20261219113112.2900649-11-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_033243_676160_CA910E7E 
X-CRM114-Status: GOOD (  20.18  )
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

Hardware command fetches need DMA-coherent storage with the register
words in header order. Keep those commands separate from CPU-only
descriptor metadata and the first command loaded through registers.

Provide bounded per-channel command-pool allocation and matching release
for prepared descriptors. Keep partial-allocation unwind complete and
separate the logical transfer limit from hardware command storage.

Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 121 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 116 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 29a9a5e2414467fada00469a5d57dc74631b6384..ed8272be8615a3b398009e2b9ecc11501db0aa6b 100644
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
@@ -52,6 +57,9 @@
 /* Engineering wait budget, not a hardware response-time limit. */
 #define D350_STOP_TIMEOUT_US	10000
 
+/* Bound atomic preparation work and command metadata. */
+#define D350_MAX_CMDS		256
+
 #define CH_STATUS		0x04
 #define CH_STAT_RESUMEWAIT	BIT(21)
 #define CH_STAT_PAUSED		BIT(20)
@@ -178,11 +186,45 @@ enum ch_cfg_memattr {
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
+/* An empty command changes only CTRL and the next-command pointer. */
+struct d350_bridge_cmd {
+	__le32 header;
+	__le32 ctrl;
+	__le64 link_addr;
+} __packed;
+
+struct d350_hw_cmd {
+	struct d350_slave_cmd *cmd;
+	dma_addr_t dma;
+	struct d350_bridge_cmd *bridge;
+	dma_addr_t bridge_dma;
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
@@ -197,6 +239,7 @@ struct d350_chan {
 	bool has_trig;
 	bool has_wrap;
 	bool coherent;
+	struct dma_pool *cmd_pool;
 };
 
 struct d350 {
@@ -211,14 +254,76 @@ static inline struct d350_chan *to_d350_chan(struct dma_chan *chan)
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
 
+static void d350_free_cmds(struct d350_chan *dch, struct d350_desc *desc)
+{
+	size_t i;
+
+	for (i = 0; i < desc->ncmds; i++) {
+		if (desc->cmds[i].cmd)
+			dma_pool_free(dch->cmd_pool, desc->cmds[i].cmd,
+				      desc->cmds[i].dma);
+		if (desc->cmds[i].bridge)
+			dma_pool_free(dch->cmd_pool, desc->cmds[i].bridge,
+				      desc->cmds[i].bridge_dma);
+	}
+}
+
+static struct d350_desc *d350_alloc_desc(struct d350_chan *dch,
+					 size_t ncmds, bool ring)
+{
+	struct d350_desc *desc;
+	size_t i;
+
+	if (ncmds > D350_MAX_CMDS)
+		return NULL;
+
+	desc = kzalloc_flex(*desc, cmds, ncmds, GFP_NOWAIT);
+	if (!desc)
+		return NULL;
+	desc->ncmds = ncmds;
+	for (i = 0; i < ncmds; i++) {
+		struct d350_hw_cmd *hw = &desc->cmds[i];
+
+		/* The first linear command is loaded directly from CPU memory. */
+		if (ring || i) {
+			hw->cmd = dma_pool_alloc(dch->cmd_pool, GFP_NOWAIT,
+						 &hw->dma);
+			if (!hw->cmd)
+				goto err_free;
+		}
+		if (!ring && i + 1 < ncmds) {
+			hw->bridge = dma_pool_alloc(dch->cmd_pool, GFP_NOWAIT,
+						    &hw->bridge_dma);
+			if (!hw->bridge)
+				goto err_free;
+		}
+	}
+
+	return desc;
+
+err_free:
+	d350_free_cmds(dch, desc);
+	kfree(desc);
+	return NULL;
+}
+
 static void d350_desc_free(struct virt_dma_desc *vd)
 {
-	kfree(to_d350_desc(vd));
+	struct d350_desc *desc = to_d350_desc(vd);
+	struct d350_chan *dch = to_d350_chan(vd->tx.chan);
+
+	d350_free_cmds(dch, desc);
+	kfree(desc);
 }
 
 static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
@@ -230,7 +335,7 @@ static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
 	u16 xsizehi;
 	u32 *cmd;
 
-	desc = kzalloc_obj(*desc, GFP_NOWAIT);
+	desc = d350_alloc_desc(dch, 0, false);
 	if (!desc)
 		return NULL;
 
@@ -271,7 +376,7 @@ static struct dma_async_tx_descriptor *d350_prep_memset(struct dma_chan *chan,
 	u16 xsizehi;
 	u32 *cmd;
 
-	desc = kzalloc_obj(*desc, GFP_NOWAIT);
+	desc = d350_alloc_desc(dch, 0, false);
 	if (!desc)
 		return NULL;
 
@@ -657,7 +762,7 @@ static int d350_probe(struct platform_device *pdev)
 	writel_relaxed(reg | INTREN_ANYCHINTR_EN,
 		       base + DMANSECCTRL + NSEC_CTRL);
 
-	/* Would be nice to have per-channel caps for this... */
+	/* Advertise memset only if every usable channel supports wrap. */
 	memset = true;
 	for (int i = 0; i < nchan; i++) {
 		struct d350_chan *dch = &dmac->channels[i];
@@ -690,6 +795,12 @@ static int d350_probe(struct platform_device *pdev)
 		writel_relaxed(reg, dch->base + CH_LINKATTR);
 
 		dch->coherent = coherent;
+		dch->cmd_pool = dmam_pool_create("dma350-cmd", dev,
+						 sizeof(struct d350_slave_cmd),
+						 SMP_CACHE_BYTES, 0);
+		if (!dch->cmd_pool)
+			return -ENOMEM;
+
 		dch->vc.desc_free = d350_desc_free;
 		vchan_init(&dch->vc, &dmac->dma);
 	}
-- 
2.54.0


