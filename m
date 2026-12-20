Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E18606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=opmRoPUK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nncfBXzt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=E3cWnJmsuatoNT40u49NKFxb1Zmf02KpS3MklXArJos=; b=opmRoPUKPNNnU0
	MSeV8rjF/nRaCyXCIrQyLQ7DqIbKSaKPvwBw6XVAGM/5E3gf7g6MuTCBYifDK1I5DRZfD5V1ZYpcf
	0Oc+g4HSoUegu7QJP1vgUAl7ZilFbRqUgvd7W87Q1yYSyjuR1jAbPlmWcsn/lwdBBgXDdiN845YT2
	ZZZ7L/jMnPXvR9TQmc/xMsoQWX2wVW5AtESayRY2UP6CJH+lmkeaqJG7XZdul+AL//UOCl4k1yIkB
	gEQ9GX8vdtrCo675V/vgzMEoWVB0zj2GN6gSUmIp9OmhIte4UHhk+5BIj8ojk5MbTCdi0D0ZNn7Uh
	mSl8YlAzugKSFKWRIUBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hd-00000005XY8-0JTn;
	Sun, 20 Dec 2026 01:27:09 +0000
Received: from mail-oa1-x33.google.com ([2001:4860:4864:20::33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5hY-00000005XTB-2NFL
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:27:05 +0000
Received: by mail-oa1-x33.google.com with SMTP id 586e51a60fabf-48e9476e26aso1294233fac.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:27:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730023; x=1798334823; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3cWnJmsuatoNT40u49NKFxb1Zmf02KpS3MklXArJos=;
        b=nncfBXztWrc+lO149Fh64ctshhvUiL0pfYIbMWLv07cM3cDLzH6U3BPkiRAbJtrpVK
         rCWI0yc5U9aBKQmUeERIFodESFKOxU+S7fvcXY+HFyewYD+UQkB9KKt623HCfzIImFw4
         AYaxrEraVJdauw30+hih8Llxy2lZl6BG+KJdFGPc0SAHhn8YXaDyi4/PPH+JWwdmPtHm
         2C4uAfOX/N1INYv1Vx/GbLxwWkev3Hyr8TIsr89Q79CYyqCJgNJ4lfiCfXi2qBCcJQSb
         BQyQ22FmaOJFw/hWjI8JLhiCNkCGvJJ8y4NKiDqhIfLe32AZL12IzeaIpEblDHG5O7Sw
         78Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730023; x=1798334823;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E3cWnJmsuatoNT40u49NKFxb1Zmf02KpS3MklXArJos=;
        b=Bqr1Im0QAgDRGUfmTsBRo/QfkHW0QzoGm4hCfUe8rVFRdveoVlSNpHmWPKRiDEEj4W
         r/d25j564+yGc9CJAPKeqDuRrf55pkx8CBzJasP1+BJCwBdmVXPV8y1jMI0ssH8QFCXZ
         hp3QMJE8MtqM/m38WG7bVtpJ+FWGP/OzubR9Yxi/gfQxCkgEnx0kpn9+cKX5aBUoLvDP
         8+EDH/Bki5VVDyWr1PQo92nVqiI/ePjCsSH4VWYapkVCuYU3oN6qQYMxn5HhMQuHSqOK
         3HPY29LaGJofTVpJbj4esKFaxPUwDq4oxlUb8QTWn6xJcEsU4IZJFGtmbiH9b8RhMFTs
         gz6g==
X-Forwarded-Encrypted: i=1; AL+hErE5XeHSrAPwPMEqV9Ae3d0y308IUe1p4SigmGb8Qg/O2cBRHhkIugARjck1F3dIMtqycaOII8k3VQLiohkFJXli@lists.infradead.org
X-Gm-Message-State: AB4q+uHMzG9BnoouhCvAGiIElT8ec2KukywaKSMZIKfWWbgBVgKeeSQb
	ph2SSa2PfZJzbvmDhgTAhfF3FyzbnUaK9m007TugB/8O0PDjxPQNMaOu
X-Gm-Gg: AZFdTZcOQT86n6EaDELnBS38bReaA0C/R/rzgNYBpdlXdE6l168zyUsewe78GmU0V35
	0YYPybrCY7PfCWs60nC0b25BUVtHXbmwakJQ48hrxkEYktO3hfhYxiysYMluByj35/ccbk1+tcK
	HT0sh+2DAgGeMwbq456tM6K5Y5QAXdyV7dKs69skKBekxqN9j/C0P/CqrNMNDlH9u8MVUUNYFUQ
	ZziO5CyWPv9AqDlNpPMWdh0b3WOZVnLOxTU3kmqXyoTHkG0mr1ECMLdQichQuf8eEae8lec6LaG
	o5EbadziNL0Lx1wgMDpSpgcFMaojbEfX2Khdtk3smpZTYVOVsQe7wkVWS6Be3tpMs6II+pka+VV
	uMvIA4+4juQsWwl0SX4NP8Y45qIb1TzNbHoAKJA+y67w91Ehenyv/iUMsAARlFzqdcX1OtyVVsg
	kbHjgJYaqX4rVWxAt/HcBuGX4qPTMZpEnvPShBn4yLpjMNP72JIRgtGpswe99KxqVxXhBE7MYSj
	l4NiK0VxvLhxKLSBnvKViPNhpRJFRn1WEmBn/mIQ1E4a5KjNJoIJsZea4CKh28J4MgVLWAGvE3H
	y21RWHww9EtjwzfWNLP81Z6eaZlsolV+Khz+FiJGcSPlmhe1uqR5zLSH5vyv2H0wyc4g0pxgS3d
	Kfawl8E7RcOA/R+yyDj9S6bmq7FyBqXFn59lpR6lh2ya4iSkS7D0qsZPZ/SZ3dU1nlPyhxGTaIS
	vVzvy5AfzJcIA4nrzLQLjDLSd1RT99mcNseMHYtUBQExxp+6KuuIACfFhrdRyIXbbXqAcNP6x0B
	Md1
X-Received: by 2002:a05:6820:c83:b0:723:4736:abf0 with SMTP id 006d021491bc7-72edff56b70mr1711042eaf.43.1797730023523;
        Sat, 19 Dec 2026 17:27:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:17 -0700
Subject: [PATCH v6 08/16] dmaengine: sun6i: retire interrupt state before
 reusing physical channels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-8-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_172704_626128_D4EC1B0B 
X-CRM114-Status: GOOD (  12.62  )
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

Termination stops a physical channel and drops its owner without masking
or clearing its interrupt state. A completion latched by the old transfer
can therefore be delivered to a descriptor installed after reassignment.

Mask and acknowledge the stopped channel's interrupts before releasing
its ownership, and clear pending status before starting a new descriptor.
Keep these register updates under the same device lock used to sample and
acknowledge interrupts in the handler.

If termination frees a physical channel and another virtual channel is
waiting, schedule the allocator under the same lock. The waiter can then
start even if no further interrupt occurs.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index bb867ddc7175..a03ceeaa6f9a 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -509,6 +509,11 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	irq_reg = pchan->idx / sdev->cfg->num_channels_per_reg;
 	irq_offset = pchan->idx % sdev->cfg->num_channels_per_reg;
 
+	/* Do not deliver a previous transfer's interrupt to this descriptor. */
+	sun6i_write_irq_stat(sdev, irq_reg,
+			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
+			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
+
 	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
@@ -994,6 +999,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
+	u32 irq_reg, irq_shift, irq_mask;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -1015,9 +1021,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		writel(DMA_CHAN_ENABLE_STOP, pchan->base + DMA_CHAN_ENABLE);
 		writel(DMA_CHAN_PAUSE_RESUME, pchan->base + DMA_CHAN_PAUSE);
 
+		irq_reg = pchan->idx / sdev->cfg->num_channels_per_reg;
+		irq_shift = (pchan->idx % sdev->cfg->num_channels_per_reg) *
+			    DMA_IRQ_CHAN_WIDTH;
+		irq_mask = (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) << irq_shift;
+		sun6i_write_irq_en(sdev, irq_reg,
+				   sun6i_read_irq_en(sdev, irq_reg) & ~irq_mask);
+		sun6i_write_irq_stat(sdev, irq_reg, irq_mask);
+
 		vchan->phy = NULL;
 		pchan->vchan = NULL;
 		pchan->desc = NULL;
+
+		if (!list_empty(&sdev->pending))
+			sun6i_dma_schedule(sdev);
 	}
 
 	spin_unlock(&vchan->vc.lock);

-- 
2.53.0


