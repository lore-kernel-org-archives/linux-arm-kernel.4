Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119B0606A696
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X988ztAJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HPq1W+HO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SArbwS8Zn5oDKh44003LHbGMffAJYbncHQJiDJOuMXc=; b=X988ztAJWBAb+s
	5AJA2k6kbzwCoFKg+k7BbKTA46g62x4bmggfVCHaieIY/VFShC+AvKp2WT7FDDAoTJu9qt8T7BwWJ
	lNd2K3EYbGopfEa2P5Ek4znDyfBSG/cMlBLWOkBUWlgF/7j6jQ3PLsqIs4peSGLRgMYEB3x+XnQzb
	Lf1HQ0ZYG9R/BtzCXTRZ8PuEPs+wW+e6mnvkQIisV+uwTNe+oHQICvF/si/B1tD9SXaUwgocw0Jqf
	9RrFr5Qxwict0HbtYz2w3QnZhBp+0mo+n+mbqdA7Q92gOui31ONRhHYLnOjOOqzPaccjhHlL+lUka
	u2uCZuItszZpgGwmB+gQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax0i-00000009ND1-0G5q;
	Tue, 08 Dec 2026 15:21:44 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax0d-00000009N93-31lS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:21:40 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so3419168b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743299; x=1797348099; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SArbwS8Zn5oDKh44003LHbGMffAJYbncHQJiDJOuMXc=;
        b=HPq1W+HOmyyvBsGVuquMEI3/AijNkEiS32hEycNtA2bhZH4rRXCfhS1TUNGd52mG7/
         Wx0McLxDB6d0S//6wQ8I/lh8nVVN9HbTXs7Gx1iBWMoC0agzK08RMVN11aQXV1328laL
         9AJxYPV4lgwGAPVvu6srMLTY51OGkbrXJAJ0KR02xZJUt3WK4TJS07d02c/tpWSLsQvB
         z+4uaQseCL169GwvySum7MyfUWnSdsdyUDA55XYhhL+UdwMlaYQtIraIQWTIFeZLGP8T
         gRCTkyyHtCnGy13nRdC02jMurCCGeLjitDGkLV5o8NzZTHkj66FSDBCa6IvSMstiuK+E
         DOJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743299; x=1797348099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SArbwS8Zn5oDKh44003LHbGMffAJYbncHQJiDJOuMXc=;
        b=J3udL5/nIpqcfTi7+hUJKXWldS4SYugMexBHG6k+igzeiho++pqM6blz2VHGgFFn8r
         lRmrqTgOhb9nD+NLCXLHKtZWh4r05IiZA71CVLN19BN9Or6ae1Gb7NYhOhvry9cTHBz4
         kO6Ck7AHyNvHqb9IM3LMSVq0c9miG2IZtOEmxJTZpqS7JlgTWnysvqMXk8Ti+rrcLSWY
         XK5+VXPKpgaA6jTvIhRveCbXEcZPfzwS9km2BS8lYwkX+AwQ3wKM10HdblFfSeW1HPhb
         GOgzSurNN01H3d1Q0Es7R/Z3zZ0XxpDKsOnhW/JNhnzdnbT5twwS8t1AATd7cNu6ji+1
         3//w==
X-Forwarded-Encrypted: i=1; AL+hErEVhPXGqmMTKDxLKVioWP3X8BsNGONml1WK0fVy9MIaR0DPjGTfWHhk514H0+HO3KnrIUpTPD0I8oA62zwzPQzF@lists.infradead.org
X-Gm-Message-State: AB4q+uFBA6gUk+YMgaF756f9Ya2sscxj4s5kQeBCwJwBmk6oCWPOVSq/
	AaD8VuXbvE3KQapEmOgswIPS1NoNsihTVFnmrmRlx02fdasDf2cUaCUY
X-Gm-Gg: AZFdTZdzKjFquC+RS+WmCV6kEaCZNh1JZMjlqXvxF2uQtvSLVy6I5KpoW+XEHIPn6Pu
	Lh4gSJSuiT9ApPS1oN8trzPUAyzDlXCh88vRe2By/K+MtfkvEHhE50WxFkwMrtmnhgODoApnMZV
	cPG63t8fQTiBJaDmOPnfOWGcBPrHNnRsOgnccYfhu4tcyFxyyb2z2hXANYQc2d86EJKGRviU/vF
	qGFm64+FxjqoBzBtlvD/PjASO0kzlgv1ofYsMcqPpxpt/ztC0mqySHZfvWNCt/NLyuscLdUgExJ
	Nw6oJQa0ZkjO3WxexIY6BL0KLsGPbafsapUPCeJx6NbgkIrta5NNUkHbRjaMHNfbjVQ+NgJvJNw
	wvrP4u//Kzyg5t1JCbrZibroKgI8jfcPmGr2bTQnySg+M4jiHgNjxb4/AztaG8BxHbGalHHhAxb
	q9ldNq5J77DwTYieo+H0Ny65V9vnmZazYvoKk4U7g2z+5ot0Oqgz4X/8a0WJWUGMG4K3eLKtJop
	gPE73MIrpfwjfGRdGNwzmKhRZ29CU6NOzfZHAsdnaWTxT9w6XZHaELntuili3C61SmkBIh2Se6u
	/SM6ljZLDrB5+BXg3sgPJIsNT72X6JI=
X-Received: by 2002:a17:90b:1652:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b5e05531d2mr13464832a91.6.1796743297850;
        Tue, 08 Dec 2026 07:21:37 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:37 -0800 (PST)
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
Subject: [PATCH v5 05/30] dmaengine: at_xdmac: move irq bottom half to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:22 -0800
Message-ID: <4470920b923f3379ac1e2aa64107dfeea713ec6f.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_072139_762374_89D0A7C5 
X-CRM114-Status: GOOD (  15.07  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
index d40a8b40dddc3..bc36d98df2e86 100644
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


