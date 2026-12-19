Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3903C606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 04:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cZIOvzWx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGFYuO11
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gwa8Ld1/r8+0gsj42eguoq8U2cwgtaeX2y6gRDn4dEM=; b=cZIOvzWxoj8mFg
	+2s4x0d1XKezPzEkkCDJl3mDhKkJcKzxMPi3dAf6PBS5vq2vsJLNm0vc2bVyiijxbp2WTbecGpMqc
	4EkhlJbNGbgLchDZ4ACP88kswNDOZcqz5Ecy2+WPent8iGgqzYGgjg1ZT4/V/bT8Gre5fe0CadLUN
	z+uZQmXU0lSvlOxhcI0IJKJRsU75zQxAwxscvZAVHY1baQ0sON7dNM+huh9+gD3BzIENBzUmPzzoE
	TcA5yT+SNCu8uX1aa3YKk0V5+i8xMxeScgULvc6KRL5pKN0DuhBZTYAUbBti5u0Qj2irVSPpY/vG5
	7vhYeYimvdn8zbeHgOZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xem98-000000041eq-1Dag;
	Sat, 19 Dec 2026 04:34:14 +0000
Received: from mail-oa1-x31.google.com ([2001:4860:4864:20::31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xem82-000000041HJ-3e2P
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 04:33:11 +0000
Received: by mail-oa1-x31.google.com with SMTP id 586e51a60fabf-451a49abd8aso1561178fac.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 20:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654786; x=1798259586; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gwa8Ld1/r8+0gsj42eguoq8U2cwgtaeX2y6gRDn4dEM=;
        b=UGFYuO11pvpKbEUDpTywajUXZJDD33OnhMjeiy97Gm4nvZDGghAxIF7Dzx9na9xFDU
         uOYPxYss+6rtUPC6Al36K3sHsTaM4WosGCEdYZ6XNftM0+4lK6fJJTJ2v4ypXMfYZwCc
         5ncE9cjMJr7F/tFQxTStaPOo9U36HexQFniZK+bAhHbTEJDCAMvOfSQ+oR8TvzHUJ/77
         PfBQxPAGhO2nw5sR0Sv0pgkm25YB2f8MTayuikLimmDnOKJQqmapIEJMdU3A23RE6tDI
         i8djJLbAMoLwsxVr1lFq12egzNM7Eq5ndKh52Z9Qzcey/w6UxtgP0iEabah3+X9TZP12
         wasw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654786; x=1798259586;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gwa8Ld1/r8+0gsj42eguoq8U2cwgtaeX2y6gRDn4dEM=;
        b=TL/qHqjFdlQIVboGxjfR6SGEQ02lKGAlMHnR5cdYfam9/MCvFSHpx15TD05TbNRG+D
         qzxI3d9PR91uaM9PyQ8W/yC5Nm8eJuST6+5vFi8pGgdryJclvr+vaDuH7Jcw8llSIVM7
         IhROiYLgZZAOAq1SSk3/6NcNT5h/lcWZMuqgYDxCp295WDVOWgkXBkrovPwKudxMQ5au
         Kxz8dpdQt303nA7b1pHTz2cCRffh1rlSkyT5eU0PZUtyFGzUXXyqB5E/S8ciKpO+J+6P
         vsHX5OLN8sntvH7zd+885/F5JN2IhUOhznAPLTNqM/izYS1jaUipppvNYiIpLQ6fBl0r
         xEVg==
X-Forwarded-Encrypted: i=1; AL+hErFIjp9Cc0cGFFVrgqZvsbxNDDgrNmpifMYpXQS776ADuJs4BKmA9RGLZTwWsF52zI7ye1udmVbJRZw0Lkkr0vzF@lists.infradead.org
X-Gm-Message-State: AB4q+uGuMeQyxdE2vySB/0z0B00BVM7oablllpR1Jq6nlZtxE6FuDRjm
	K4iMJn4tLMzXR25IONIr9afqX+DtciIqJHQ0x3KisS0JA65TQjg2dj0g
X-Gm-Gg: AZFdTZf9V+5IuZ3yaeXLx460DtAV4kT7llOv6J/n17TZw6wN+17ahVFTuBA/7m5GX+N
	Mn0iqQInCKwyDuVPR7eWBObtZ6mhNKgT3TG67wzkHDJnhnivtVsw2rEsE+O+2G5T2F7RD/fIYcB
	AYrriBT8eyrUAWBGCdbS7HAfAXQYfV3Gjl0gXFA1K8hxFFO8TZMOmRKCtXOzjvmlHxn5O+9FmzM
	fiv34BD06FuUT1KfftEyxWqQ11v/vMSQrNEnr0wyK2tsUDwNi+axbRuuQZIdFPx/xXooycjPUZh
	Q8vQK+/pyWJ/a6FWer9W9VR6TflwZa5KRIDS3AX7BktgGdLvCvOp+U5m5HBgAGrHG6vx1/efXLK
	tIqohU9Qi+uOB0BD+o+GJNAO7kOibqERVblmZM9AxAILi228DT1A4UfKtVJ4tqTVyWnb2OEedjo
	PiKwXdyCiEwC8seWsHsUhAifl8sZAtulnLWVpSOP22tqRfxihFQYqqcotbtOgC+Cqrxb+Mbg04m
	wCat7H6XCTEquWIZynndDlk05pCLj97A5Jp/gws8DcIM8nG87G1gyJkrfUPjJob3TSK9oO9mI28
	whT5DlwR/4LZp6Kh3GWt8R8zE9RQR6lyAeVwhVyq6ikqBtjBW+jqqt9HTcdS0SSVoF8FPXRD5qk
	hBO+CTa1t1jnpWPZx32kAN4ToyjxvPDngI5cbXfV+nBSLT+VhEikEpPtWckl7H0jp8TNcmLk+8z
	S/59QcHvzNwxz1fjRmoRlOLT7xtPIZBqbQF87o6qGZQ8zLg/NJAQ1Ago2jg/S404HpdK0Y4ggBp
	U3QXFNxWzHCbqvWKq3l1moYVA==
X-Received: by 2002:a05:6808:1a27:b0:54f:c850:fa53 with SMTP id 5614622812f47-5854195b4c0mr661658b6e.17.1797654785857;
        Fri, 18 Dec 2026 20:33:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:51 -0700
Subject: [PATCH v18 01/15] dmaengine: mediatek: report unread UART RX bytes
 before the interrupt
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-1-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Lino Sanfilippo <l.sanfilippo@kunbus.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 linux-rpi-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_203307_051869_B393B6E4 
X-CRM114-Status: GOOD (  19.73  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A UART switching from DMA to PIO can read newer FIFO bytes ahead of
older data in the APDMA ring. Until the RX interrupt runs, a status
query returns the previous transfer's residue even if the active
descriptor has already received data.

Read the hardware's valid byte count for the active RX cookie. Take
the channel lock across the cookie and residue checks so the caller
sees either the live count or the count saved when the interrupt
advanced the ring's read pointer. Keep an empty interrupt from
completing the descriptor with stale residue.

Clear the active descriptor when terminating the channel, before
freeing it, so a later status query cannot follow a stale pointer.

Fixes: 9135408c3ace ("dmaengine: mediatek: Add MediaTek UART APDMA support")
Fixes: 2537b40b0a4f ("dmaengine: mediatek: do not issue a new desc if one is still current")
Cc: Sean Wang <sean.wang@mediatek.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: dmaengine@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/mediatek/mtk-uart-apdma.c | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-uart-apdma.c b/drivers/dma/mediatek/mtk-uart-apdma.c
index bf242c4c262f..67666a067819 100644
--- a/drivers/dma/mediatek/mtk-uart-apdma.c
+++ b/drivers/dma/mediatek/mtk-uart-apdma.c
@@ -208,7 +208,7 @@ static void mtk_uart_apdma_tx_handler(struct mtk_chan *c)
 	mtk_uart_apdma_write(c, VFF_EN, VFF_EN_CLR_B);
 }
 
-static void mtk_uart_apdma_rx_handler(struct mtk_chan *c)
+static bool mtk_uart_apdma_rx_handler(struct mtk_chan *c)
 {
 	struct mtk_uart_apdma_desc *d = c->desc;
 	unsigned int len, wg, rg;
@@ -216,8 +216,9 @@ static void mtk_uart_apdma_rx_handler(struct mtk_chan *c)
 
 	mtk_uart_apdma_write(c, VFF_INT_FLAG, VFF_RX_INT_CLR_B);
 
-	if (!mtk_uart_apdma_read(c, VFF_VALID_SIZE))
-		return;
+	/* An empty interrupt must not complete with the previous residue. */
+	if (!d || !mtk_uart_apdma_read(c, VFF_VALID_SIZE))
+		return false;
 
 	mtk_uart_apdma_write(c, VFF_EN, VFF_EN_CLR_B);
 	mtk_uart_apdma_write(c, VFF_INT_EN, VFF_INT_EN_CLR_B);
@@ -236,6 +237,7 @@ static void mtk_uart_apdma_rx_handler(struct mtk_chan *c)
 
 	c->rx_status = d->avail_len - cnt;
 	mtk_uart_apdma_write(c, VFF_RPT, wg);
+	return true;
 }
 
 static void mtk_uart_apdma_chan_complete_handler(struct mtk_chan *c)
@@ -256,11 +258,13 @@ static irqreturn_t mtk_uart_apdma_irq_handler(int irq, void *dev_id)
 	unsigned long flags;
 
 	spin_lock_irqsave(&c->vc.lock, flags);
-	if (c->dir == DMA_DEV_TO_MEM)
-		mtk_uart_apdma_rx_handler(c);
-	else if (c->dir == DMA_MEM_TO_DEV)
+	if (c->dir == DMA_DEV_TO_MEM) {
+		if (mtk_uart_apdma_rx_handler(c))
+			mtk_uart_apdma_chan_complete_handler(c);
+	} else if (c->dir == DMA_MEM_TO_DEV) {
 		mtk_uart_apdma_tx_handler(c);
-	mtk_uart_apdma_chan_complete_handler(c);
+		mtk_uart_apdma_chan_complete_handler(c);
+	}
 	spin_unlock_irqrestore(&c->vc.lock, flags);
 
 	return IRQ_HANDLED;
@@ -324,13 +328,23 @@ static enum dma_status mtk_uart_apdma_tx_status(struct dma_chan *chan,
 					 struct dma_tx_state *txstate)
 {
 	struct mtk_chan *c = to_mtk_uart_apdma_chan(chan);
+	struct mtk_uart_apdma_desc *d;
 	enum dma_status ret;
 
+	guard(spinlock_irqsave)(&c->vc.lock);
 	ret = dma_cookie_status(chan, cookie, txstate);
-	if (!txstate)
+	if (!txstate || c->dir != DMA_DEV_TO_MEM)
 		return ret;
 
-	dma_set_residue(txstate, c->rx_status);
+	/* The IRQ advances RPT and saves the completed count under this lock. */
+	d = c->desc;
+	if (cookie == txstate->last) {
+		dma_set_residue(txstate, c->rx_status);
+	} else if (d && d->vd.tx.cookie == cookie) {
+		unsigned int valid = mtk_uart_apdma_read(c, VFF_VALID_SIZE);
+
+		dma_set_residue(txstate, d->avail_len - min(valid, d->avail_len));
+	}
 
 	return ret;
 }
@@ -432,6 +446,7 @@ static int mtk_uart_apdma_terminate_all(struct dma_chan *chan)
 	synchronize_irq(c->irq);
 
 	spin_lock_irqsave(&c->vc.lock, flags);
+	c->desc = NULL;
 	vchan_get_all_descriptors(&c->vc, &head);
 	spin_unlock_irqrestore(&c->vc.lock, flags);
 

-- 
2.53.0


