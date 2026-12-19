Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBC0606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dO7soFEy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gtaa/p8C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ceTyuMZXGkBh8nAYd4skph3N5BLR7aepWaebQCT4kQs=; b=dO7soFEyD/FPCj
	PpNEWQ6YmtfIEAKTfnl0lWAklsoIvCIMUSgWBgais+5diqkDd9ynLIkh1NKJ7XIOQpAj5wkbuK6A/
	6lOfcooUT2ghcZrv3hIEngj6TZWEbl61VuR7SQCLqfXcau4QFiNG1OFl5PtERrH0acOZ9+wg6VjR7
	jLxz9o1pcPp5QR5bi3G2LQv+cBDAoSVtYL9u5Q34yQBshwsr/bcMry6FO09zCbyyp620Ob6OlQxFM
	JOQOJAGykvPf21mkLEcQwWIwtZduS7K1YDkm+JO/XwIvMp1dq1d/oSTqWLpNbgX/t75O1UNmOiFfv
	f8Hr6unrc4vH2U69KwBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeon0-00000004Gqg-0HOH;
	Sat, 19 Dec 2026 07:23:34 +0000
Received: from mail-ot1-x336.google.com ([2607:f8b0:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeomt-00000004GkD-1WdN
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:23:28 +0000
Received: by mail-ot1-x336.google.com with SMTP id 46e09a7af769-8664d69383eso132366a34.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 23:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665006; x=1798269806; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ceTyuMZXGkBh8nAYd4skph3N5BLR7aepWaebQCT4kQs=;
        b=Gtaa/p8CdbAen17cpqhPoHbaeqssVpP9qi2ad7gJ9yFrL9jdwSSDQXrT0IQcPNSGdN
         USWVJ1sYk1AG3Dxm45pUq/HXVmXGWzou2impH7BLNC/W/2uJ+HJGi8YeNnkPf0cflnuL
         y4taO1HyKBbfL6jUbV3hov/QKtzBLtqbzqgqE5SMs2+2B72MD8yh6a9gos/4LCRgBSJS
         5lztBsB5ZwFmJhv5d61u5qpJALEwIjEDmUMdLh/3JTsMbISyhHmMfF1/hPWadtrTdKGz
         +QubB1nu2TBevUX68CklW5bZJNSzyZT6KdHMznn2xZegCExq7cF+9aV9k62NyQu+93+u
         izlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665006; x=1798269806;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ceTyuMZXGkBh8nAYd4skph3N5BLR7aepWaebQCT4kQs=;
        b=C4kw7aFGKKHbipwWAoYhylHtoLuyfGhWKrhvKfyc0jIrt6hsV8QpU/mz4tB0a6g0J0
         wf2gkB8ALDHQZbwTmm3cOfXjaZ7xjIvXeBgng5DdmqQQTTOzkYPWVI9TOfDgmBgkj44w
         7NWsVqiedujOrWmUjEJhL2vyoaKWSBEdav7i5GWi4tJNUC5pe4X6n4ZXQ5aUS5w8yM8b
         fSQoTb7ri8JoJXT1XwX5BT9Ame+GiJ899wSAwLVrfEe0sL6T04bJQWlKCyizhvpwdqSY
         ALQU/AQe9JggGn+/DfBo7xLnJHONHBqnM6TOHxn/cDpwML28zEW8MWUrzLqvoIiC6FRP
         M6hg==
X-Forwarded-Encrypted: i=1; AL+hErGgRKFL/hLguU9r2nWELEjogSHAASTBk69U4YzsPl/grSUxfvVaq09AOobUzslMQUYddfys1zj8vxN1Y48ky+FJ@lists.infradead.org
X-Gm-Message-State: AB4q+uHYVh4XrczX6Jr0+TwpS+k/CGylyI3yY2vH3wwAN8Bc0aeh1T0P
	fOtEkqypgeWTxVNlc2b2qGyjiTwY5sLDzS4eNMhSRcfs7JKC19VL46SA
X-Gm-Gg: AZFdTZdZVzb/UEV2X9HXn04LyxIG1tSS6e/nz792ZxVPyMbreImmILAFeTAg8h/nvjx
	70Zn26ZTsti+SxFM43tpdds6gX0Gg3eHv4WHuVtVnVvI7UgN5RFlx3bTLQY2Do2Siy068QzMrWD
	pkv0o5ncKw9HBtRd3Ew+3eQv9Nsj3MakTJzrLztUKAjnt1sq9dhVt9HbMv/w/9Kq3grlGeKCVwy
	Oo4Tgm8Oij04vftALn2Lou1GbZ7yFZsT3R0736Tb6L6dxQ4Hy06q5OAuRU7j52DHvJabZ2r0h8J
	us41WKX+0b2cqfl9sdwudi7VFKPZU3MBRtN5cVbBBlwAjRu1FcaZG3XnvJFCXnABLMCc/6YzX0x
	FovD/dkuNvQ3YDQNpAKgEVE5N2kIMZ0tqtgESkDCmHSTHGD/Q35YWacKGiFv4k+pCE0Mjd9ZXMf
	4X5AGhZBKeevkM4P7MCl5bryM0E6NeB1RhB15+RsfQvs/ti7gE4E56aw+znL+ikekcMpCsq9PXh
	vZcupL/Lgco+u7xOXejBDeX/l5NPcSEerB9Mezh6/ENqvaYssHAEpIts9qR4TDdllvY4oFG39WY
	V6/vKpGmH25jXbJpWiPTfIYdnMMCcwQ4mkx/YnkQ1HCcvKnj918nUxA/1AxJ1Q96io/brVP2a1s
	3VEuBPGE33uwdoKHyf+HjBzupF2Tcm7Xw4aBvqHh0/9+XKfcNpL9hiB9Xko+weEuUFwPn9ok2Ys
	X8CfCEN3C3A5I759VKcS9Sq30pJw3CHQuPI/UFos/rKDlJPjKtIFWI2zgfwSYHpx0+PlT8PJRVi
	lw=
X-Received: by 2002:a05:6830:2b07:b0:864:45fb:119e with SMTP id 46e09a7af769-8664ba7a043mr844300a34.11.1797665006197;
        Fri, 18 Dec 2026 23:23:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:13 -0700
Subject: [PATCH v5 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
 needing service
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-8-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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
X-CRM114-CacheID: sfid-20261218_232327_546833_B31027A3 
X-CRM114-Status: GOOD (  21.10  )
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
 drivers/dma/sun4i-dma.c | 43 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 38 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 911d6e6fd315..cd88668b517d 100644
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
 
+	/* Only IRQ completion dispatches work. Failed retries queue again. */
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
 
@@ -983,7 +1012,8 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
+			       NULL);
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -1190,9 +1220,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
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


