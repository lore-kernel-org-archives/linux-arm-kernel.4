Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E820E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 16:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pdmBE3uf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtGwCiAd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mEODtMrSDCKYaSDgwbIVWw3nkjlqpTpyuHC5cmvFV1s=; b=pdmBE3ufUAcX9M
	GBLCHjI1PUKBIBTEKBUSuS+BwaPxlmfivZCuGZoRRUZxypQcgM0j8pgqWYK6O5rg/C9N3Xnl3jYHL
	LQI2oQ+F4LmpdyNh/vAGXVqiWb/zYB4OT/3m3raJXhUubhg9i4jWV44nWMeiyjVwj/iyjH2WtPjGA
	K5ejFBvLLMRegEMILtdMmU8oigjw1GEw8/Pqo+Ve+Qj1Se+9Re5l3sUYYWv9zTtRFbpv+Tp4o5ekx
	Qns3vxT5VeLVc5tNnuOF71j5QpN7yFqJcLsOxNpn3r8eHpQLdg6PfDnWm7ZEzoV+vlZzk/Pxn0K1S
	HXkIHRiuWmalWKkmxX4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIlo-00000000I25-2iTu;
	Thu, 31 Dec 2026 16:12:52 +0000
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIlk-00000000Hyc-02yg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 16:12:49 +0000
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-86652a70a63so5395090a34.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 08:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733567; x=1799338367; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEODtMrSDCKYaSDgwbIVWw3nkjlqpTpyuHC5cmvFV1s=;
        b=YtGwCiAdBV52xOytD7k8OdVVUzS2tECafluHeBSWIAqqFBRjGJmVJU4b4GxMLXlizB
         jWTxzRc+jItP5OtviO0I52XxSTOqywbVjXxzzwLAtVZK7jKTJGwJZjSmY32Yjs4o2SOn
         Q5pQDhbwetxGevitBAWJ60xXl+Y6l+uPJOC+SV/T2cQFryVrMisuV+NexTDorMIIZINX
         mTSAKySURxOstoAr8kcqMbHX+HBGZwQm16d5nRG6Q3FgoD6irpJx/gEPqUaNRX/l+Jue
         H+KAdDI9pvEs9ppvahydZt7bH5dZoNPFGJQOjpUDuVztTg+gdNhgNe7oxwzfVuuuNSU1
         nwww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733567; x=1799338367;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mEODtMrSDCKYaSDgwbIVWw3nkjlqpTpyuHC5cmvFV1s=;
        b=ucTf84CivIMPn8D2MuPs8zdxVVKLvXijdYaz4ryoVfluyb/t7Bhrooboa3OJjtvJNd
         LuEANaa7jnA4T5pn1E5GJkDuXdzo4ZlmlRnyRtio3zTJQFqDb7kzzkW0W3REqaVlWN3q
         5gb0Ajo7VwwFd9sUralQseJRkaQCkZMZFjQfUgVwPu8TjZwsys8s5qbCusSmnL2diyPz
         ioLBvS1BwbX0qf9whhskQuqBlpuzAlmz0wUbqs2tMpPvgyda1aTgd3d+PxzLFlMMGaeN
         xFxd2Zj98/VKruk84GXgQkc1kIDL8+VbmAInl5SzhIR2w9TMCvmGeJY+ylOD2wpui7F+
         qvtA==
X-Forwarded-Encrypted: i=1; AL+hErGIaS3tTaDU6wmqJPbJZbz9bjMdZ2ywNYc/r/TNQ3EX/BF3o5K+3ubPVyKe1cqbsu8GxHcqJm+mzK4p1PQUPeu8@lists.infradead.org
X-Gm-Message-State: AB4q+uFSbTJ6lDVVfEh7PB+7Vi3+qLnoo1ecU1DMy9VvUsGTj+JNo3Jb
	7dobK0wzRygjg66TZ5c9oLk17OMp9xgzwJx5aD42LOK0DKa07Ld9qzOj
X-Gm-Gg: AZFdTZeXF3AGw97MClBqPajTWCpasEsntOpUmx0W1srvJG9/rpaSi9+4Nmax4Ai3Qzs
	PE7qEGRU963WXUrhDyWIJZE12AAd52RZCGH80GjlcOP/1Pf+hqe4AOe5q+9db4HQzm6+DwbNvr+
	5Kkq9DbiqCTme5iJr5UdFRoO1i7co858K27PTCZJbUHSFTWiSx/lrFmayxTOIbo0cYCZYn+a36Z
	SBYlD8GTKXVJ8bm6c/XdpfDXQzf4853Pcm1m+B9u1zX0Ztr8qkO+Q2Re6IUmdOaLOOBvSD6dVk0
	kDOiglWm3eV0SdfoxLb33GOudi0/VQA+bE3qgznfG6v2+NbRVRmPQDEhD0vnwrMoXyCRPQGjv/p
	++b7c+awxUsWFtnk8aeCJ+hkmYT+aymBdYvNXP/I+T6/5a+26mBMhH7kpFvP6f48YdVADh5Z7sl
	CmLjYsghFAerBSc/iAkQzRZrGIhOIMJv1ySIfo7MFtP/om9AkNoy93ExPaCQMLkYNjAy59LLpaK
	iLkgWFRrl9vph+c9suOeA6wzJsmFWlcCqGpijKvktBVP5JN//qZ7n+XQHJjKPlxqmnROkl1GdNS
	d8aJB0+F5oBY1vdqAmT+amhWSsMNsjtUXSLwz7NKH5LE6qz7Wy1l0KEjGN9YR4yy31mStO1VKmY
	/gnhm8XuCOtD4AlCCb+HbFl7vhXRxC19IY39a/NJ5q4MvsleEdHU6NcRXDGI6ysI88c1jgpsUI6
	LCpIbIAhgYUAd+aOk9b8O15D3oxhqhAB33WyqAwb77tyIIV2DFopldFio5qD3KKwzgPStQRVZ0t
	ws1
X-Received: by 2002:a05:6830:680b:b0:868:8849:320d with SMTP id 46e09a7af769-868884935edmr4012630a34.27.1798733566866;
        Thu, 31 Dec 2026 08:12:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:37 -0700
Subject: [PATCH v7 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
 needing service
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-8-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_081248_080830_8B610859 
X-CRM114-Status: GOOD (  24.68  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a transfer is terminated while another virtual channel waits
for its physical channel, the waiter can remain stalled: termination
releases the slot but no completion interrupt follows to dispatch it.
Dispatch waiters after dropping the terminating channel lock. Exclude
the terminated owner, whose queued work has been discarded.

After a non-cyclic transfer ends, the interrupt handler takes all 78
virtual channel locks to find work. With one completion and no other
work this costs 79 virtual channel lock acquisitions, including the
one to handle the interrupt itself.

Record failed physical channel claims under the device lock, with a
separate bitmap for each pool. While retiring channels, snapshot their
completed owners and the waiters in the released pools under that same
lock. Visit the combined candidates in the original ascending index
order so a higher-index owner with more work cannot repeatedly reclaim
the slot ahead of an existing lower-index waiter. Still service completed
owners when their pool is full, to finish their cookies or queue their
next segments. A completion without waiters takes two virtual channel
locks and no additional device lock to check empty waiter pools.

Use the same dispatcher after IRQ retirement and termination. Select a
waiter under the device lock only while its pool has a free physical
channel. Leave unvisited waiters registered and visit each candidate at
most once per pass. Drop the device lock before taking the candidate's
virtual channel lock. A competing allocator can consume the slot; a
failed claim registers the waiter again, while a successful claim
removes its waiting bit.

Clear waiting bits on cancellation and resource release. Recheck live
membership before selecting a snapshot entry and its pool after taking
the channel lock, since a canceled waiter can have been reassigned.
Protect OF endpoint and pool assignment with that same lock. Skip shared
waiter cleanup when no issued descriptor remains, so termination after
a completed transfer does not take the device lock.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 136 +++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 122 insertions(+), 14 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 1e70b19cbbee..8e6d04934bcb 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -230,11 +230,18 @@ struct sun4i_dma_dev {
 	void __iomem			*base;
 	struct clk			*clk;
 	int				irq;
+	/* Failed claims, separated by physical channel pool; protected by lock. */
+	DECLARE_BITMAP(waiting[2], SUN4I_DMA_NR_MAX_VCHANS);
 	spinlock_t			lock;
 	const struct sun4i_dma_config *cfg;
 	struct reset_control *rst;
 };
 
+struct sun4i_dma_released {
+	DECLARE_BITMAP(completed, SUN4I_DMA_NR_MAX_VCHANS);
+	DECLARE_BITMAP(waiting[2], SUN4I_DMA_NR_MAX_VCHANS);
+};
+
 static struct sun4i_dma_dev *to_sun4i_dma_dev(struct dma_device *dev)
 {
 	return container_of(dev, struct sun4i_dma_dev, slave);
@@ -304,10 +311,32 @@ static void sun4i_dma_synchronize(struct dma_chan *chan)
 	vchan_synchronize(&vchan->vc);
 }
 
+static void sun4i_dma_clear_waiter(struct sun4i_dma_dev *priv,
+				   struct sun4i_dma_vchan *vchan)
+{
+	unsigned long flags;
+	int i = vchan - priv->vchans;
+
+	lockdep_assert_held(&vchan->vc.lock);
+	/* Only issued work can be waiting for a physical channel. */
+	if (!vchan_next_desc(&vchan->vc))
+		return;
+
+	spin_lock_irqsave(&priv->lock, flags);
+	__clear_bit(i, priv->waiting[0]);
+	__clear_bit(i, priv->waiting[1]);
+	spin_unlock_irqrestore(&priv->lock, flags);
+}
+
 static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
 {
+	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+	unsigned long flags;
 
+	spin_lock_irqsave(&vchan->vc.lock, flags);
+	sun4i_dma_clear_waiter(priv, vchan);
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 	vchan_free_chan_resources(&vchan->vc);
 }
 
@@ -339,6 +368,8 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 		pchan = &pchans[i];
 		WRITE_ONCE(pchan->vchan, vchan);
 		set_bit(i, priv->pchans_used);
+		__clear_bit(vchan - priv->vchans,
+			    priv->waiting[!!vchan->is_dedicated]);
 
 		/* The enable read also flushes the pending status write. */
 		writel_relaxed(mask, priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
@@ -348,18 +379,22 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 		writel_relaxed(irqs, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
 		break;
 	}
+	if (!pchan)
+		__set_bit(vchan - priv->vchans,
+			  priv->waiting[!!vchan->is_dedicated]);
 	spin_unlock_irqrestore(&priv->lock, flags);
 
 	return pchan;
 }
 
-static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
+static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs,
+			   struct sun4i_dma_released *released)
 {
 	/* Each end bit is immediately above its half-transfer bit. */
 	u32 mask = end_irqs | (end_irqs >> 1);
-	unsigned long flags;
+	unsigned long flags, pools = 0;
 	u32 irqs;
-	int bit;
+	int bit, pool;
 
 	spin_lock_irqsave(&priv->lock, flags);
 
@@ -369,11 +404,25 @@ static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
 	/* Flush the whole batch before making any channel available. */
 	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
 
+	bitmap_zero(released->completed, SUN4I_DMA_NR_MAX_VCHANS);
+	bitmap_zero(released->waiting[0], SUN4I_DMA_NR_MAX_VCHANS);
+	bitmap_zero(released->waiting[1], SUN4I_DMA_NR_MAX_VCHANS);
+
 	for_each_set_bit(bit, &end_irqs, 32) {
-		WRITE_ONCE(priv->pchans[bit >> 1].vchan, NULL);
+		struct sun4i_dma_pchan *pchan = &priv->pchans[bit >> 1];
+
+		/* Finish the owner's cookie or start its next segment. */
+		__set_bit(pchan->vchan - priv->vchans, released->completed);
+		pools |= BIT(!!pchan->is_dedicated);
+		WRITE_ONCE(pchan->vchan, NULL);
 		clear_bit(bit >> 1, priv->pchans_used);
 	}
 
+	/* Snapshot only pools with newly available capacity; keep waiters live. */
+	for_each_set_bit(pool, &pools, 2)
+		bitmap_copy(released->waiting[pool], priv->waiting[pool],
+			    SUN4I_DMA_NR_MAX_VCHANS);
+
 	spin_unlock_irqrestore(&priv->lock, flags);
 }
 
@@ -462,6 +511,55 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 	return 0;
 }
 
+static void sun4i_dma_dispatch(struct sun4i_dma_dev *priv,
+			       struct sun4i_dma_released *released)
+{
+	struct sun4i_dma_vchan *vchan;
+	DECLARE_BITMAP(candidates, SUN4I_DMA_NR_MAX_VCHANS);
+	unsigned long flags;
+	unsigned int full = 0;
+	int i;
+
+	bitmap_or(candidates, released->waiting[0], released->waiting[1],
+		  SUN4I_DMA_NR_MAX_VCHANS);
+	bitmap_or(candidates, candidates, released->completed,
+		  SUN4I_DMA_NR_MAX_VCHANS);
+
+	/* Preserve index ordering between waiting and completed channels. */
+	for_each_set_bit(i, candidates, SUN4I_DMA_NR_MAX_VCHANS) {
+		bool completed = test_bit(i, released->completed);
+		int pool = test_bit(i, released->waiting[1]);
+
+		/* Completed cookies must be retired even when their pool is full. */
+		if (!completed) {
+			int first = pool ? priv->cfg->ndma_nr_max_channels : 0;
+			int max = pool ? priv->cfg->dma_nr_max_channels :
+					 priv->cfg->ndma_nr_max_channels;
+
+			if (full & BIT(pool))
+				continue;
+			spin_lock_irqsave(&priv->lock, flags);
+			if (!test_bit(i, priv->waiting[pool])) {
+				spin_unlock_irqrestore(&priv->lock, flags);
+				continue;
+			}
+			if (find_next_zero_bit(priv->pchans_used, max, first) == max) {
+				full |= BIT(pool);
+				spin_unlock_irqrestore(&priv->lock, flags);
+				continue;
+			}
+			__clear_bit(i, priv->waiting[pool]);
+			spin_unlock_irqrestore(&priv->lock, flags);
+		}
+		vchan = &priv->vchans[i];
+		spin_lock_irqsave(&vchan->vc.lock, flags);
+		/* A cancelled waiter may have been reassigned to the other pool. */
+		if (completed || vchan->is_dedicated == pool)
+			__execute_vchan_pending(priv, vchan);
+		spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	}
+}
+
 static int sanitize_config(struct dma_slave_config *sconfig,
 			   enum dma_transfer_direction direction)
 {
@@ -966,6 +1064,7 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
 	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
+	struct sun4i_dma_released released;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -983,7 +1082,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
+			       &released);
+		/*
+		 * Termination discards this owner's work, but may free a slot
+		 * needed by another virtual channel in the same pool.
+		 */
+		__clear_bit(vchan - priv->vchans, released.completed);
+	} else {
+		sun4i_dma_clear_waiter(priv, vchan);
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -999,6 +1106,8 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan_terminate_engine_owned_descriptors(&vchan->vc, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 	vchan_dma_desc_free_list(&vchan->vc, &head);
+	if (pchan)
+		sun4i_dma_dispatch(priv, &released);
 
 	return 0;
 }
@@ -1019,6 +1128,7 @@ static struct dma_chan *sun4i_dma_of_xlate(struct of_phandle_args *dma_spec,
 	struct sun4i_dma_dev *priv = ofdma->of_dma_data;
 	struct sun4i_dma_vchan *vchan;
 	struct dma_chan *chan;
+	unsigned long flags;
 	u8 is_dedicated = dma_spec->args[0];
 	u8 endpoint = dma_spec->args[1];
 
@@ -1035,10 +1145,12 @@ static struct dma_chan *sun4i_dma_of_xlate(struct of_phandle_args *dma_spec,
 	if (!chan)
 		return NULL;
 
-	/* Assign the endpoint to the vchan */
+	/* Serialize reassignment with a dispatcher holding an old snapshot. */
 	vchan = to_sun4i_dma_vchan(chan);
+	spin_lock_irqsave(&vchan->vc.lock, flags);
 	vchan->is_dedicated = is_dedicated;
 	vchan->endpoint = endpoint;
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	return chan;
 }
@@ -1124,7 +1236,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	unsigned long pendirq, end_irqs;
-	int bit, i, allow_mitigation = 1;
+	int bit, allow_mitigation = 1;
 
 	/* Disabled status bits are cleared when their channel is next armed. */
 	pendirq = readl_relaxed(pending) & readl_relaxed(enable);
@@ -1194,14 +1306,10 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	/* Retire completed channels together before dispatching more work. */
 	if (end_irqs) {
-		release_pchans(priv, end_irqs);
+		struct sun4i_dma_released released;
 
-		for (i = 0; i < SUN4I_DMA_NR_MAX_VCHANS; i++) {
-			vchan = &priv->vchans[i];
-			spin_lock(&vchan->vc.lock);
-			__execute_vchan_pending(priv, vchan);
-			spin_unlock(&vchan->vc.lock);
-		}
+		release_pchans(priv, end_irqs, &released);
+		sun4i_dma_dispatch(priv, &released);
 	}
 
 	/*

-- 
2.53.0


