Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49152606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZoC89oyG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5ucAc80
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T5ZOCfTRzsTiPV9E+pDXsWqigXHzGh19s2ot6N9cvuc=; b=ZoC89oyGekT4Vn
	JnQljhnPp1JKlu6iIcesjklhDT/pUGCzY9RBx49hWRgPK0gZzeecLvhPano0Fscnyp/Q43c5y3K7Q
	yaIZ3JR2P9md9DCDwi+7Xk6SxPHjucn9RzmF2MIYA11ovjnrJ2vxYsPbPQ3VqrInZryL8mx8/2Tkk
	o/SDSAy7Z7Mx/rpoLt2WNrkDqX4wGbNGg4vyf8nf+NosuuwGHkYZdpuZFagxY0m+gIYY4IT5J5o7p
	K21bom0ynkzwMi7F0fOAQITlSs5qGPqONXAfdKicMOxvT3b4Yf4tEWW8SMvWCy6saJkCmuG1kWugK
	704fDKvLdsWFHTxINppg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3fI-00000002mTm-0Gj7;
	Sat, 02 Jan 2027 18:17:16 +0000
Received: from mail-oa1-x35.google.com ([2001:4860:4864:20::35])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3fF-00000002mPi-27W2
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:17:14 +0000
Received: by mail-oa1-x35.google.com with SMTP id 586e51a60fabf-48e94879f02so3517419fac.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913832; x=1799518632; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T5ZOCfTRzsTiPV9E+pDXsWqigXHzGh19s2ot6N9cvuc=;
        b=w5ucAc80NcouqA5RP860TNui5cv7j5ZbsKTbsIC/nAC8TtJ9A5ocC+L+bkdjphUbvM
         TCvPOEaKHHjSdMuq5LbMbqJqSSYuICC9Y6TInjqtOE5kgg0+mg/juAls9z6tge6ECwNr
         XeVr4uCbDBde1ENzHf0y7D/UbrheAWgm+62btL/SN6N9z6wCuhWmXDOjp7K+9kIR8T1n
         2DdCpPqDJJ97txSeBH9wKX0trIzVdDNpFOJTPdzrXm/or0zCveBJkMKOwIf6WeTs/gnp
         ezIMygC+mkKpw4/wUg85SvojWQugwmA6Lq0Lh36EYGEByx021i1UZ7MImnLg4kr48KDg
         MH8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913832; x=1799518632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T5ZOCfTRzsTiPV9E+pDXsWqigXHzGh19s2ot6N9cvuc=;
        b=TQEWPsPrWEzgBFhbG//Y+U3ZeTCvpy/w22pcu9eNKYzrfA7/KSxRjiu279aKIv3+mB
         WnMdzlQj8lPmowWaccik/4TqlRN7zgNUCHRP3edqVnpGkW6EOoMjTN6aSNADagi1DGs6
         8Kf8QxLIbdnmEktbRLzebSVNj+Wcz31yM47LbRMOuhA3eN2nv65z81HOc5Wwhip/HSXu
         pXfaSQ3c6GGhDfy0hzPSFzudO3oauCOBYNSmSPhM3g5t8grAV7uW7U4Sbbtc3A++EBqh
         UvnkU/lB/Rk77N5+c3a3lyR1dB3pVgEQNULTg0h2j+TTXOo/1rYqgXAXxiBGEZLtL0R1
         nJGw==
X-Forwarded-Encrypted: i=1; AL+hErHzXkneYIJXaRo9FOM8gPv1TvAMBDQoiuYGyzZKfe2fvsSiLFdmANLwNXWdYiUhZB/gdUFjLVWNf/ZqePBylfoa@lists.infradead.org
X-Gm-Message-State: AB4q+uHEI3j3muhIQRosY12tlpua0lhptp9k72x2LVsE6ld2VyvaeXSB
	XGAWhh8lkozk9xKE3iE1qPLfeaxwM5VJbVQXQAMRbWvJQSsegCm6zmXI
X-Gm-Gg: AZFdTZddnUa3rPjcETmLocnl1iHcmK6+TB+F94BdG0HJRJ90wgQ/aWi2Tqi3Gtxxmnv
	a3pF5jqVG7vanlrZl+I0gLrJGXw/PVzofX7gf7ce1PzbX3NL8nHRFTEgBGSI4h4W0KGKikmT5Tm
	UywnjIPxJblHNgeFo2SgIaTnFxdljqly5Eaxjfu8Hv0nmhy+LZ7KPVSI9lvYfSpEXcQ8eKUpV5s
	zGQBaGEz62HEELqDB7F7os5OmEkOV31LoeMFBKC41e+L8sYaWfapte1RnBBc87phdKh8u+bNkyd
	2xbCV/urrDhPcK6zXWGn98K3MXabcRdaBLmK325mA9IE5yBf910i39SOTiJo6BilKBrM7L5iIIP
	+Vucin5eRV4oAdkmGzbYIGwkBtXDvV5GtcGykSWdLhzqXDXec+LfSKhCwcM3wWAbyT7cYVgNNok
	LmKuAEkQMZVXb8UXHyTbzQws4qFmR+/oxfEyTjOYTgjP2AhEkGLCoJrbYmZHkvHsf9NZDBfeqUT
	TRB8nf7p7AqXQCniPX+ctmpM/4AdAUbbPc4i+uMY/ccqI7KUiyWpzx74pIplljOtcpg6yw2WcDP
	WgjeTJ7xpfFenso2wnnEuo8NLs57qyNxQLJ+SKHKjYhaVO1c3sm8xrhFLJJo+z5oTMXWRw8T2+T
	oLMNn9uuyHA7Hw+lOFdiksNu+F+/Tdkt0+amOY/kHNFD4b3Idm6cVlj0n5PwnB6O3PU9payLN40
	jcj13rAsORQ3Belhbj95ttFldKf+jSrL1H8guFzs/GtwYMZq67xGezGTP5xaCJQN17wIqk2aEm6
	cU=
X-Received: by 2002:a05:6870:c291:b0:50a:e93f:94f5 with SMTP id 586e51a60fabf-51a79891ed4mr29418550fac.52.1798913832172;
        Sat, 02 Jan 2027 10:17:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:52 -0700
Subject: [PATCH v8 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
 needing service
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-8-cb3b152491ad@gmail.com>
References: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
In-Reply-To: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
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
X-CRM114-CacheID: sfid-20270102_101713_584856_2CC7CA9D 
X-CRM114-Status: GOOD (  25.06  )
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

Clear waiting bits on cancellation and resource release. Keep waiter
removal and descriptor detachment under one channel-lock hold during
resource release. Otherwise an already-selected dispatcher can restore
the waiting bit between cleanup and detachment, leaving stale membership
after release. Recheck live membership before selecting a snapshot entry
and its pool after taking the channel lock, since a canceled waiter can
have been reassigned. Protect OF endpoint and pool assignment with that
same lock. Skip shared waiter cleanup when no issued descriptor remains,
so termination after a completed transfer does not take the device lock.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 144 +++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 129 insertions(+), 15 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 1e70b19cbbee..4d976c3bc4b9 100644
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
@@ -304,11 +311,39 @@ static void sun4i_dma_synchronize(struct dma_chan *chan)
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
+	struct virt_dma_desc *vd;
+	unsigned long flags;
+	LIST_HEAD(head);
 
-	vchan_free_chan_resources(&vchan->vc);
+	spin_lock_irqsave(&vchan->vc.lock, flags);
+	/* A selected dispatcher must not requeue work being released. */
+	sun4i_dma_clear_waiter(priv, vchan);
+	vchan_get_all_descriptors(&vchan->vc, &head);
+	list_for_each_entry(vd, &head, node)
+		dmaengine_desc_clear_reuse(&vd->tx);
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	vchan_dma_desc_free_list(&vchan->vc, &head);
 }
 
 static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
@@ -339,6 +374,8 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 		pchan = &pchans[i];
 		WRITE_ONCE(pchan->vchan, vchan);
 		set_bit(i, priv->pchans_used);
+		__clear_bit(vchan - priv->vchans,
+			    priv->waiting[!!vchan->is_dedicated]);
 
 		/* The enable read also flushes the pending status write. */
 		writel_relaxed(mask, priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
@@ -348,18 +385,22 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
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
 
@@ -369,11 +410,25 @@ static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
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
 
@@ -462,6 +517,55 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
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
@@ -966,6 +1070,7 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
 	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
+	struct sun4i_dma_released released;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -983,7 +1088,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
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
@@ -999,6 +1112,8 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan_terminate_engine_owned_descriptors(&vchan->vc, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 	vchan_dma_desc_free_list(&vchan->vc, &head);
+	if (pchan)
+		sun4i_dma_dispatch(priv, &released);
 
 	return 0;
 }
@@ -1019,6 +1134,7 @@ static struct dma_chan *sun4i_dma_of_xlate(struct of_phandle_args *dma_spec,
 	struct sun4i_dma_dev *priv = ofdma->of_dma_data;
 	struct sun4i_dma_vchan *vchan;
 	struct dma_chan *chan;
+	unsigned long flags;
 	u8 is_dedicated = dma_spec->args[0];
 	u8 endpoint = dma_spec->args[1];
 
@@ -1035,10 +1151,12 @@ static struct dma_chan *sun4i_dma_of_xlate(struct of_phandle_args *dma_spec,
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
@@ -1124,7 +1242,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	unsigned long pendirq, end_irqs;
-	int bit, i, allow_mitigation = 1;
+	int bit, allow_mitigation = 1;
 
 	/* Disabled status bits are cleared when their channel is next armed. */
 	pendirq = readl_relaxed(pending) & readl_relaxed(enable);
@@ -1194,14 +1312,10 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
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


