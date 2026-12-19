Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA30606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cx0+zz0P;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=NWkFxd1Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jykLetB2BkslE+iwPPPtL8tbSuTPaCYA35UgFofkkqo=; b=Cx0+zz0PD04zCV
	9cZaIvrlSvhP88AJmgpH3fasT3rJnIPN8r0BGTw+tYvo/ynmuafHXTODtB0MdeioRGYHNVbq8b94w
	ebQem9tTsqXHEIT9Jp27z3Y5xpgKh8jmD/2XWrwmB/AoP2UuAP6ltSKxTXa1p2mxom0g52jaDIV8l
	GgynDODdolkIRykwRrM6u0F/ixkUPyO9Cl5hPvwuyoE2PldG7E6qt0EKHHeXg+rH8rb8YH/jXj1lW
	BqTN+W4spGoDT5q/CPbY9G0kqa8+irP6FFoueO5fVan7nJPXqR+79outJvSBXkLK5X/nPXnbVFUgx
	0Acxcb34zsS3CCN2lEFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesft-00000004gZr-25Bc;
	Sat, 19 Dec 2026 11:32:29 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesfX-00000004gMg-40ly
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:32:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680043;
	bh=jykLetB2BkslE+iwPPPtL8tbSuTPaCYA35UgFofkkqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NWkFxd1QpdHpYfnqJZCqS2+/q7Mfl/Br9bKV9I2xmZffNaFKH1nDqwX27snLi5Gt5
	 WoruN8qRLhSnJGAs/E0t/UyAqe8iW3C8nvQhDzdoaBOgfAJ9P+hbbaWECPp4hLoU7r
	 fuOIhDKMffBwtoEmmcirju1FdQye8EY33pd/9+GeWF6gmum0vgl5GaFy2SZ9sKrent
	 Y/sQ+87tvk3gNADl3NSiGIz78Ty4tZtO7hiT6iXhTa8z+A/gl7sNy21HEUcTd1d349
	 bD7d1Tjb7kIVCXC0ZgWZucl4DznOOl0WSbOpHvVG78wOlDW+8bmPeOtzg9oI0VuCMk
	 yDLI7LvCwQDcQ==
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
Subject: [PATCH v9 05/15] dmaengine: arm-dma350: Serialize IRQ and termination state
Date: Sat, 19 Dec 2026 19:31:02 +0800
Message-ID: <20261219113112.2900649-6-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_033208_346633_DC97B8DD 
X-CRM114-Status: GOOD (  21.27  )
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

The interrupt handler samples status before locking and assumes an active
descriptor, while termination can detach that descriptor concurrently.
Completion can also leave a stale active pointer or overwrite the status of
a failed cookie with another transfer.

Pair status sampling and descriptor handling under the channel lock,
acknowledge only the W1C completion/error status, and detach completed
descriptors. Preserve errors until termination resets the channel state.
Wait for both ENABLECMD and STOPCMD to clear and synchronize the IRQ
before releasing terminated descriptors, including when channel resources
are freed. STOPCMD alone can read as zero when a stop request is ignored.
The initial 10 ms wait is an engineering warning threshold, not a hardware
bound. If it expires, warn and keep waiting with sleepable polling rather
than release resources that hardware may still access. An unresponsive
channel can therefore block synchronous termination or resource release
indefinitely.

Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 107 +++++++++++++++++++++++++++++++--------
 1 file changed, 87 insertions(+), 20 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 78253460d2419ac3db598e50481b911cdebe3cc9..4c9ddfe0ddfe529277fae78292e0fee440aa7061 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -6,6 +6,7 @@
 #include <linux/dmaengine.h>
 #include <linux/dma-mapping.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/of.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
@@ -47,6 +48,9 @@
 #define CH_CMD_CLEAR		BIT(1)
 #define CH_CMD_ENABLE		BIT(0)
 
+/* Engineering wait budget, not a hardware response-time limit. */
+#define D350_STOP_TIMEOUT_US	10000
+
 #define CH_STATUS		0x04
 #define CH_STAT_RESUMEWAIT	BIT(21)
 #define CH_STAT_PAUSED		BIT(20)
@@ -351,8 +355,8 @@ static int d350_terminate_all(struct dma_chan *chan)
 		if (dch->status != DMA_ERROR)
 			vchan_terminate_vdesc(&dch->desc->vd);
 		dch->desc = NULL;
-		dch->status = DMA_COMPLETE;
 	}
+	dch->status = DMA_COMPLETE;
 	vchan_get_all_descriptors(&dch->vc, &list);
 	list_splice_tail(&list, &dch->vc.desc_terminated);
 	spin_unlock_irqrestore(&dch->vc.lock, flags);
@@ -360,10 +364,37 @@ static int d350_terminate_all(struct dma_chan *chan)
 	return 0;
 }
 
+static void d350_wait_for_stop(struct d350_chan *dch)
+{
+	u32 cmd;
+	int ret;
+
+	/*
+	 * STOPCMD can read as zero when a stop request is ignored. ENABLECMD
+	 * must also be clear before old descriptors and mappings can be freed.
+	 * The initial timeout only triggers a warning; keep waiting rather than
+	 * returning while hardware may still access those resources.
+	 */
+	ret = readl_poll_timeout(dch->base + CH_CMD, cmd,
+				 !(cmd & (CH_CMD_ENABLE | CH_CMD_STOP)),
+				 10, D350_STOP_TIMEOUT_US);
+	if (ret) {
+		dev_warn(dch->vc.chan.device->dev,
+			 "channel %d stop delayed (CMD=%#x); waiting for hardware\n",
+			 dch->vc.chan.chan_id, cmd);
+		readl_poll_timeout(dch->base + CH_CMD, cmd,
+				   !(cmd & (CH_CMD_ENABLE | CH_CMD_STOP)),
+				   1000, 0);
+	}
+}
+
 static void d350_synchronize(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
 
+	/* Wait for hardware before synchronizing IRQs and callbacks. */
+	d350_wait_for_stop(dch);
+	synchronize_irq(dch->irq);
 	vchan_synchronize(&dch->vc);
 }
 
@@ -405,6 +436,10 @@ static void d350_start_next(struct d350_chan *dch)
 {
 	u32 hdr, *reg;
 
+	/* Preserve the failed cookie's status until the channel is terminated. */
+	if (dch->status == DMA_ERROR)
+		return;
+
 	dch->desc = to_d350_desc(vchan_next_desc(&dch->vc));
 	if (!dch->desc)
 		return;
@@ -469,17 +504,43 @@ static void d350_issue_pending(struct dma_chan *chan)
 static irqreturn_t d350_irq(int irq, void *data)
 {
 	struct d350_chan *dch = data;
-	struct device *dev = dch->vc.chan.device->dev;
-	struct virt_dma_desc *vd = &dch->desc->vd;
+	struct virt_dma_desc *vd;
+	struct d350_desc *desc;
+	u32 residue;
 	u32 ch_status;
+	u32 irq_status;
+	u32 errinfo = 0;
+
+	/* Avoid contending on channels which did not raise this shared IRQ. */
+	if (!(readl(dch->base + CH_STATUS) &
+	      (CH_STAT_INTR_DONE | CH_STAT_INTR_ERR)))
+		return IRQ_NONE;
+
+	/* Re-read status under the lock before associating a descriptor. */
+	spin_lock(&dch->vc.lock);
 
 	ch_status = readl(dch->base + CH_STATUS);
-	if (!ch_status)
+	irq_status = ch_status & (CH_STAT_INTR_DONE | CH_STAT_INTR_ERR);
+	if (!irq_status) {
+		spin_unlock(&dch->vc.lock);
 		return IRQ_NONE;
+	}
 
-	if (ch_status & CH_STAT_INTR_ERR) {
-		u32 errinfo = readl_relaxed(dch->base + CH_ERRINFO);
+	/* INTR bits are read-only; clearing W1C STAT_ERR also clears ERRINFO. */
+	if (irq_status & CH_STAT_INTR_ERR)
+		errinfo = readl_relaxed(dch->base + CH_ERRINFO);
 
+	writel_relaxed(ch_status & (CH_STAT_DONE | CH_STAT_ERR),
+		       dch->base + CH_STATUS);
+
+	desc = dch->desc;
+	if (!desc) {
+		spin_unlock(&dch->vc.lock);
+		return IRQ_HANDLED;
+	}
+
+	vd = &desc->vd;
+	if (irq_status & CH_STAT_INTR_ERR) {
 		if (errinfo & (CH_ERRINFO_AXIRDPOISERR | CH_ERRINFO_AXIRDRESPERR))
 			vd->tx_result.result = DMA_TRANS_READ_FAILED;
 		else if (errinfo & CH_ERRINFO_AXIWRRESPERR)
@@ -487,22 +548,20 @@ static irqreturn_t d350_irq(int irq, void *data)
 		else
 			vd->tx_result.result = DMA_TRANS_ABORTED;
 
-		vd->tx_result.residue = d350_get_residue(dch);
-	} else if (!(ch_status & CH_STAT_INTR_DONE)) {
-		dev_warn(dev, "Unexpected IRQ source? 0x%08x\n", ch_status);
-	}
-	writel_relaxed(ch_status, dch->base + CH_STATUS);
-
-	spin_lock(&dch->vc.lock);
-	vchan_cookie_complete(vd);
-	if (ch_status & CH_STAT_INTR_DONE) {
+		residue = d350_get_residue(dch);
+		vd->tx_result.residue = residue;
+		dch->status = DMA_ERROR;
+		dch->residue = residue;
+		dch->desc = NULL;
+		vchan_cookie_complete(vd);
+	} else {
 		dch->status = DMA_COMPLETE;
 		dch->residue = 0;
+		dch->desc = NULL;
+		vchan_cookie_complete(vd);
 		d350_start_next(dch);
-	} else {
-		dch->status = DMA_ERROR;
-		dch->residue = vd->tx_result.residue;
 	}
+
 	spin_unlock(&dch->vc.lock);
 
 	return IRQ_HANDLED;
@@ -511,8 +570,11 @@ static irqreturn_t d350_irq(int irq, void *data)
 static int d350_alloc_chan_resources(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
-	int ret = request_irq(dch->irq, d350_irq, IRQF_SHARED,
-			      vchan_chan_name(&dch->vc), dch);
+	int ret;
+
+	writel(CH_STAT_DONE | CH_STAT_ERR, dch->base + CH_STATUS);
+	ret = request_irq(dch->irq, d350_irq, IRQF_SHARED,
+			  vchan_chan_name(&dch->vc), dch);
 	if (!ret)
 		writel_relaxed(CH_INTREN_DONE | CH_INTREN_ERR, dch->base + CH_INTREN);
 
@@ -524,7 +586,12 @@ static void d350_free_chan_resources(struct dma_chan *chan)
 	struct d350_chan *dch = to_d350_chan(chan);
 
 	writel_relaxed(0, dch->base + CH_INTREN);
+	d350_terminate_all(chan);
+	d350_wait_for_stop(dch);
+
+	writel(CH_STAT_DONE | CH_STAT_ERR, dch->base + CH_STATUS);
 	free_irq(dch->irq, dch);
+	vchan_synchronize(&dch->vc);
 	vchan_free_chan_resources(&dch->vc);
 }
 
-- 
2.54.0


