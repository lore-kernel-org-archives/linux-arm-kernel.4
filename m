Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C124606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kAeNO5uc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUMfoGT4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gNpkYJkZTPQZggtqiwpGRGg1uzVN/U2KlOWXFnkFyP0=; b=kAeNO5ucDcZ3MA
	nTwvVlzDQrmtgqZVEaSvdEEnzyXZLxh4c/sFRy9yFzSoRr1py4Fwiv+gxyr2xfAcSILAXvDdoYj8c
	/eA8rLd2xyfXBfCtGyDBv5BeX5iK/ZIbI+bBpwIT8aa+kmscsYx00XhSWipbFZ9WYc53ZRpaqo8vR
	ryPMR5k9R9lkE13xdYtL44jzDTkTQNU62MZE4m7ZUSqYou9mVQjsKV4SKvYUkkxHGE25SOSeQWFma
	4wHapqvfWVnzhZFB6xL+7w0BKl4BYqCo+MH8cB5FMTixWqjkhccq/uqrkeFRw+vQg+tu6phHmcTjj
	Pohs2Xr3iBPJHoBZsBFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax0s-00000009NJT-0l6G;
	Tue, 08 Dec 2026 15:21:54 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax0o-00000009NGH-21r6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:21:52 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso745102a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 07:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743310; x=1797348110; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gNpkYJkZTPQZggtqiwpGRGg1uzVN/U2KlOWXFnkFyP0=;
        b=GUMfoGT4AaLeFHbW8Y6etqsPzBvPBqEYCznwo6N/PaYf4titcEEbRDfdSGH2c2U/xX
         h7AUINneY+EiBCkXdAyCLx/Mg4+OXRImD8sn3rcLfYOLBNNFK16xAFSW4CaWMo2zh7D1
         HzlKsMxzyeHwFoOqlSZ/Y8oXrpFblbnaetwDn+O3+US+NjQz67bi9+kO6/4OHCG4+XIy
         2IHRifpreEeE+LMrH2fhWSIYW4forGPUEUgeusdu1wY8e3dQAFdGYpLVZKTPMVSm0LnV
         8K/hZkLSzU0LlbYkdIwnZ2Ip4uTh4tc0OvjV0BJ5dzj5dguB19blT5SWF3RrPO8mUSEc
         /pbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743310; x=1797348110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gNpkYJkZTPQZggtqiwpGRGg1uzVN/U2KlOWXFnkFyP0=;
        b=SiNr8nSuALA/buRFCOrVgI96MzPD2ax5d4FNCoiCOj7Ws6xRAF+CdAJYmPJumMziLA
         KhyDYnv6A0vI5I/dgArefMwRt+D8og4FQEn9Ibnw7ltL/sCoHhHjn2DhZMYiKKKHhrCP
         Ln9f5xRtWwtK3pBvCO+x9kcatEAzTLASDkkNjsvOkJczeB9LKVF3QYMkl+MIISqE3MkS
         IgZRWGgmcVq2FPY2VUA0sZogErKY+WWoEpB3MRjf+dFLcgZkNxj6D/aUdTU4twOiJigJ
         n68tuHd/HKsS43tpyG8aD7UOKlGNW1clmzr3J0xbxrm1f2sOh5Bv18xxSPYxWyuuehw+
         aD1A==
X-Forwarded-Encrypted: i=1; AL+hErFxU4LlXmHeVWzz+n3nEp3Fe0raTkllL82j0Ls98OKBe0Ct4lUpK0376Zq+BJe7Dk6kHwSLRtit0hI7NQun44g9@lists.infradead.org
X-Gm-Message-State: AB4q+uFtiy8mLnNHVUmyVx67SLMR6h7SFN8Z4ZlPbMZcB+UtpL1eHBJz
	WZGPAUoIsO7rXCwPxpwMKEtyWjrZZLG57AeG5plPXzHf4Fe0zFWBoUbB
X-Gm-Gg: AZFdTZckoHtlxmVw4AUolufQBj1YeoaAv/2DTmcz9wdj2Wl0ARAeO/BOMDs2GIfGJfo
	Ejsftm2GltIAwG4hTQEqsJewuEIxbm+d3gj84kYENqLFymX3PwBhqjhh2umPbCqPq7o1O01UMhd
	QiDTqKR7yt2vW9Y54X6qjq+eY0mKD+6OwToDCKiETzLTV2jo16HT1hbbQgIYWjUVOPemJ7YWPFc
	zg7NHYUNigvQwER7y9+EQ22p3JFmIz0P/MgnLNvPvkXDkB/xvgoxtwgi12QOn789Gt35xZSBgUc
	nu3GC/kjDTqju8YOWZfcUCvs4pWyBtjS9+HJHpseyYbLseBGgUY6pTd0yMKal53q7mrRk3ArRj/
	nXjMJCH/QM10NBVpaAd29P591vFziBDuwIGGdL1OaQ/C5h+S8vn0F6s+r5LUePgpW1SCeFIXgFj
	xiFxMb+/3uIOYlGz6ullvK8Sqeh8uXfFZ77cL41QQXUjaPhOct08jBaIzTy07C9sWI0tlphBh56
	84mLWZs4RalPrHRZ7Tgzd8RuvmE9ai3qA632mUK3RtXV5+lxyaBoRBxZ5UdtDuwqV44w4bQ7dtR
	/pvf/D03BDgwqBI3QmIDN5X4pZA60SBJhZW8LJqRZo+967xsi2YLyw==
X-Received: by 2002:a17:90b:28cb:b0:3b5:f366:ad72 with SMTP id 98e67ed59e1d1-3b5f366c518mr10832825a91.6.1796743309548;
        Tue, 08 Dec 2026 07:21:49 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:49 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 09/30] dmaengine: imx-dma: flip per-chan tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:26 -0800
Message-ID: <763838c7a347989abac3c47358b5ec3050d470c5.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_072150_562900_AAB515C0 
X-CRM114-Status: GOOD (  14.01  )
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
 drivers/dma/imx-dma.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/dma/imx-dma.c b/drivers/dma/imx-dma.c
index 81c6276436f81..308fe407fe161 100644
--- a/drivers/dma/imx-dma.c
+++ b/drivers/dma/imx-dma.c
@@ -145,7 +145,6 @@ struct imxdma_channel {
 	struct imxdma_engine		*imxdma;
 	unsigned int			channel;
 
-	struct tasklet_struct		dma_tasklet;
 	struct list_head		ld_free;
 	struct list_head		ld_queue;
 	struct list_head		ld_active;
@@ -344,8 +343,8 @@ static void imxdma_watchdog(struct timer_list *t)
 
 	imx_dmav1_writel(imxdma, 0, DMA_CCR(channel));
 
-	/* Tasklet watchdog error handler */
-	tasklet_schedule(&imxdmac->dma_tasklet);
+	/* BH watchdog error handler */
+	dmaengine_schedule_bh(&imxdmac->chan);
 	dev_dbg(imxdma->dev, "channel %d: watchdog timeout!\n",
 		imxdmac->channel);
 }
@@ -390,8 +389,8 @@ static irqreturn_t imxdma_err_handler(int irq, void *dev_id)
 			imx_dmav1_writel(imxdma, 1 << i, DMA_DBOSR);
 			errcode |= IMX_DMA_ERR_BUFFER;
 		}
-		/* Tasklet error handler */
-		tasklet_schedule(&imxdma->channel[i].dma_tasklet);
+		/* BH error handler */
+		dmaengine_schedule_bh(&imxdma->channel[i].chan);
 
 		dev_warn(imxdma->dev,
 			 "DMA timeout on channel %d -%s%s%s%s\n", i,
@@ -448,8 +447,8 @@ static void dma_irq_handle_channel(struct imxdma_channel *imxdmac)
 			imx_dmav1_writel(imxdma, tmp, DMA_CCR(chno));
 
 			if (imxdma_chan_is_doing_cyclic(imxdmac))
-				/* Tasklet progression */
-				tasklet_schedule(&imxdmac->dma_tasklet);
+				/* BH progression */
+				dmaengine_schedule_bh(&imxdmac->chan);
 
 			return;
 		}
@@ -462,8 +461,8 @@ static void dma_irq_handle_channel(struct imxdma_channel *imxdmac)
 
 out:
 	imx_dmav1_writel(imxdma, 0, DMA_CCR(chno));
-	/* Tasklet irq */
-	tasklet_schedule(&imxdmac->dma_tasklet);
+	/* Schedule the IRQ BH */
+	dmaengine_schedule_bh(&imxdmac->chan);
 }
 
 static irqreturn_t dma_irq_handler(int irq, void *dev_id)
@@ -592,9 +591,10 @@ static int imxdma_xfer_desc(struct imxdma_desc *d)
 	return 0;
 }
 
-static void imxdma_tasklet(struct tasklet_struct *t)
+static void imxdma_tasklet(struct dma_chan *chan)
 {
-	struct imxdma_channel *imxdmac = from_tasklet(imxdmac, t, dma_tasklet);
+	struct imxdma_channel *imxdmac = container_of(chan, struct imxdma_channel,
+						      chan);
 	struct imxdma_engine *imxdma = imxdmac->imxdma;
 	struct imxdma_desc *desc, *next_desc;
 	unsigned long flags;
@@ -1142,7 +1142,7 @@ static int __init imxdma_probe(struct platform_device *pdev)
 		INIT_LIST_HEAD(&imxdmac->ld_free);
 		INIT_LIST_HEAD(&imxdmac->ld_active);
 
-		tasklet_setup(&imxdmac->dma_tasklet, imxdma_tasklet);
+		dmaengine_init_bh(&imxdmac->chan, imxdma_tasklet);
 		imxdmac->chan.device = &imxdma->dma_device;
 		dma_cookie_init(&imxdmac->chan);
 		imxdmac->channel = i;
@@ -1211,7 +1211,7 @@ static void imxdma_free_irq(struct platform_device *pdev, struct imxdma_engine *
 		if (!is_imx1_dma(imxdma))
 			disable_irq(imxdmac->irq);
 
-		tasklet_kill(&imxdmac->dma_tasklet);
+		dmaengine_kill_bh(&imxdmac->chan);
 	}
 }
 
-- 
2.43.0


