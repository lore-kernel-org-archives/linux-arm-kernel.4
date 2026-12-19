Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F59606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wH+UYFJ1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=VGkPNfR2;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=dW0ogFQr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=E440y+aq71WEWMrUVEnIgD2z+8hsUK7KYv2QVs244sA=; b=wH+UYFJ11hl9uV
	7UjTkPWpCRrSax+zraU9mJsgJWNQzNBP2bCGJgRvCYyNhSaBpeUvyPmxPWtxOcaUXgItOrhtP2a4E
	M3v9cJGuQqo4MD7/gCUQT3WE6zlDjft7BS9eEcXbqvRWUN9OYQmE+qwxFcsiMH/gIDSPtcQTWFzYW
	e4dh4+MUrTQfUFHtAinWYyphWId9TpsragnW0h0GOhlPmohLre8A54vypxCysiBA2OYWHwZbotAfT
	WW3n9XjjPTunOuHOx2Gh87r6sBPp3pYckdywWzQsbaajzGI7AnMZIbK8vCrKQOznVOHomX6KWRNCL
	QdgjWXDByMFSVFsKuP4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesgV-00000004gwS-49DJ;
	Sat, 19 Dec 2026 11:33:08 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesgA-00000004gmm-2pL0
	for linux-arm-kernel@bombadil.infradead.org;
	Sat, 19 Dec 2026 11:32:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=E440y+aq71WEWMrUVEnIgD2z+8hsUK7KYv2QVs244sA=; b=VGkPNfR2fv6TURavWg27I//da8
	sadbinpYjXN5N90BUQL4E21BaxHsIIDuRGPvSOZCl8g6QCoKgnM5Qxc4PMeByA1IymHeU2sQkr4Yd
	k+h8Lc9GYIIvnHyfSPdj+63TF+B/QtgFB7xX62kqOI6uM/pv1ZoqpwzB3rNzeHZLAxMMw8yFZAS61
	L5WKLJ304ICdl+6qg6MjNYUwiMtA83Ibtrf3oa75ayH8CaCLgeyY1n2c22SF9Iu2XY98s5gd3JkLh
	c++C8SkZF8pcTQsIFwb7sT+IjqFoUkyK+u04tPBABbnIv4mAaBa2CFWo4T7+EfrjDhd1b9cy9DWM6
	pnEOFncQ==;
Received: from smtp.cixtech.com ([140.207.15.114])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesg5-00000009PTo-3ssM
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:32:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680074;
	bh=E440y+aq71WEWMrUVEnIgD2z+8hsUK7KYv2QVs244sA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dW0ogFQriOppLLuXiPv/VaSgjPBS7qyreSLC53mZTPeoeMwop5AwVsm9uzKjjHcb6
	 UM7oNxz9MtAco6B14YjphkaHl9sVIUGgi2bGWBrv3HT6zCiDkxFg6gXQ5nblRyVMtP
	 btQCH0n1ilJSCEEQvCF+5ti1G/RtBW44/Epf03ubFkEHX9m4JPNEguJ9oHsswiD5ZB
	 XJhlPwMxYQsDtenxdGB5OOWTikbr7Bifm5z6Q+orqQkln3fRsLqbD94klusyEJc+73
	 UsEb0fSowLDZQXuy+Zk932RcTcPRxqcOv/5/dYusf/E8KS9zuhliKAWlZAoPcuYBsC
	 xtAwhwcDFMrYw==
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
Subject: [PATCH v9 09/15] dmaengine: arm-dma350: Use scoped channel locking
Date: Sat, 19 Dec 2026 19:31:06 +0800
Message-ID: <20261219113112.2900649-10-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_113242_608752_6AE545B7 
X-CRM114-Status: GOOD (  15.57  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use scoped guards for the existing channel critical sections. Retain
their original boundaries and keep stop waits, IRQ synchronization and
descriptor cleanup outside the channel lock.

Separate this mechanical conversion from the IRQ serialization fix.

Link: https://lore.kernel.org/axMRXozTQlWY0Jbb@SMW015318/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 63 +++++++++++++++++-----------------------
 1 file changed, 26 insertions(+), 37 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index b8b1bb1fb2f980febe489a6441753ec7e796a7b9..29a9a5e2414467fada00469a5d57dc74631b6384 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -3,6 +3,7 @@
 // Arm DMA-350 driver
 
 #include <linux/bitfield.h>
+#include <linux/cleanup.h>
 #include <linux/dma-mapping.h>
 #include <linux/dmaengine.h>
 #include <linux/io.h>
@@ -303,14 +304,13 @@ static struct dma_async_tx_descriptor *d350_prep_memset(struct dma_chan *chan,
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
@@ -318,14 +318,13 @@ static int d350_pause(struct dma_chan *chan)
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
@@ -351,10 +350,10 @@ static u32 d350_get_residue(struct d350_chan *dch)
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
 	dch->status = DMA_COMPLETE;
 	vchan_get_all_descriptors(&dch->vc, &list);
 	list_splice_tail(&list, &dch->vc.desc_terminated);
-	spin_unlock_irqrestore(&dch->vc.lock, flags);
-
 	return 0;
 }
 
@@ -414,27 +411,26 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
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
-	} else {
-		vd = vchan_find_queued_desc(&dch->vc, cookie);
-		if (vd) {
-			residue = d350_desc_bytes(to_d350_desc(vd));
-		} else if (status == DMA_IN_PROGRESS) {
-			/* Somebody else terminated it? */
-			status = DMA_ERROR;
+	scoped_guard(spinlock_irqsave, &dch->vc.lock) {
+		if (cookie == dch->cookie) {
+			status = dch->status;
+			if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
+				dch->residue = d350_get_residue(dch);
+			residue = dch->residue;
+		} else {
+			vd = vchan_find_queued_desc(&dch->vc, cookie);
+			if (vd) {
+				residue = d350_desc_bytes(to_d350_desc(vd));
+			} else if (status == DMA_IN_PROGRESS) {
+				/* Somebody else terminated it? */
+				status = DMA_ERROR;
+			}
 		}
 	}
-	spin_unlock_irqrestore(&dch->vc.lock, flags);
 
 	dma_set_residue(state, residue);
 	return status;
@@ -501,12 +497,11 @@ static void d350_start_next(struct d350_chan *dch)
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
@@ -525,14 +520,12 @@ static irqreturn_t d350_irq(int irq, void *data)
 		return IRQ_NONE;
 
 	/* Re-read status under the lock before associating a descriptor. */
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
@@ -542,10 +535,8 @@ static irqreturn_t d350_irq(int irq, void *data)
 		       dch->base + CH_STATUS);
 
 	desc = dch->desc;
-	if (!desc) {
-		spin_unlock(&dch->vc.lock);
+	if (!desc)
 		return IRQ_HANDLED;
-	}
 
 	vd = &desc->vd;
 	if (irq_status & CH_STAT_INTR_ERR) {
@@ -570,8 +561,6 @@ static irqreturn_t d350_irq(int irq, void *data)
 		d350_start_next(dch);
 	}
 
-	spin_unlock(&dch->vc.lock);
-
 	return IRQ_HANDLED;
 }
 
-- 
2.54.0


