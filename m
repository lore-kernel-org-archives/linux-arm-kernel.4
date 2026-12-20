Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC04606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S7snhREz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FOpOtq44
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R7HdXh4zBHO+SEM+Rsnvh+NsR9NUTTOv8KuPdfOmp6E=; b=S7snhREzBQeX8v
	G4yP8MK+P9mN+CJ6zbs44rlhD/fY3mXHgcTKbWKngzsfSeF6W/Apya4/mnKpQjG39Y9NwEYa3DWcc
	zBU4Qtn/hU/JJpTMbgRIBQ9CCOCuPE31qg2e5/K2TjOiDdQwUjB2wN956eeQwR8JgihuO8Mh9TAbt
	YXh3JTr4K0T/Wx16L/fCmE+89FQqfOS2Kv7A1PMMZ3npAPbWq7YiGGMpQnxj8nNyq2Hhro7+WIN0k
	4tl9wnyiMuLhFKPJU3lGhBmU0nqa64P6CZ3spF2xI4j3xv1P1Lv9NAxfwJ8lKYeYRPc8HhPDAp6lS
	xCcBkuMp/Fo01zGnU7BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5if-00000005YH7-2k33;
	Sun, 20 Dec 2026 01:28:13 +0000
Received: from mail-oo1-xc35.google.com ([2607:f8b0:4864:20::c35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5he-00000005XZH-21fp
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:27:11 +0000
Received: by mail-oo1-xc35.google.com with SMTP id 006d021491bc7-7324cbf47c8so63199eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730029; x=1798334829; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R7HdXh4zBHO+SEM+Rsnvh+NsR9NUTTOv8KuPdfOmp6E=;
        b=FOpOtq44LUW4Fb8e325E/YZTz6C7fY9xA80sJC69jyxV9v1AQ3+wtIMf6JTnjth+Hn
         K4LwJKf5Ii7uNXwO4jilTC2G3Aoi/Qfl2aRR3Wp8rlykxPRs5g6SAr5bvFxHGOyilscP
         FXAvbrW7rxhQ6SZ4cXiOKC5jdxZvWnZte3dnaSI6y+bpuv72Kv0fcW9BHcH3MDd3ANR/
         up/swM+y56AN1Bc3mwDKOxfcKGMuyA/61wnsV4Kqsn73+CZL3ZhX56Xhd8fSTsRg3byc
         IRS0JEQUs+m5PPyp2l7WsZeozOzH/iAcmGkKzw5FSAkLB1jcQ/JfThA2q+LTQyrDd9yj
         QpQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730029; x=1798334829;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7HdXh4zBHO+SEM+Rsnvh+NsR9NUTTOv8KuPdfOmp6E=;
        b=buEGvb5En1KhU97mxaJH269bGecV+fwOGQsPhzZi3O9x/vsYoULyLfwLMBrV5AgfpM
         WnuhRlKtjoQMHY+8UnhwOO4W5K9UA1/dSdVUY34cbfNMTpjjnyGxNBeezCfT0d3YhvHI
         FEn1OA4hqf8HbpwjlmXmBw10KgYOtiwoxervYDqk8sQihY+hOyosL72Xcv4L3Lq4mXNK
         0JwGWLxwpTqflkAq2c0YXI+oyh8pRue+pB00G23MziTdvXsxQIS4VhflNqGRpDTqvUgC
         dvkZzeG3eJh4Zhj+8oONYmUpgjwn16QzwvYOuBP4E0cArrL0UJrarwuaBbJJvSNAOFp/
         Q/hw==
X-Forwarded-Encrypted: i=1; AL+hErEPm50+SOrLDW2EWCmpSfTrg2H7Xxr4LTtebrhaC4EMqsONmdoXzNM7nHjvuCEw51rF45zrhwYX6+EXmXjkvyWy@lists.infradead.org
X-Gm-Message-State: AB4q+uFWxeCKHqo5tA6V9qXCluVS7XCw1poTB3qgl5CdOZn+xlSQ9m9D
	ZW9Z5XgHyZ9VOl0Sp75bms6tDrBrGfONB4ITt4NpabRtlL8fMGHTPsb0k331ZTFYyy4=
X-Gm-Gg: AZFdTZcUvsng8SPBSOOwUU2qRJPb5uVfa/7Tt5JVlxasDH8Di7jvr21vq+Y483EX3nC
	4VdBSSWNdVZAIWLhbkJtL/vKu5LXLO0lWd0EeZWCNEPB1QTTn3Z9nATbvlBx+kScxnnkjtPdpKA
	Ol72iyMSLlmSPwadwixg/B4D47ELfj65wbtIz02SIKT6iuK0TwQFrDB08lDNoRGW5vON2htq6Fw
	Wq/TFfl8i0Km1IBoDNku6Ay0JmvZgaSHfovVrdU5Q4NWGbWhIjvA1S665ra3l5C4KjAgXsXsLpS
	0oSOcthuSlKguRLCr2l1WTVPUpEH1AxQpRPsdhYih3J4QCSUysDk/XKqqeKCip2wgoqecS2q2+n
	JaTiChDp6Mdh39q/Ey5m8IWb7gVXY0RRXyzk5p5ISBgrJxQcyAYWGx2V+d+bqWXXhnp7qAx87Xr
	8aorel4Hmrih6fWBp12RfjxKFRPU+4lnBFTocj1XlUVEKHiKoYD73FBRC7Xb+L1yDlaDKGrli6G
	tC5Zn6z8/CXuU7RfX0KdeGL2XDbM7VcyACyeax7cGmVA4uEg+uDjjAWdyUIGV/rC0vBhhYkgyoi
	AyxECuZFolP9MojfaKEZd1QWo0fA9Sx+q3lMeKrW9JMTldIZwAqm9AOCE/O2qS3BU6vh/JRgrhh
	ay5SqjJK5CT9K5h75Q4iFIFPE/IBXcaDHku64/Tyg16yGierpjJkvS/T+GfQ6V27vBTe/qBQQbl
	PlakWIswVMF1lNf6DZo/dqL6iu2PzB2+UlWPUS3JVvSIMojCebYRcPGcKDlikFHnA+vC3lHLRE+
	eo/
X-Received: by 2002:a05:6820:a283:10b0:726:ee7:7f33 with SMTP id 006d021491bc7-72ec7f9bee4mr1564222eaf.43.1797730029407;
        Sat, 19 Dec 2026 17:27:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:22 -0700
Subject: [PATCH v6 13/16] dmaengine: sun6i: keep cyclic state with the
 prepared descriptor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-13-46216713522a@gmail.com>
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
X-CRM114-CacheID: sfid-20261219_172710_671136_9F283DF4 
X-CRM114-Status: GOOD (  14.81  )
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
index 818f2fb0f260..2f2e80c9f695 100644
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
 
@@ -515,7 +515,7 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 			     (DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
 			     (irq_offset * DMA_IRQ_CHAN_WIDTH));
 
-	vchan->irq_type = vchan->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
+	vchan->irq_type = pchan->desc->cyclic ? DMA_IRQ_PKG : DMA_IRQ_QUEUE;
 
 	irq_val = sun6i_read_irq_en(sdev, irq_reg);
 	irq_val &= ~((DMA_IRQ_HALF | DMA_IRQ_PKG | DMA_IRQ_QUEUE) <<
@@ -633,7 +633,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			desc = pchan->desc;
 			if (vchan && desc && (status & vchan->irq_type)) {
 				spin_lock(&vchan->vc.lock);
-				if (vchan->cyclic) {
+				if (desc->cyclic) {
 					vchan_cyclic_callback(&desc->vd);
 				} else {
 					/* Completion transfers ownership to virt-dma. */
@@ -933,7 +933,7 @@ static struct dma_async_tx_descriptor *sun6i_dma_prep_dma_cyclic(
 
 	prev->p_lli_next = txd->p_lli;		/* cyclic list */
 
-	vchan->cyclic = true;
+	txd->cyclic = true;
 
 	return vchan_tx_prep(&vchan->vc, &txd->vd, flags);
 
@@ -1023,13 +1023,12 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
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


