Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7B4606A683
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 21:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HBvgCESN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmA/kXtY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k+I97QiXxLR0q6XzYzuAHiidcK18cLtM/PaK58uBRJw=; b=HBvgCESNw5nq50
	yADz7Ccxn08Ndhpn0/ucPh3q0R8yi0kS7QwmomrLljaWXtBxOopGb5LUeir1w7ILKGo8HVSlVOnrY
	uaKCLHTlrdLWqci7dSlesZ0DIppswSnLTF18nzJBA2PwIxdrrbbDbbFM8jIiRadm6gLGWZg6x59ag
	B9bE7+Kxrm3ywmPElvT1pZ62g+dCiMN9PPJZEFZtgpWL+T6UvmZQTaGXcQGgdbunaW3H9jkinDF6y
	7lSjayf6B6okVZYmo/PkbngoPVNpdnOr53p3Lufv0+7KZwPaXTccAK5of9GiL9sIUF8zkqkHmjP2X
	m+4ywD2r6LA7Y327shtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqm-00000002sBM-3YaV;
	Mon, 28 Dec 2026 21:01:48 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHqZ-00000002s7C-1Ywj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 21:01:36 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-6df5e315bd1so6774889eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 13:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491694; x=1799096494; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k+I97QiXxLR0q6XzYzuAHiidcK18cLtM/PaK58uBRJw=;
        b=cmA/kXtY7y0jC/vh9Y6K5RnxkfICSpHa+NrsdqaCq4Tm7DFSAuC7UXbCyXlkJGFZQp
         WzykQzrA8ZWFuvp3v46BLDiEKjEb6IwBMx8c8r0vraEE0sh0KClD5HQM9avXYFs38dQP
         2O+jX/3uat5ZVLB0Hj6b/SJJ6B10/qC7wuPJZ4jaf+O4qrQf8jTi0AQI2vGNQp+7m9G3
         Mn8ZlkThkff736zw+y3CSlM7giNSbCKn0dOGO8HHS9OEjJBLBqSrdJ0ycObzi6DjboWq
         vXh47VTgtjAi1kbYXjhf8vUXOHXbe+PhK77QnbcZ9x3y5m8Jej8k476tNlC3q1jE7rpo
         77Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491694; x=1799096494;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+I97QiXxLR0q6XzYzuAHiidcK18cLtM/PaK58uBRJw=;
        b=iMU4ahddc6sFxiRglbh/YT0WYJBjousjQq6gvMsfd+tpURzROwYSv2TyVBstdl/nKg
         jNPlalpC73lQHT0oZWq8kXsc7fjrRma8uxq3iKBRpbntbPlhBC+aT4i5eL98/H5Is482
         ebLov+G8UNh/ebYtuIeWFvZJMJmMODBKBxOQ2WIUFqO0Pxib6NogWLKj2QVeswgRlR0e
         vlfZFIriQv7HTKDFa3Kx4bSiRln4ZU3cwcmWVTw1YrNEh7EQL5noBkalJg8ENaah7Uyw
         L+IH9wNPlG6BY+T5gfIr1UZRiDutvAc3XA7vF/UXFvLaDM3lqjUISUrnQ1XVO3ih0pjr
         tpjA==
X-Forwarded-Encrypted: i=1; AL+hErHTtgdSjBDH8l78fJzBPJT/XRQZx7YoZp0nL8NdnMzXcyj1BLXWm5aq6YFGeiB0bIKVEjjx2n+0vtzYmKM6M4G9@lists.infradead.org
X-Gm-Message-State: AB4q+uESQWIxFdqp8DF3BW3l8Lwirz4r6F6Xni9cj2sPEOQ0dzp7v6Xv
	FI0HEIDUFKoOHYGBDOJ/m+V6TRklvxLtJgmRK97W8xAW6TRhR76SY43O
X-Gm-Gg: AZFdTZcd/GdhP7LKhSBc0SlGzAXIaeNycppfRGYZIp8Ycx4uNCBXw1nkubSFy8f72JG
	t8KvLOaJKvRRy0pwW48Hu00s01D9QmLnMzJtuIgDy3DZxo40bSqukfBdP9WQewuRouhgCIDWexF
	ocFAW8MBuhKC6XcHR14ZzCk4JHWT3rS9XnvOw62q23JYsI6o76fiZFXw8InPvd32Fb5bHMejcYH
	6q0ek/mhhW+OjCoL0GF7q9zvQctw8iWPv2oJkHQFTPCCU3hZp6+nWQSGot+jC6t3tp9LabWxPax
	DM1eOqBxXfxCA9SxVYslWJQGuyK7/9RygbcdW6zg7acpRL/oTRMiMlM3oL1t2+e+Pcrbo7FCcxn
	le+lb9u6NQ8qOTzSEMNLbFspw25v0e4i2W+GZht29qDmTM/AzTsonZp7zrgS2nMrExqXjUGaXDm
	WFaWTOVXtsLNISVRFiYJarncXmfrdwN/Ja1nNLT0dJisUvGpfT5OayHXqiNjDqDMtZPaN8yTjDC
	MwGLOYIVgeY1TDawCL7M0tRpnhLgIM9Vk9gilMZ9hQLjyQFcUxz3K4lOCTANar91K0efHeEerJo
	lLYE0w6n4ZLvYxqeUvobPsgGa0hjtod7htamrCPJY69bywM9CViXyHQKq5zTKo49tq0w7QG4qoj
	lxw7unfvU59EPE7c8m39vac8jxwvd5NrQqFXiTQSWg9Pvg5t/OMzrjpr1Ex3If1WpXMJjkwZDDc
	ANnbPLnOVjs9iM97qcZVP76eHHkXOpauy+ZsFGaF1jjgepgR12Mienx7v25zgbnGIgIFjisQPuU
	ECf
X-Received: by 2002:a05:6820:7092:10b0:729:e606:af2a with SMTP id 006d021491bc7-73ac8b11337mr10491195eaf.86.1798491694022;
        Mon, 28 Dec 2026 13:01:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:04 -0700
Subject: [PATCH v6 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
 needing service
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-8-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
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
X-CRM114-CacheID: sfid-20261228_130135_437647_C26C6009 
X-CRM114-Status: GOOD (  22.16  )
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
Capture waiters when retiring the channel and retry them after dropping
the terminating channel lock. Exclude the terminated owner, whose
queued work has been discarded. Recheck each waiter under its own
virtual channel lock; failed claims queue again.

After a non-cyclic transfer ends, the interrupt handler takes all 78
virtual channel locks to find work. With one completion and no other
work this costs 79 virtual channel lock acquisitions, including the
one to handle the interrupt itself.

Record failed physical channel claims under the device lock. When the
IRQ handler releases a batch, take the waiters and add the owners of
the completed channels. These owners still need to finish their cookies
or start their next segments. Visit the resulting bitmap in the same
order as the old scan. A single completion with no waiters now takes
just two virtual channel locks.

Take the bitmap under the same lock as allocation so a failed claim
cannot race with the IRQ snapshot. A waiter may have been terminated
or started before retry, so recheck its work under the virtual channel
lock before dispatching.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 59 ++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 54 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 79a6a88b4889..20e74fc7c144 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -230,6 +230,8 @@ struct sun4i_dma_dev {
 	void __iomem			*base;
 	struct clk			*clk;
 	int				irq;
+	/* Failed claims, separated by physical channel pool; protected by lock. */
+	DECLARE_BITMAP(waiting[2], SUN4I_DMA_NR_MAX_VCHANS);
 	spinlock_t			lock;
 	const struct sun4i_dma_config *cfg;
 	struct reset_control *rst;
@@ -348,15 +350,20 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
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
+			   unsigned long *retry)
 {
 	/* Each end bit is immediately above its half-transfer bit. */
 	u32 mask = end_irqs | (end_irqs >> 1);
+	unsigned long normal_irqs = GENMASK(2 * priv->cfg->ndma_nr_max_channels - 1, 0);
 	unsigned long flags;
 	u32 irqs;
 	int bit;
@@ -369,8 +376,30 @@ static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
 	/* Flush the whole batch before making any channel available. */
 	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
 
+	/* Completions and termination dispatch waiters. Failed retries requeue. */
+	if (retry) {
+		bitmap_zero(retry, SUN4I_DMA_NR_MAX_VCHANS);
+		if (end_irqs & normal_irqs) {
+			bitmap_or(retry, retry, priv->waiting[0],
+				  SUN4I_DMA_NR_MAX_VCHANS);
+			bitmap_zero(priv->waiting[0],
+				    SUN4I_DMA_NR_MAX_VCHANS);
+		}
+		if (end_irqs & ~normal_irqs) {
+			bitmap_or(retry, retry, priv->waiting[1],
+				  SUN4I_DMA_NR_MAX_VCHANS);
+			bitmap_zero(priv->waiting[1],
+				    SUN4I_DMA_NR_MAX_VCHANS);
+		}
+	}
+
 	for_each_set_bit(bit, &end_irqs, 32) {
-		WRITE_ONCE(priv->pchans[bit >> 1].vchan, NULL);
+		struct sun4i_dma_pchan *pchan = &priv->pchans[bit >> 1];
+
+		/* Finish the owner's cookie or start its next segment. */
+		if (retry)
+			__set_bit(pchan->vchan - priv->vchans, retry);
+		WRITE_ONCE(pchan->vchan, NULL);
 		clear_bit(bit >> 1, priv->pchans_used);
 	}
 
@@ -966,7 +995,9 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
 	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
+	DECLARE_BITMAP(retry, SUN4I_DMA_NR_MAX_VCHANS);
 	unsigned long flags;
+	int i;
 	LIST_HEAD(head);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
@@ -983,7 +1014,13 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
+			       retry);
+		/*
+		 * Termination discards this owner's work, but may free a slot
+		 * needed by another virtual channel in the same pool.
+		 */
+		__clear_bit(vchan - priv->vchans, retry);
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -995,6 +1032,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan_terminate_engine_owned_descriptors(&vchan->vc, retained, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 	vchan_dma_desc_free_list(&vchan->vc, &head);
+	if (pchan) {
+		for_each_set_bit(i, retry, SUN4I_DMA_NR_MAX_VCHANS) {
+			struct sun4i_dma_vchan *waiter = &priv->vchans[i];
+
+			spin_lock_irqsave(&waiter->vc.lock, flags);
+			__execute_vchan_pending(priv, waiter);
+			spin_unlock_irqrestore(&waiter->vc.lock, flags);
+		}
+	}
 
 	return 0;
 }
@@ -1190,9 +1236,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	/* Retire completed channels together before dispatching more work. */
 	if (end_irqs) {
-		release_pchans(priv, end_irqs);
+		DECLARE_BITMAP(retry, SUN4I_DMA_NR_MAX_VCHANS);
+
+		release_pchans(priv, end_irqs, retry);
 
-		for (i = 0; i < SUN4I_DMA_NR_MAX_VCHANS; i++) {
+		/* A waiter may have been terminated or started in the meantime. */
+		for_each_set_bit(i, retry, SUN4I_DMA_NR_MAX_VCHANS) {
 			vchan = &priv->vchans[i];
 			spin_lock(&vchan->vc.lock);
 			__execute_vchan_pending(priv, vchan);

-- 
2.53.0


