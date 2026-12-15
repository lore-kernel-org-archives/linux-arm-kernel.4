Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B4D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NicJ+lbR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZM6GBvC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RxFtvROjd8f6E35BBVNv7h57BbZWcxGM1+bCwTPy30o=; b=NicJ+lbROTqe+G
	iwpNIu/Dd8y48moGIwOgFsz6S0fv8BjUKkFZMhPKy3TWr1RQbUis18T8zM2z9vjtSJKUuU97OmhlK
	/uAdzNoczghoYnsUfVbbJqswv9lxQV0Zvu7YIi1ZrEnRkzDWINK6RdaYnV67FvI4Wnqyu+pwp2OS7
	Ih/Vp/twp4/iSw5yxDEpuLlNpNNMbEZbyvTMjAwg7xO2s28x+bcdnWgifiUTTuaFOOasVEmRr8Ml7
	BaQBmstGE3Ra7+BP8KrbNIE9ZACM9DsHIYjr6G0Xdbvc8rjsV+LYB1Edy496D9ocMhczT7ckiIlgs
	G/AQsbQ3MoQb2+eu2L3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbRt-0000000BmLl-365f;
	Tue, 15 Dec 2026 22:56:45 +0000
Received: from mail-oi1-x22a.google.com ([2607:f8b0:4864:20::22a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbRA-0000000Blv5-32Gc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:56:03 +0000
Received: by mail-oi1-x22a.google.com with SMTP id 5614622812f47-53ec2cc397aso744983b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375359; x=1797980159; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxFtvROjd8f6E35BBVNv7h57BbZWcxGM1+bCwTPy30o=;
        b=VZM6GBvCGPxrcUo4uMGwRSnPZLULDm2Yjay7vv9YXtPFVZ1ZVUbNXLaVUlwQXEt/PE
         g8pCyvv3ud5WtI/7fcClZnorHKqlUmzmWeIM82sPmNn4v0uTtliPXqzxaLP0af9g1lBB
         lxIzM8IbYHgMgNdDxtRvhvLBSU3yV8dZau1J3+CS1UZSp5FcJ8EZXoUYXL7tAOizyE4u
         wUH3sX00AjAfqb2IByO8En/lCMmz6KVIAjhZyvQPINSdTuVwsq9iV7WI2qoETrVpqukW
         mf2ho/KkZFyD4poEYX3W7L1HUCD0t1yswqVJR1r6rrzK0uQSErHs1AVgawLoazhXiauj
         GTqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375359; x=1797980159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxFtvROjd8f6E35BBVNv7h57BbZWcxGM1+bCwTPy30o=;
        b=qeF3nEb1pDHRT8IqFbOda9wUMgMh3J/sasVUy7GxZeIsguf3wsPIqOdJoRkr8RXsMm
         cihz2G0cSX0cloZ3QNDc1OLl0XCSQIjOF3MuYhQsFHBR9WPsvnwebFPq7+e8zrxKd6YU
         XTB3KMHCkCyLBVaVTjmXr4Ypc9t974vCh25PxJ/mZrexUy4Gcml25NH3SAQPimvU1U0J
         5R+q/eUrWxpi/clQMif/EnYkTg/BvCz5vguwJq9lnFce1ZkltU77bD0Rx+Sq7E/yi0Tk
         0u9zwa5XVf1HUeI0LwXO2rIBeAvOfYAEFQWzSnJXtKQfyKmbZNWNbxCfbluuJzM7Ziuh
         k1/w==
X-Forwarded-Encrypted: i=1; AL+hErEXk0R0sI/Jm47b3Cw7KVECSIvAUTcMf+BbVfk0r3Wf6EdkxnHnWt+3VO9ADvvDKRjGJrjVCwZvkSdfzWKR1eWg@lists.infradead.org
X-Gm-Message-State: AB4q+uF9erYQEDipKUVd/WTnceXO9qNhLozLWgPqKdvvV4QspZJn8cdk
	1jT7aSJzAl9TwkgvRUeBav8ZnIVgGxOiQar2zTOZ0/ivloD2qWwxVbS7
X-Gm-Gg: AZFdTZfXTpe9CvcR6TXWge5Mm1hmvOKSCBQQWeLKu3zrpVf3v+e5j/3JKB1cXfDVagd
	8/uOtewQuh8K3IyvAdi5Q1QZG5btx8SVcdn0w7t3UxWEdbmhKXgsdMMyMOhGZyC2Cyju7OrY3sk
	A/AnCUsq43TWU4T8X3W+TVzRWEKeGa8oK0av6PRzQ9ZWkxYw97+TifJql/wuhEpms3+/xDj0aZG
	QAU3lqA80oa/d2MraFrLutO6Kya4JCqfTijEee54R062rmicP2PhmkzyoRDYy02mGBIcnqXq2wN
	VwUJs0ajiD77rQ5yreBfS5c9m5P0b7+7NByNx6caWZsj8lGE825ofLefw5mMF0VF5s3TbcTznmq
	X4BIMt/pVZWdd1DEpPqzHTtAXPdeK37YvDe+Ae/We16aDyiVfQV5vYtuEeevWE82c1CxEfZXPrn
	9+h0149AiUxOrJQgs+yK+BT/QiXx3Goaxs5OO7rHboIfNYBLA3ecSBc4J8RSSYBv/H1Fj2o8aC1
	AvUqWd03hmnfVpQm23nhlYBIGUr9l6mB4y6DWtlMf1tQng7trwDhSDPJQOehtEsTQlKpGoXGV16
	ojla12wIV2wu7Lu1a6+epbH+5FBZgF6ZfQ6qdKvuUmjDGKkhUpKo5cVJJ6+nh2LQXOL1WBkzCn8
	WeKEr4TO/VLg3qXdq3QPsZBIRrjyRLpNshh5eBVfulyK6tOhXyic6POW6Ik76nG0g3FV0VTsNnw
	S4g/u9OQnDsAHFdi2jRjtK8xw1d58QxhEUG0Kit3jyTl31fA8UsVXld/p8NNOVHHvbkBhA/sD4r
	cSN
X-Received: by 2002:a05:6808:301e:b0:53b:30cf:ba6e with SMTP id 5614622812f47-582422f3265mr340456b6e.1.1797375359634;
        Tue, 15 Dec 2026 14:55:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:47 -0700
Subject: [PATCH v4 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
 needing service
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-8-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_145600_841035_46447B81 
X-CRM114-Status: GOOD (  20.73  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
cannot race with the IRQ snapshot. Leave the waiters in place on
termination, which does not dispatch work. Failed retries set their
bits again. Recheck work under the virtual channel lock as before,
so a stale bit after termination or a successful start is harmless.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 0f3fe170749c..0a5b27cd5c7c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -230,6 +230,8 @@ struct sun4i_dma_dev {
 	void __iomem			*base;
 	struct clk			*clk;
 	int				irq;
+	/* Failed physical channel claims, protected by lock. */
+	DECLARE_BITMAP(waiting, SUN4I_DMA_NR_MAX_VCHANS);
 	spinlock_t			lock;
 	const struct sun4i_dma_config *cfg;
 	struct reset_control *rst;
@@ -348,12 +350,15 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 		writel_relaxed(irqs, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
 		break;
 	}
+	if (!pchan)
+		__set_bit(vchan - priv->vchans, priv->waiting);
 	spin_unlock_irqrestore(&priv->lock, flags);
 
 	return pchan;
 }
 
-static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
+static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs,
+			   unsigned long *retry)
 {
 	/* Each end bit is immediately above its half-transfer bit. */
 	u32 mask = end_irqs | (end_irqs >> 1);
@@ -369,8 +374,19 @@ static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
 	/* Flush the whole batch before making any channel available. */
 	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
 
+	/* Only IRQ completion dispatches work. Failed retries queue again. */
+	if (retry) {
+		bitmap_copy(retry, priv->waiting, SUN4I_DMA_NR_MAX_VCHANS);
+		bitmap_zero(priv->waiting, SUN4I_DMA_NR_MAX_VCHANS);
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
 
@@ -983,7 +999,8 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
+			       NULL);
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -1188,9 +1205,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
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


