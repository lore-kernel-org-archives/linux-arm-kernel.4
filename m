Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B59606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AY9pUq/c;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjpjIO2N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yXUpSuaMq+XHYOj6KAFydvycfeINHewEwJCwy54QBJo=; b=AY9pUq/cvNBWdB
	SgA743achtDEb1VMFV+8zjedLNylv0aqLINFY9qkBVO13UAnbPDVTCi//em7JhAbB6krOG+eKkZq3
	5FH0lH3ez6yHxF8cky3Hq+WW9sG/DsZWXrs8i5iMWOPbrRJNvLPzJp9AHPXcGpVmybyzulIqSVxaf
	eVKj1HS1+R5o3Bksc7sPGrpGXG51j0R2Bn/JGAhJsdiZNBEt3DT4tzCowCQFk6Ej5Txkqi6byXDwY
	ehxMJPjskVKIwYSl04/gTdxK/4rQapiqnimp8v+rLq6Lak9Vcw6X3/H8STZaxllupfbSYHf/fPw18
	ZD3BMCt/jFPkAlk9S9ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcV5-0000000BtLQ-1E2l;
	Wed, 16 Dec 2026 00:04:07 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUg-0000000Bt3P-1OCF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:43 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-8654be80da9so877920a34.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379421; x=1797984221; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXUpSuaMq+XHYOj6KAFydvycfeINHewEwJCwy54QBJo=;
        b=jjpjIO2NOWWtCb9lCpIMYru22LVF6XD+tLatq6lIS8Y74nUZfU/tNqpGXCTQZwYvbO
         Edy3e9q/OgMzyAIPnMg+mINPUhSZZr36gxPKwpdtzHuj5DeJkWf5PZB1ZOS2Gdosvbzx
         BcTVQgr2SgELMgaWZmCEEeCMVGQac/CsTYX9fv8CHstDx3UzYMmg0VOiCDuO+eHFwsqe
         etzf3HQXPRNGVd9a7zYU2p99/QsF5/Q9smbjNT4RyEo6LjmE0H0lbuUklUxTWgqpZMAU
         S+RyhiWn9iD8xC+bbaiNPxeNHvMKfetutmhnCgyKxh8lLh7hRVTyn+RtiOzMjdk1mMSC
         eBNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379421; x=1797984221;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXUpSuaMq+XHYOj6KAFydvycfeINHewEwJCwy54QBJo=;
        b=SqHWa4wijfpik8KGhg9NZTVHgTAghLUEMfgW1ewqZyIMHr+H8Lnl+k+7IsT9DxAWgA
         wp0jV/6FaJfe2ObMSTXXqQN0bOgQ9Lt7P2+uexld+qQsdp9o1iT2HMzlgy4iSph+LV7a
         +8zUjOp5Q0vZQf4FYQJfqCHWvR8UXA0OCrY3+zsiawMHXWM9Vq6UpHHAsR+LWqGHg/rd
         BL0iPB+yxZyj71lGfziP0zNLegyyOYuiKZO7hyEE8Ok12CH9K51T0BZ0OvVdFKIz/ncJ
         V49e9BHmp+1G5sP6qcOa99XgZ/R5+og6PO/BLBhH5/r/7M/XOc95x9AOu1uWpmEfu1O8
         zHrA==
X-Forwarded-Encrypted: i=1; AL+hErH54zJ7/hWa57PeQ+jU2C43I7usWIdAAmUUiKKYQBgHqejFIQ/82lD26XArlSqvynuKlaw2q5Frkm7S7kjSHh/0@lists.infradead.org
X-Gm-Message-State: AB4q+uEtPkz3onzXW8nYV35HnMradPChNiYi9I31sIb7BAUSnBzLoKvn
	FNjeo04IEGfoNii7cU+kIOLMw93opqqkfC2QH1VTOk/PCqdlBx79/65b
X-Gm-Gg: AZFdTZdOH5oTvGUk1n06XwuREZkGjC8b+jB31T2NnOSDTgMe2UR86a93iDYw8kMZ9dt
	18j1EBkTjUOuJpA20gqhheCHFlZ5bPzyPWPDaKrolI8cf7kfxn/5/qM2HJyCN4tgY3+PRSBW+0X
	t9TBA6rttsw4+7I2oc5sUCT04Slw8iuT2eq0z378cEnf6tzOtK6JgkPdY/BG53dTFnS5yOX1E3q
	r46490aitDiIjWoN3cYJU9yC1Lzvo9FpijK+wrmThvTaWMe5RCjadyfY/WW47dPYNbkATMHfvVt
	J3f1d946IGP5XsU8QprTsGWK2l9DUtmVkrRK3V+Int/0Ehq5MXrAxG8eD80higBqtPI3m+/oF72
	p5ZJ6LlFISWeubsvU3hgzO/Hr0hRuxBS1XCxGXPuODDOqSKR70Fjy6bOOC+NXAFW9+OEQwa6bfk
	qzrkALgizmJrY2auHNqTOs1N+khSUYMnIH5ojsjMgV1FG2kWL28Wu0uhfZUEgaptJMwMjADDmHp
	UcnfLmj7uJytUETw/o9spRC/GxtHX2GpYjhLrbsf9SImQeXhg5KIv/699b9WqOmwCeax/FBKMBM
	LgxcgWFDInNJGnlIBy4+MNuNVPndLvqhYdwemXGeDeaQv7dSQVupg24tW2dq/WMvmsytiOiT0VW
	wTZ09j4lEhSR7CGBbDKTs4SGxCB7FESpP81nn1ep8a8SuF3wplGGF8+++68C4WXrmO9SDDlASFp
	u6SvF4UJK5/t97QufRFfgoMcUd3Q7xYz6yWTdM/xdwc0EeUyPgBUrARiRGc3wFytPoiXhrpfTKK
	L0m1JKoEQtIwiP98VJIjMUM
X-Received: by 2002:a05:6830:3d8f:b0:864:9b84:7a88 with SMTP id 46e09a7af769-8661ccc19ccmr293008a34.21.1797379421267;
        Tue, 15 Dec 2026 16:03:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:08 -0700
Subject: [PATCH v5 09/16] dmaengine: sun6i: retire interrupt state before
 reusing physical channels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-9-71b695390a7b@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160342_435667_252B4508 
X-CRM114-Status: GOOD (  13.24  )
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
index 18a256972a67..9273bd438764 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -503,6 +503,11 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	irq_reg = pchan->idx / sdev->cfg->num_channels_per_reg;
 	irq_offset = pchan->idx % sdev->cfg->num_channels_per_reg;
 
+	/* Do not deliver a previous transfer's interrupt to this descriptor. */
+	sun6i_write_irq_stat(sdev, irq_reg,
+			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
+			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
+
 	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
@@ -987,6 +992,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
+	u32 irq_reg, irq_shift, irq_mask;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -1008,9 +1014,20 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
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


