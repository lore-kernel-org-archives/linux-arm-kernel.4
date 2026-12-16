Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C294606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MLty7LEn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8qnEh+g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1hAPItWLbNTc1vpqulqh3HN1gWqFnfBjywhYVxzcR8U=; b=MLty7LEnrQeDHX
	511pBqoSqrIFqH/uuKFPi0846vt/r+HTxYh2A0jFDkpH9bfMXeeDmmu9If8P/Q3DDk+qM8ESwMgDV
	wO8U8+Mqs4Pp+g7mBvuIQ8mpFi522Z4Rp7Iyygd09hueYd/iQWz98QiKD+uTlTQm0WTDNzvGfXrC6
	ujXpaioY0ptAhU2qiFHafD7ypc+zvgCaIBjFn3RM5cJTZEXTbLTHHsXV1dTMOZnJ6/vFVxdF1psA1
	D81m3+OvDBR/NzEvMtpOm4MBE0o4n9DPr8BUoTHSRvA7DIuG9FeHj8N7n+SwWnxU2c3QLFgE2NfNn
	n9oh7TO08zfYhlSk1p8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcVA-0000000BtTB-0fVe;
	Wed, 16 Dec 2026 00:04:12 +0000
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUq-0000000BtCg-1G8t
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:54 +0000
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-847ac7ccd85so1286172a34.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379431; x=1797984231; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1hAPItWLbNTc1vpqulqh3HN1gWqFnfBjywhYVxzcR8U=;
        b=q8qnEh+g/lnlvgW8qfNCgomKOEoGduXyTLQ2JY6Tw834QCOsaIn+V1di1lCIWmLuDD
         pqPqaU74fDYtwVXJ33JNMPBEpvEhj5E88ckMBpFs8kILfwcPF1a/WQhC1u46yl43WFH1
         ZYjo7i1erT+kF1WpSMM94Nawc0ralwskGfefDNm8Bg8g1hErnbwpt5DPmVp8tMOq2ieU
         cEgepI5We8X1D+dWC8V0OmnA0YKiwZpGXGkbNwYdAkv9ECEqHukxG34myehdRD/Ch64w
         Y1qA3ZxHTRK6HOmelRp+a3qXvATHXUJ9IKxvFElLUFT1mxdJAatggEbbt0EgSnKtdzSB
         vnoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379431; x=1797984231;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hAPItWLbNTc1vpqulqh3HN1gWqFnfBjywhYVxzcR8U=;
        b=n5jrIqgyLrHkvLZlDuyWeUTYTpjDa2RikW3EYLxhPP7dWQB9g/8NeEnu09JAJeusMF
         LwsrDcOl7bRqrs+pgKqBw02geW/IBJ28oZR7GQscnINdLOrJjx089xoaXVEzcEbzcIC+
         fDbP3D5AJU+NgtrQYDoWV1fCnU4mRA1ekUuHOGzKXs77vACO/TNmILYNnpbwaQ/NMdmq
         XfpDc+n7GBUPr74k0i1XDzVbGTtqvkF9Hx0kpA9Ifj0pMtI7Yju87N7tfc5T4lIrpqT8
         6WL+6MQ7B9kw9FOkQLr9DEJGUpAOlKNG/bvTiFvHenRSrm3i0h5g5izZFoZAhCmdGl+7
         W1DQ==
X-Forwarded-Encrypted: i=1; AL+hErGmpqlBf03axHsW1DNki6cYOveZLDcTMZar7P9C/8WhGFO6G/MVOQJwDQO/+UE63uoBwGFSgx46Zqba6d+g7Fdr@lists.infradead.org
X-Gm-Message-State: AB4q+uFTPkHWPiclZ8gnVyliiz9kniTjznCKaTMBck5dZJyXBjk+XqbO
	+lV2Az4EclxG7bPbLDEIbPiZBOYw+FwSYKRTeqPsZcfXbmpex7ZpmuJW
X-Gm-Gg: AZFdTZfTIAskEZLLVH9bljmwX2UCiaOTDUHRRIpy9sG4UeVMrMCbfgFq/1qCjrriqMB
	kC9cKwRgTuGcmTuq9CFfwCQYFRG/ByX0Sci7Bi+TH7WIkg4MLecF855e5oQmxFZLhZ3URex+F1P
	lnovE3q08doZGFCovQ+QDAat6EmGUbQZt4cCJqrB8XJ2fpfE/YpDcjEXtnkeRo16bcVHonThmdZ
	IlvLji2+53MmEGpypqXtdU/KxR2FkCgHvcN0wB1gUS5FFHIyY+0p160U81Bhquo8G2bep7YHT6I
	cEgg2bCHI0O/XnLQckLYeHLNRCmd9rEWt5SmnQXA7O58+Oj/MGiamtcmvjj5k3lt1jI+1PePJtE
	f4lgb/rKdOJBTttAeST7UujAX+phbaV+qPMfP8722VQVmidnItNpxa+H67ZPeOlcWwMVgNeF1WN
	BT8/T0pgcAPOXtD5wYir0dfbwPkmGLB4CydWp8KDH7UczZ8xDR44oNhM67kTo7CI3JMr4Dn+f7R
	9ZhYd9ZWKe/IChmV+3XAiJJIRfkXnzsw6T4d/nRX74XhIw57S2Ha9KgYJRX7tfjtc8Tx0EOwWQ1
	K21zkAYJa1/VJWftLBUm4m83PUIKI4nKFSsqRKomDzHeMGZrTCuw4g/3VfnKtTgic0LdyvU8BsD
	g4H+cxaZqB+qn3+IqWrnQUVULhvI0Rqn/fLYaFB0DGNu7D+n2MAoG7nLOLVybSNAEL6XNKQ/3xb
	EQPtHxC+5FZQ9P7/iJelS8Qy5z8kjEekvrOQy1CGHHHaOCPWUThQapCR7LNHLHfvGyYv89U0fVU
	8A=
X-Received: by 2002:a05:6830:3488:b0:862:a48e:24c8 with SMTP id 46e09a7af769-866196e6738mr1195704a34.14.1797379431254;
        Tue, 15 Dec 2026 16:03:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:15 -0700
Subject: [PATCH v5 16/16] dmaengine: sun6i: keep transfer status queries
 local to the channel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-16-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160352_434049_845D3BA1 
X-CRM114-Status: GOOD (  15.29  )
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

Polling a long scatterlist can delay interrupt handling and starts
on unrelated physical channels while the driver retries the register
snapshot or walks the link chain under the controller lock.

Assignment, completion and termination already take both the device
and virtual channel locks. Take the virtual channel lock when pausing
as well, in the same order as resume. Holding that lock alone then
keeps the physical channel and descriptor stable throughout a status
query and serializes the query with pause and resume.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 0f71bba0cc4a..bac82b2bc527 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -219,7 +219,9 @@ struct sun6i_dma_dev {
 	struct clk		*clk_mbus;
 	int			irq;
 	/*
-	 * Physical channels, pending list and registers; nests outside vc.lock.
+	 * Physical channel assignment, pending list and shared registers.
+	 * Nest outside vc.lock when changing ownership or pause state so
+	 * tx_status can sample its own channel under vc.lock alone.
 	 * virt-dma also takes vc.lock independently for its lists and cookies.
 	 */
 	spinlock_t		lock;
@@ -957,6 +959,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 	vchan->paused = true;
 	pchan = vchan->phy;
 	if (pchan) {
@@ -967,6 +970,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	} else {
 		list_del_init(&vchan->node);
 	}
+	spin_unlock(&vchan->vc.lock);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
@@ -1078,15 +1082,13 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   dma_cookie_t cookie,
 					   struct dma_tx_state *state)
 {
-	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
 	enum dma_status ret;
 	unsigned long flags;
 	size_t bytes;
 
-	spin_lock_irqsave(&sdev->lock, flags);
-	spin_lock(&vchan->vc.lock);
+	spin_lock_irqsave(&vchan->vc.lock, flags);
 	ret = dma_cookie_status(chan, cookie, state);
 	if (ret == DMA_IN_PROGRESS && vchan->paused)
 		ret = DMA_PAUSED;
@@ -1101,8 +1103,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 
 	dma_set_residue(state, bytes);
 out:
-	spin_unlock(&vchan->vc.lock);
-	spin_unlock_irqrestore(&sdev->lock, flags);
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	return ret;
 }

-- 
2.53.0


