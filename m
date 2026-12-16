Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736C1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rvONs2t0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjxdpbL1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xZcLbCZhu351hVsxo45WrKu9winEg177BeBM+YaYLM0=; b=rvONs2t0v+hhRH
	aqe/2dwhrdBOWGosKUon7uAU1+FviuYkbaQWHNRqZAfmv6xwn5tYhbEWsiVZUg9TP3gi4yO3MAb8r
	SYg/8F0RjknMEEvtCCHXb/5UMUZpszM/TX4l2Ut68G7qIwVgg8xjPca0PeZeqpcSX55MDJOYQbUS4
	lfz2hNayjlF15KIOg7a6fkdpafI2v2wzTEmFZnYPO3Bp6q9aFx/zU9VSYlitg1fSFTwrTtEGRXXDT
	Z+/pUJDI3qUvsC4rho1Seko6uAVFnN8wlla7ckw3oF222xPknzNMj6IF2LRJkBkMTTVWXEyCAMP4/
	ReR9uOqgBoc9Jj3Evwkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcV8-0000000BtR2-3IQD;
	Wed, 16 Dec 2026 00:04:10 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcUm-0000000Bt9j-1qdK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:03:49 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-86448194350so768351a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 16:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379428; x=1797984228; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZcLbCZhu351hVsxo45WrKu9winEg177BeBM+YaYLM0=;
        b=GjxdpbL1hMCDFu15nJD83R2z39vzAwGhuGeHes1HffB17Y4RB7/UZBKVWiBAWLETEh
         lAHR4/mOU4PRL0lwecP0qSfMDHx5kgLnvCTxBSg9ytRWy2yJy49gZ9cPJo4NGLMSWmv2
         NCl9KukCGS3Y9+vevypoHp8xnzF2tfYGF3slnDbNNS0KXMcPThBXFAsPu4SmmZBq4tai
         MNkkkELH/lgnZJn/qRGgigRU6BbmYXXA46xW5haGi0kqbETo88WLSxiIynzB069K5gQr
         bTLgZ3uLir4O8wgTiaBNIO94a3aR46SdO14xYPJrqyXCoZj8F94K7RYlm3HUXbGRoMiK
         /UmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379428; x=1797984228;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xZcLbCZhu351hVsxo45WrKu9winEg177BeBM+YaYLM0=;
        b=TyCX5F6mJbOavv22rcgh/lj0AR6NCgT3f3OMFfLUJ4A5XPVZCw8PRxPmHxEypbkLMt
         u94pufi5YUGW1WQScAbpeM7HwiGBioqR0YTRLxmd3u9PrjQ3z6Q8k6Ln4ZuzyLlPqeoN
         Jsh1LrgSgp396Y5hKEPdbEdrTWDiclKvc7Yj6AkFrXLQ8xVCR930WZn3/u1nppIlOjec
         Xjzepuq/MspjIy/SY+MuvRLJgelw2EsyjUz8Q47xvHiwhZppy8KR+Dqta9ZMaV4fiER7
         P+XT64JuFI/zcJ5osSKvZeJ+R+8iqU1yb4k3B8FRJI9RMTkJH5Jq2ij28EoyM4u2/g9L
         rwVQ==
X-Forwarded-Encrypted: i=1; AL+hErGxLkNk7IHPQg5IPYzIQDUDDSgPvL0BNI+o/GTNdeXjQLmh7LDTzW87/dtbFA91qNB4/WCxRWprGI8RxPyrIUgB@lists.infradead.org
X-Gm-Message-State: AB4q+uGpkvpP5Qoyzda1wNOo37Ae+usFWhk/lFp6EyQ/4cbmiok1D0vJ
	hTeIi4F2NWVK0Jk+rCoaFKAOwLohf43h+rxFIveeohE7UzarWrpvC/Ut
X-Gm-Gg: AZFdTZdQC5rU2ThB2rkDCDfB5hU1qy+kEh/hGkzEDUbCAN9Wf7Pp13G3aZuOsTyJA50
	X0lVubS+QT3X+OdJBzCLnAfxa7HMKpKlyaVd19WBGRpV37J9lOGAilHCkkuUmZVX8+VUzMcVT51
	AE+hVn9wk8aeD46BMZECpYsTALeRPJk6UqkG3zyJi7zG7r2GAXSaYprV9b+mbeU1kb+55UQU4no
	BS/n1bCkKU330b87y+JN/djrL4zLtbh5jbn8/v3GX9gfpZNBL2s1dPYdhQZsDrx2J/HKScS265O
	kbp2nZOnN6ykbNGHxF+kgDmwuAPX0y39aU9Uf0HG20KxKX8HcFJKwXafjsTyDtLTOICxEcy7Swf
	zjDURnghKhcP5y2K6/EPgOI7YdiziUidDytiFPzCHwoic6tWYwkZq72dXLs4qEBJlKvEahPzeZT
	iOP6IigcXwpIqtfTe6xhrJ/TK503FSV8dbzQwdNafih7AYms0KyE1HkNVpb5TiJ3/nlb/4nv8Zw
	4DdulO27kwM2nMEAYhjyFp/i3RyHswha1Y88Fw+7aAIWEFLUPdWr/heEnIofKOQxxhRv/XehnLS
	xQFVKa461RoB9rfURmUVgOi+0T4QtRw38gLluHecatjUCAktgaIDqmWxBgf6Uc7eEuEJcN20b3c
	x2lyOhespEiuRTf2DwrUHvz3BcTA5UM1gbZEzNdCAZwzuy2vMcuqHt9kaD3ci5csQ2a6o5X1CAD
	xLPRp7fc4ftcpeeCMsx4o0FA6JaOISua8lJRCMI3nkWvLMwS0522q6cg5PEykt41YoGHugKXv98
	RQ=
X-Received: by 2002:a05:6820:616:b0:71b:1715:7cee with SMTP id 006d021491bc7-71fefa873d8mr372842eaf.35.1797379427540;
        Tue, 15 Dec 2026 16:03:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:12 -0700
Subject: [PATCH v5 13/16] dmaengine: sun6i: keep cyclic state with the
 prepared descriptor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-13-71b695390a7b@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_160348_510034_FE93751A 
X-CRM114-Status: GOOD (  15.43  )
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

Preparing a cyclic transfer sets vchan->cyclic before the descriptor is
submitted. A finite transfer on that channel can then select package
interrupts and take the cyclic callback path instead of completing its
cookie. Merely preparing an unrelated future transfer must not change
the active transfer or the meaning of queued descriptors.

Store the flag in sun6i_desc and consult the active descriptor when
selecting interrupts, completing a transfer and terminating it. Finite
descriptors retain their zero-initialized flag. This also makes callback
retirement depend on the descriptor whose lifetime is being ended.

The shared state was identified during the H616 cyclic UART RX review.

Fixes: a90e173f3faf ("dmaengine: sun6i: Add cyclic capability")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 3d261c544284..863dbe93a211 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -191,6 +191,7 @@ struct sun6i_desc {
 	struct virt_dma_desc	vd;
 	dma_addr_t		p_lli;
 	struct sun6i_dma_lli	*v_lli;
+	bool			cyclic;
 };
 
 struct sun6i_pchan {
@@ -207,7 +208,6 @@ struct sun6i_vchan {
 	struct sun6i_pchan	*phy;
 	u8			port;
 	u8			irq_type;
-	bool			cyclic;
 	bool			paused;
 };
 
@@ -509,7 +509,7 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
 			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
 
-	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
+	vchan->irq_type = pchan->desc->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
 	irq_val &= ~((DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
@@ -626,7 +626,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			desc = pchan->desc;
 			if (vchan && desc && (status & vchan->irq_type)) {
 				spin_lock(&vchan->vc.lock);
-				if (vchan->cyclic) {
+				if (desc->cyclic) {
 					vchan_cyclic_callback(&desc->vd);
 				} else {
 					/* Completion transfers ownership to virt-dma. */
@@ -926,7 +926,7 @@ static struct dma_async_tx_descriptor *sun6i_dma_prep_dma_cyclic(
 
 	prev->p_lli_next = txd->p_lli;		/* cyclic list */
 
-	vchan->cyclic = true;
+	txd->cyclic = true;
 
 	return vchan_tx_prep(&vchan->vc, &txd->vd, flags);
 
@@ -1016,13 +1016,12 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
 		/* A cyclic callback may still hold this descriptor outside vc.lock. */
-		if (vchan->cyclic)
+		if (pchan->desc->cyclic)
 			vchan_terminate_vdesc(vd);
 		else
 			list_add_tail(&vd->node, &head);
 	}
 
-	vchan->cyclic = false;
 	vchan->paused = false;
 	/* Leave terminated cyclic descriptors for the sleepable synchronize. */
 	list_splice_tail_init(&vchan->vc.desc_allocated, &head);

-- 
2.53.0


