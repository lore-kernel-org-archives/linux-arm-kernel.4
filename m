Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0979C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v1FScD//;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=b6EpRWRA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QO6U7o6WvYxCKerht0G/0C417A2L28cBspjtf1dQQG4=; b=v1FScD//9zT0xr
	LawcExI4ndfXMztuUCJdo1ZnuNs+R1hGNKdiOevItq2/wbW42zQ9rwKQydfy/gkJs3dH0GOmBPcnj
	dIV57Ok5RvJrbxcfLd+GksMId/yw607+fLltQI2io4NEG/7xHLhvqqrCWln2JTJbWjZGyIpNB1Yf9
	zSrpyImSOZgZjraBYq0ImSZoHtt/GQmzA8KkuI4f4Q2XPruPRnBjulmJ0jH1XvTVj2AM/Fw59aqop
	6qYdN4fm6kWyIjdBxtb3NO1QUSUuDfX6iAd5oTY1D8RtMl6cGAyTvY6PLrm7APzbW6SUQN5vEKrOM
	I2wz5ToRQeZ9mupNxfMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3jz-00000007D8w-0uhT;
	Mon, 14 Dec 2026 10:57:11 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3jn-00000007Ctf-3zHv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:57:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245927;
	bh=QO6U7o6WvYxCKerht0G/0C417A2L28cBspjtf1dQQG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=b6EpRWRAH6YGferHeO/kvVb75SpS0k1L9WFqTzlGvf7qZW6phvBEdbdxPbV5W8Dx7
	 4BlfS42bKR30fH6tbAB2CePtRbrNa/q3ty+mY9kHNjC84TSSjOfZdtmkYbNtETiSrI
	 2gyBSm5rGH0z02TvQ53Ph96MQgBt++9JQ6CpOiLt5QzqLjBCMQuF1KtavTj4B9LM01
	 FN4ODgM4FtfDfz4T7wef+If3ISjYzoxt4NmxFYVE9hq0unhuvC5zv8IEtJilFaU6nN
	 k5w5IxQofgsU963b3flDmjM7zxuC3iMyFBHtl2MJ9d5HDh29RGK3a5/Z0j69WeQmus
	 MOtAoS+h1+T7g==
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
Subject: [PATCH v8 09/15] dmaengine: arm-dma350: Use scoped channel locking
Date: Mon, 14 Dec 2026 18:56:26 +0800
Message-ID: <20261214105632.1938335-10-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_025700_389417_E418EEF4 
X-CRM114-Status: GOOD (  14.58  )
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

Use scoped guards for the existing channel critical sections. Retain
their original boundaries and keep stop waits, IRQ synchronization and
descriptor cleanup outside the channel lock.

Separate this mechanical conversion from the IRQ serialization fix.

Link: https://lore.kernel.org/axMRXozTQlWY0Jbb@SMW015318/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 63 ++++++++++++++++++----------------------
 1 file changed, 28 insertions(+), 35 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index a273c41053ff..271e014d0a19 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -3,6 +3,7 @@
 // Arm DMA-350 driver
 
 #include <linux/bitfield.h>
+#include <linux/cleanup.h>
 #include <linux/dma-mapping.h>
 #include <linux/dmaengine.h>
 #include <linux/io.h>
@@ -302,14 +303,13 @@ static struct dma_async_tx_descriptor *d350_prep_memset(struct dma_chan *chan,
 static int d350_pause(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
-	unsigned long flags;
 
-	spin_lock_irqsave(&dch->vc.lock, flags);
+	guard(spinlock_irqsave)(&dch->vc.lock);
+
 	if (dch->status == DMA_IN_PROGRESS) {
 		writel_relaxed(CH_CMD_PAUSE, dch->base + CH_CMD);
 		dch->status = DMA_PAUSED;
 	}
-	spin_unlock_irqrestore(&dch->vc.lock, flags);
 
 	return 0;
 }
@@ -317,14 +317,13 @@ static int d350_pause(struct dma_chan *chan)
 static int d350_resume(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
-	unsigned long flags;
 
-	spin_lock_irqsave(&dch->vc.lock, flags);
+	guard(spinlock_irqsave)(&dch->vc.lock);
+
 	if (dch->status == DMA_PAUSED) {
 		writel_relaxed(CH_CMD_RESUME, dch->base + CH_CMD);
 		dch->status = DMA_IN_PROGRESS;
 	}
-	spin_unlock_irqrestore(&dch->vc.lock, flags);
 
 	return 0;
 }
@@ -350,10 +349,10 @@ static u32 d350_get_residue(struct d350_chan *dch)
 static int d350_terminate_all(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
-	unsigned long flags;
 	LIST_HEAD(list);
 
-	spin_lock_irqsave(&dch->vc.lock, flags);
+	guard(spinlock_irqsave)(&dch->vc.lock);
+
 	writel_relaxed(CH_CMD_STOP, dch->base + CH_CMD);
 	if (dch->desc) {
 		if (dch->status != DMA_ERROR)
@@ -364,8 +363,6 @@ static int d350_terminate_all(struct dma_chan *chan)
 	vchan_get_all_descriptors(&dch->vc, &list);
 	list_splice_tail(&list, &dch->vc.desc_terminated);
 
-	spin_unlock_irqrestore(&dch->vc.lock, flags);
-
 	return 0;
 }
 
@@ -406,24 +403,26 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
 	struct d350_chan *dch = to_d350_chan(chan);
 	struct virt_dma_desc *vd;
 	enum dma_status status;
-	unsigned long flags;
 	u32 residue = 0;
 
 	status = dma_cookie_status(chan, cookie, state);
 
-	spin_lock_irqsave(&dch->vc.lock, flags);
-	if (cookie == dch->cookie) {
-		status = dch->status;
-		if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
-			dch->residue = d350_get_residue(dch);
-		residue = dch->residue;
-	} else if ((vd = vchan_find_desc(&dch->vc, cookie))) {
-		residue = d350_desc_bytes(to_d350_desc(vd));
-	} else if (status == DMA_IN_PROGRESS) {
-		/* Somebody else terminated it? */
-		status = DMA_ERROR;
+	scoped_guard(spinlock_irqsave, &dch->vc.lock) {
+		if (cookie == dch->cookie) {
+			status = dch->status;
+			if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
+				dch->residue = d350_get_residue(dch);
+			residue = dch->residue;
+		} else {
+			vd = vchan_find_desc(&dch->vc, cookie);
+			if (vd) {
+				residue = d350_desc_bytes(to_d350_desc(vd));
+			} else if (status == DMA_IN_PROGRESS) {
+				/* Somebody else terminated it? */
+				status = DMA_ERROR;
+			}
+		}
 	}
-	spin_unlock_irqrestore(&dch->vc.lock, flags);
 
 	dma_set_residue(state, residue);
 	return status;
@@ -490,12 +489,11 @@ static void d350_start_next(struct d350_chan *dch)
 static void d350_issue_pending(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
-	unsigned long flags;
 
-	spin_lock_irqsave(&dch->vc.lock, flags);
+	guard(spinlock_irqsave)(&dch->vc.lock);
+
 	if (vchan_issue_pending(&dch->vc) && !dch->desc)
 		d350_start_next(dch);
-	spin_unlock_irqrestore(&dch->vc.lock, flags);
 }
 
 static irqreturn_t d350_irq(int irq, void *data)
@@ -509,14 +507,12 @@ static irqreturn_t d350_irq(int irq, void *data)
 	u32 errinfo = 0;
 
 	/* Keep the sampled status paired with the active descriptor. */
-	spin_lock(&dch->vc.lock);
+	guard(spinlock)(&dch->vc.lock);
 
 	ch_status = readl(dch->base + CH_STATUS);
 	irq_status = ch_status & (CH_STAT_INTR_DONE | CH_STAT_INTR_ERR);
-	if (!irq_status) {
-		spin_unlock(&dch->vc.lock);
+	if (!irq_status)
 		return IRQ_NONE;
-	}
 
 	/* INTR bits are read-only; clearing W1C STAT_ERR also clears ERRINFO. */
 	if (irq_status & CH_STAT_INTR_ERR)
@@ -526,10 +522,8 @@ static irqreturn_t d350_irq(int irq, void *data)
 		       dch->base + CH_STATUS);
 
 	desc = dch->desc;
-	if (!desc) {
-		spin_unlock(&dch->vc.lock);
+	if (!desc)
 		return IRQ_HANDLED;
-	}
 
 	vd = &desc->vd;
 	if (irq_status & CH_STAT_INTR_ERR) {
@@ -554,8 +548,6 @@ static irqreturn_t d350_irq(int irq, void *data)
 		d350_start_next(dch);
 	}
 
-	spin_unlock(&dch->vc.lock);
-
 	return IRQ_HANDLED;
 }
 
@@ -564,6 +556,7 @@ static int d350_alloc_chan_resources(struct dma_chan *chan)
 	struct d350_chan *dch = to_d350_chan(chan);
 	int ret = request_irq(dch->irq, d350_irq, IRQF_SHARED,
 			      vchan_chan_name(&dch->vc), dch);
+
 	if (!ret)
 		writel_relaxed(CH_INTREN_DONE | CH_INTREN_ERR, dch->base + CH_INTREN);
 
-- 
2.54.0


