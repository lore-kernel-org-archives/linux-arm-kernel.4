Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABA1606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ARWmOYBg;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=cjX7UMVT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0FZEZjweeoQh/WzdaKZc5vp9hh71fywwHY47T+gfrx0=; b=ARWmOYBgT7mbo0
	q/AXsq/W40cjYyXIftHMUKb2YhpoM6nph8rk7KIVNnOIhwj7T1Mj18jXTfHf8S+F/lIw84DBlJEK9
	tcVgenGeyids6dTg1MiwukxXdNZKb4niiqmcuQthIPtlOsIZNJyCnwZ0CF8CHSNGSwWz0sK87UK9I
	LVEKhrImRuKW2Uemj4m/pKBI843xzIM1JwF/Qf3TLEA8KJw+fmwL37QG8cWxgvmFld3j9ocaX7OS7
	e3Ars5eR8jT33WIZSmaA76Ey+iys4XcBFcSBh+GvPSydBJUtmjHgSPgkzZUrpe40FOq2ujtfNescq
	7h1MDwRMs55yllCJXfMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeshK-00000004hRx-0IZ3;
	Sat, 19 Dec 2026 11:33:58 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesgS-00000004guU-1BWD
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:33:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680102;
	bh=0FZEZjweeoQh/WzdaKZc5vp9hh71fywwHY47T+gfrx0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=cjX7UMVTk0o3UWiTANd10rT7ZcafXhP6GP7nMXycwnlJeF8rjSZaIGHJbiYY4hCiB
	 gRjAz/xtnth53z6x55554hKhmF7Kar+ydpobC5fZ615EKSkE9DJL106lRIQW9RGoI5
	 AuP7wLlbjMVb+FkZ/l2u39bV1f1drHDl7qlGjyu+GTh4q9VNhIU5rht6qhT6NVs8HI
	 1RdWHLtTZA5TriuUpvKMhCNonusYJepu9ZnlgSdKUWcVGQrooAWpMfSgGiVf2R3mu+
	 HtEaoIbxcf7+D5sUPlUhnWw2L5zYdAEIXHc7ckPjGhzVVYNdLqCohV3wK7AAhuz/f7
	 oYvxbatCblnVw==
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
Subject: [PATCH v9 13/15] dmaengine: arm-dma350: Add cyclic transfers
Date: Sat, 19 Dec 2026 19:31:10 +0800
Message-ID: <20261219113112.2900649-14-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_033306_213001_F042DC9E 
X-CRM114-Status: GOOD (  17.49  )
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

Build a bounded coherent peripheral command ring and retain its endpoint
mapping until release. Honor DMA_PREP_INTERRUPT for period notifications.

Derive the ring position from the incrementing memory-side address, not
from independently reloaded link and size registers or interrupt counts.
Require a continuous buffer and its one-past end in one 4 GiB window,
disable register reload and REGCLEAR, and reload sizes for each period.
Read a single address word and handle the end-pointer-to-base boundary
explicitly without a cached-residue fallback.

Keep hardware chaining active during position queries and leave error
reporting and descriptor lifetime separate from position calculation.

Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 119 +++++++++++++++++++++++++++++++++------
 1 file changed, 103 insertions(+), 16 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 4927f31fa4657d49d4be5c0aec47addcaf664b68..8df3b84bafeaae9e05099181534d9272e234b505 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -261,6 +261,8 @@ struct d350_desc {
 	size_t ncmds;
 	size_t bytes;
 	u8 tsz;
+	dma_addr_t buf_addr;
+	bool cyclic;
 	struct d350_hw_cmd cmds[] __counted_by(ncmds);
 };
 
@@ -702,6 +704,65 @@ d350_prep_slave_sg(struct dma_chan *dchan, struct scatterlist *sgl,
 	return NULL;
 }
 
+static struct dma_async_tx_descriptor *
+d350_prep_dma_cyclic(struct dma_chan *dchan, dma_addr_t buf_addr,
+		     size_t buf_len, size_t period_len,
+		     enum dma_transfer_direction direction, unsigned long flags)
+{
+	struct d350_chan *dch = to_d350_chan(dchan);
+	struct d350_desc setup = { .direction = direction };
+	struct d350_desc *desc;
+	enum dma_slave_buswidth width;
+	enum ch_ctrl_donetype donetype;
+	dma_addr_t dev_dma_addr;
+	dma_addr_t end;
+	size_t periods;
+	size_t period;
+	u32 maxburst;
+
+	if (!buf_len || !period_len || buf_len % period_len ||
+	    buf_len > U32_MAX || !is_slave_direction(direction))
+		return NULL;
+	periods = buf_len / period_len;
+	if (periods > D350_MAX_CMDS ||
+	    check_add_overflow(buf_addr, (dma_addr_t)buf_len, &end) ||
+	    upper_32_bits(buf_addr) != upper_32_bits(end))
+		return NULL;
+	if (d350_slave_params(dch, &setup, &dev_dma_addr, &width, &maxburst))
+		return NULL;
+	if (!IS_ALIGNED(buf_addr | dev_dma_addr | period_len, width))
+		goto err_unmap;
+
+	desc = d350_alloc_desc(dch, periods, true);
+	if (!desc)
+		goto err_unmap;
+	desc->direction = direction;
+	desc->config = setup.config;
+	desc->dev_addr = setup.dev_addr;
+	desc->mapped = true;
+	desc->bytes = buf_len;
+	desc->cyclic = true;
+	desc->buf_addr = buf_addr;
+	donetype = flags & DMA_PREP_INTERRUPT ?
+		CH_CTRL_DONETYPE_CMD : CH_CTRL_DONETYPE_NONE;
+
+	for (period = 0; period < periods; period++) {
+		dma_addr_t mem = buf_addr + period * period_len;
+		dma_addr_t next = desc->cmds[(period + 1) % periods].dma;
+
+		d350_fill_slave_cmd(dch, desc, desc->cmds[period].cmd, mem,
+				    dev_dma_addr, period_len, true, next,
+				    direction, width, maxburst, donetype);
+	}
+	desc->slave = *desc->cmds[0].cmd;
+
+	return vchan_tx_prep(&dch->vc, &desc->vd, flags);
+
+err_unmap:
+	d350_unmap_peripheral(dch, &setup);
+	return NULL;
+}
+
 static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
 		dma_addr_t dest, dma_addr_t src, size_t len, unsigned long flags)
 {
@@ -934,8 +995,24 @@ static u32 d350_desc_bytes(struct d350_desc *desc)
 	return desc->bytes;
 }
 
+static bool d350_get_cyclic_residue(struct d350_chan *dch, u32 *residue)
+{
+	struct d350_desc *desc = dch->desc;
+	u32 reg = desc->direction == DMA_MEM_TO_DEV ? CH_SRCADDR : CH_DESADDR;
+	u32 offset;
+
+	/* Preparation keeps the whole buffer, including its end, in one window. */
+	offset = readl(dch->base + reg) - lower_32_bits(desc->buf_addr);
+	if (offset > desc->bytes)
+		return false;
+	*residue = desc->bytes - offset;
+	return true;
+}
+
 static bool d350_get_active_residue(struct d350_chan *dch, u32 *residue)
 {
+	if (dch->desc->cyclic)
+		return d350_get_cyclic_residue(dch, residue);
 	if (dch->desc->ncmds)
 		return d350_get_sg_residue(dch, residue);
 
@@ -1090,7 +1167,7 @@ static irqreturn_t d350_irq(int irq, void *data)
 	struct d350_chan *dch = data;
 	struct virt_dma_desc *vd;
 	struct d350_desc *desc;
-	u32 residue;
+	u32 residue = 0;
 	u32 ch_status;
 	u32 irq_status;
 	u32 errinfo = 0;
@@ -1121,26 +1198,34 @@ static irqreturn_t d350_irq(int irq, void *data)
 
 	vd = &desc->vd;
 	if (irq_status & CH_STAT_INTR_ERR) {
-		if (errinfo & (CH_ERRINFO_AXIRDPOISERR | CH_ERRINFO_AXIRDRESPERR))
-			vd->tx_result.result = DMA_TRANS_READ_FAILED;
-		else if (errinfo & CH_ERRINFO_AXIWRRESPERR)
-			vd->tx_result.result = DMA_TRANS_WRITE_FAILED;
-		else
-			vd->tx_result.result = DMA_TRANS_ABORTED;
-
-		/* Fault state has no guaranteed precise residue. */
+		/* Fault/forced-writeback state has no guaranteed precise residue. */
 		residue = d350_desc_bytes(desc);
-		vd->tx_result.residue = residue;
+		if (!desc->cyclic) {
+			if (errinfo & (CH_ERRINFO_AXIRDPOISERR | CH_ERRINFO_AXIRDRESPERR))
+				vd->tx_result.result = DMA_TRANS_READ_FAILED;
+			else if (errinfo & CH_ERRINFO_AXIWRRESPERR)
+				vd->tx_result.result = DMA_TRANS_WRITE_FAILED;
+			else
+				vd->tx_result.result = DMA_TRANS_ABORTED;
+			vd->tx_result.residue = residue;
+		}
 		dch->status = DMA_ERROR;
 		dch->residue = residue;
 		dch->desc = NULL;
-		vchan_cookie_complete(vd);
+		if (desc->cyclic)
+			vchan_terminate_vdesc(vd);
+		else
+			vchan_cookie_complete(vd);
 	} else {
-		dch->status = DMA_COMPLETE;
-		dch->residue = 0;
-		dch->desc = NULL;
-		vchan_cookie_complete(vd);
-		d350_start_next(dch);
+		if (desc->cyclic) {
+			vchan_cyclic_callback(vd);
+		} else {
+			dch->status = DMA_COMPLETE;
+			dch->residue = 0;
+			dch->desc = NULL;
+			vchan_cookie_complete(vd);
+			d350_start_next(dch);
+		}
 	}
 
 	return IRQ_HANDLED;
@@ -1234,6 +1319,7 @@ static int d350_probe(struct platform_device *pdev)
 	dma_cap_set(DMA_MEMCPY, dmac->dma.cap_mask);
 	dmac->dma.device_prep_dma_memcpy = d350_prep_memcpy;
 	dmac->dma.device_prep_slave_sg = d350_prep_slave_sg;
+	dmac->dma.device_prep_dma_cyclic = d350_prep_dma_cyclic;
 	dmac->dma.device_pause = d350_pause;
 	dmac->dma.device_resume = d350_resume;
 	dmac->dma.device_terminate_all = d350_terminate_all;
@@ -1294,6 +1380,7 @@ static int d350_probe(struct platform_device *pdev)
 
 		if (d350_slave_supported(dch)) {
 			dma_cap_set(DMA_SLAVE, dmac->dma.cap_mask);
+			dma_cap_set(DMA_CYCLIC, dmac->dma.cap_mask);
 			dmac->dma.directions |= BIT(DMA_MEM_TO_DEV) |
 						BIT(DMA_DEV_TO_MEM);
 		}
-- 
2.54.0


