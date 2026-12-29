Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CB1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 15:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QbQInPBb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GmlmbNN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KY5V4aGoT3XKWU9v6PWbEd3qINYhab6KWcWCHkLNqts=; b=QbQInPBbNyEsF9
	EIdcGBfHNJEZVWssNKMLIhpgG9gAlptdcFD04BIJ/4OD6tuZxelAz5VJrbV8StCpGhmiOYfcUhYLq
	SBukjSvs9S17WF9kL4PSALKnFmkCjmnpKwRVlzeVSjd3bMHO0b8SBcxM0/1D8gqZxvRgpcnnN2D0C
	F/N2+aX7zH3XCb6pQC9UQdmNtUrk4jqQ4HWhD5zKJlVbgal0lJmUNe5KF0KOIwLXKaMi4N1eXiQ4f
	W14+VdeF4agP1d1rtylooVkWtvSW6iqwU1wOXiu6soWU92BW/0yrFNUl+zKq/LGWQRw/vSCWKeGTw
	7Rb3m+UnaNNoF4TZ/7HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYlu-0000000477L-0ohM;
	Tue, 29 Dec 2026 15:05:54 +0000
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYlX-000000046xx-2Q1L
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 15:05:37 +0000
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-ce4b5e2cc88so25910a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556731; x=1799161531; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KY5V4aGoT3XKWU9v6PWbEd3qINYhab6KWcWCHkLNqts=;
        b=0GmlmbNNsItfstbkDyf3wft1nUST//BYDRJRxxvNgD6gJYvDCHv0IeDIWekV/U5WYb
         DWb5OWRBA5IUXGrXBVS5u/RwP5lrQm1L75RypFDBASnvq2WAHbLehWMCVblslighBHgJ
         a7vHLHQbyeOIE5xaMtRqlQM7ORN3hkc2CbeTkFmpJg3KeHYHmSVpzFDKMGboXfLTsc2h
         Gj/UQ3ziFzv/e/gzjEKltEdSKEc+FsQ9PWsKCpRGwd9A1zi0t7nQPgUYSPcwljx1uqs5
         +qabPUPf1ik0oik2V6HuMqfmCQJPFgsDBD3qAPAedVPWxsSqtePErcr/suXHBalyYPYi
         Ox7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556731; x=1799161531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KY5V4aGoT3XKWU9v6PWbEd3qINYhab6KWcWCHkLNqts=;
        b=yNhTgcBZPI1/rIYdDSh/HETQm1KwicR2XxB9+SDknTxn4tD/ZzfT7YDoaYJUEW537s
         v7Hgf1m8dkz0s4iYqHnkLcxf6vifDYhxZqzR5C1LnYAp+sbH/haoJkS/QtogxWRjp0YG
         zoXn3CuJSKj/RA5bPA9vvrzhskOz/VjmPoe+XZprZ/GlqiQ7HBN3QK100mAbvJsv5vxl
         R31DLav7WqOPhKd0VzJwPy3reLr8RbG54nNzznwTVscTiiqv/nujieWgT8ya31Bg9Vag
         q1nPWCT0JeV/2NCOPMvNoRkeivYjVcIHHAtJ0xPF13kn0QelOQvfoYXSpdBoGMnWg+4G
         sA7Q==
X-Forwarded-Encrypted: i=1; AL+hErFaWtfUtG6zKLZZJGfFwVLj2nz/uwq21MXoTzCvvTsuRq2sh8iJ7HBpugVFSl5udLj0psV6as9XFFQ8B7Wg63nd@lists.infradead.org
X-Gm-Message-State: AB4q+uHODxNIpjyGTWNzmAm136qkuyyRJ8YkfExDOkljaDHF9BHvtBZa
	zkKB8t9y6wQKeXcn7QSBaBQeiNIgYi/7ln8jp4+GhmbU0BJ7m+iUyhum
X-Gm-Gg: AZFdTZe0ckmLJNU58T77YcvJSfskM3E5e5cy26/sXNVl6idclvUUNnFzaKRntRyviEz
	7TGMSVU7sbecyTlzzFdU+8ZBZqOEpmKMd3b2IZuGljKEw8qoW7/VsOAn8HWD/pX3mFqnK7eFsOs
	eYwFl/aXcryPSoiPaeu/tme17bbPRFmK63JILZFNRTGnOAqLJrPI78Hr4h/12Vlr+eaVI4KihO0
	Ybq9DP15nSGjZDsVXOcnAOOWY2FgNC++H0y9VmrUEyQQtb3t2T9ja04/audrDkxyWHgloFR1PQu
	x1/XqmsgB8c/kDafWC2sa1bw0oo+nVX5YT8pmE0FRofK0qB9sAh5pGdujqpnjvK1UVOJtG7mtMH
	nqrB56x81p+Qg+tPm3ke2cXt0kZ1+Uz3gizBMZ1K97gZc82d9JC3PJUv8GC0gcYHkc3tLnrdg2m
	6cutk1o5QIIm5TUCWZ4nGaarrLfxbnUvtNdvFKaRLHw1tR0DuX8mEYaI+2EHtKskOtful5YWl5y
	iwkB09zQECI+Q5LQ7jTBqzmHghPwefWn8SSDiXuDb14Zy7wp02KaF5bQoaabF2hgwZhqfmXy5gk
	za4bqYq2TbvwokZ6gv5kx4WxATTfZ+EyosuXYlgAW0oArNwnbrI=
X-Received: by 2002:a17:90b:28c6:b0:3bb:97b9:9834 with SMTP id 98e67ed59e1d1-3bbbb44362amr11047995a91.7.1798556730544;
        Tue, 29 Dec 2026 07:05:30 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:30 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ludovic Desroches <ludovic.desroches@microchip.com>,
	Frank Li <Frank.Li@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 05/29] dmaengine: at_xdmac: move irq bottom half to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:37 -0800
Message-ID: <c6268e796f7f9db36318c964adec623d9084b4f2.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_070531_643433_0106FFF0 
X-CRM114-Status: GOOD (  15.37  )
X-Spam-Score: -2.1 (--)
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/at_xdmac.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/at_xdmac.c b/drivers/dma/at_xdmac.c
index 3e83883cc17de..8d742101586f9 100644
--- a/drivers/dma/at_xdmac.c
+++ b/drivers/dma/at_xdmac.c
@@ -228,7 +228,6 @@ struct at_xdmac_chan {
 	u32				save_cndc;
 	u32				irq_status;
 	unsigned long			status;
-	struct tasklet_struct		tasklet;
 	struct dma_slave_config		sconfig;
 
 	spinlock_t			lock;
@@ -1754,9 +1753,9 @@ static void at_xdmac_handle_error(struct at_xdmac_chan *atchan)
 	/* Then continue with usual descriptor management */
 }
 
-static void at_xdmac_tasklet(struct tasklet_struct *t)
+static void at_xdmac_tasklet(struct dma_chan *chan)
 {
-	struct at_xdmac_chan	*atchan = from_tasklet(atchan, t, tasklet);
+	struct at_xdmac_chan	*atchan = to_at_xdmac_chan(chan);
 	struct at_xdmac		*atxdmac = to_at_xdmac(atchan->chan.device);
 	struct at_xdmac_desc	*desc;
 	struct dma_async_tx_descriptor *txd;
@@ -1860,7 +1859,7 @@ static irqreturn_t at_xdmac_interrupt(int irq, void *dev_id)
 			if (atchan->irq_status & (AT_XDMAC_CIS_RBEIS | AT_XDMAC_CIS_WBEIS))
 				at_xdmac_write(atxdmac, AT_XDMAC_GD, atchan->mask);
 
-			tasklet_schedule(&atchan->tasklet);
+			dmaengine_schedule_bh(&atchan->chan);
 			ret = IRQ_HANDLED;
 		}
 
@@ -2312,7 +2311,7 @@ static int at_xdmac_probe(struct platform_device *pdev)
 		return PTR_ERR(atxdmac->clk);
 	}
 
-	/* Do not use dev res to prevent races with tasklet */
+	/* Do not use devm resources to prevent races with the BH worker */
 	ret = request_irq(atxdmac->irq, at_xdmac_interrupt, 0, "at_xdmac", atxdmac);
 	if (ret) {
 		dev_err(&pdev->dev, "can't request irq\n");
@@ -2392,7 +2391,7 @@ static int at_xdmac_probe(struct platform_device *pdev)
 		spin_lock_init(&atchan->lock);
 		INIT_LIST_HEAD(&atchan->xfers_list);
 		INIT_LIST_HEAD(&atchan->free_descs_list);
-		tasklet_setup(&atchan->tasklet, at_xdmac_tasklet);
+		dmaengine_init_bh(&atchan->chan, at_xdmac_tasklet);
 
 		/* Clear pending interrupts. */
 		while (at_xdmac_chan_read(atchan, AT_XDMAC_CIS))
@@ -2453,7 +2452,7 @@ static void at_xdmac_remove(struct platform_device *pdev)
 	for (i = 0; i < atxdmac->dma.chancnt; i++) {
 		struct at_xdmac_chan *atchan = &atxdmac->chan[i];
 
-		tasklet_kill(&atchan->tasklet);
+		dmaengine_kill_bh(&atchan->chan);
 		at_xdmac_free_chan_resources(&atchan->chan);
 	}
 }
-- 
2.43.0


