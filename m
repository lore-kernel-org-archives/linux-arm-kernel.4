Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C98E606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 15:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JZ6VJ+og;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rq0gBBP7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vrjKfE3Y5wpVTnWV5Tsf+Lohx/EKwlCEfXWt/22DBHQ=; b=JZ6VJ+ogBnAs9T
	AKkp+7mQFzvscS1cdtrkNhTujrjSvXgabyehSHpOFFaYYw8Q7ZpVCgAhLJ8qnWUryYoJYnjfkPV+P
	qM3vpqsoil7gtHz35Fy5QqDle04fAqcurwWzmWT/jGcUxD0DrclSsXGd0ExS2oF/spDKcaAWQylEV
	KdorcN9zknRfef7sqdnF55+QA3mmxuhYgNmkGovsTp/mhM2o9EvIjAgBxQPPhhygiHomNpg08ihYC
	bNDOpMIbC5XMQQyHemgQCDw/YpGYmGMOryS9oyidmRofE2fjrpy+Apxn2YTPUIiDlpFRjtjzFxjta
	T5iOzSi81IUXwGGM/Prw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYlv-0000000477p-1Bq8;
	Tue, 29 Dec 2026 15:05:55 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYlh-00000004746-1PHQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 15:05:46 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so3035991a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556741; x=1799161541; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrjKfE3Y5wpVTnWV5Tsf+Lohx/EKwlCEfXWt/22DBHQ=;
        b=Rq0gBBP7V+FIxhoQ/zQ7seP0Crl1ifPxANzPQltCTwyuEGeg0+2TEhvKo5c9XDG6Mu
         qcD9PMr/XR0WNZDV8JQiF9vK2u/dLFOUaj6/BCL0tz9XSvMx3uQDusOn6lIXz34uuLzF
         bDLZmHQ7q8pKg1k9qkNoIEuG1e+vzazbdmHkABcUMrWZv/f3Gdbuw/Z5oFV+JiMbgvdV
         mMZeqVdEgygbO4Ipa9hvKDre0GBEJjaiN/DfNgBY8TtXY5UZugddhCX899QB22cUHe+R
         Al8Yy0E2NgeyiFQBmfeoaGh4tnVuRoAibz7Rw1rm+++2KvTqKcSVKqedJWI0Y5UD26od
         NF6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556741; x=1799161541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrjKfE3Y5wpVTnWV5Tsf+Lohx/EKwlCEfXWt/22DBHQ=;
        b=obgIrCNclhZdan2M3IpO/7HzBsWGlX9GND48KiQ/NELqrvDqvcJWefB3/GVYlbDLag
         OEIeTwJw1ZRQKoVFsQ/d945bBIuSYdjRBtik2Kebl2uHqZUiht/03SloUUMaxIvURYff
         xWcXNCdgX2QW9DAm3TDvbWk1I47ZFUqrAbNP6KxxXLHd8ceHAmDj3KLvlQOwD9mFLY0/
         8u3D32pCyN5jCU98pB9MjShU+ycVPMrL58PWoDdEN1t/O2LAXxTxhXAmntY2+vwMCY9f
         5ZQ3UxxGeF1KWpIuBw+ZZkWrmz69+VvJU8T39/taEf5tBKZrIhnwUCzbbeGCClcQilsc
         2fZQ==
X-Forwarded-Encrypted: i=1; AL+hErGe9OAkfQn5yy8SB5yot4MR7Fggy8cRSagJKY1hZ8zidXbpCcuhyPcQzWZqZSQvoXyQ/GB3j9mNBFYxw1sisJvR@lists.infradead.org
X-Gm-Message-State: AB4q+uGzKe214U9YoRb/velAxdrlHcjvpTmGd3UokYTx51Oq+9sVK+pO
	btlme6UWANGJmlYJFdOQzK+vl5eLui3MT2CpQhHB8iePozs02gs60Jtl
X-Gm-Gg: AZFdTZcWUJDnNwOMhQEPjvoB6mxLfCUVvjHHtR6R1otj74w2ODE/jSEXt+sO9YegktK
	43jXRuOhE/cdj14CvvE0IFosj73wIBe1vfbrDUpYUbXjS5tdJdCvqxBm4Bg0jw90VEz8vhNcAHc
	fTthLT8DIB9rCk2UBP+dCocwJlbhdan7KsbI/C0iQ5hVsAXtWsrAqE41BLnVVkUAN7uA9+Co9BX
	+toN8WseqHA1hTP4n8Pt0sEh3vro0eznWY3WyXVlprZkaUShkVopGY+pdjomLjvEYTUHyvIaB8F
	b0wWDO3RyhLIsugyfDdcgaNRwtwVzaaNIODV2Jc82T07xrR6eyDBsjtrVbb/SqNLBN9DSsE3a5U
	chDEqLJXokY8cWirdFrPVLaX1RFPouE+5YyxzphSd26CLdDrBfuagBTPQ5MG3p3q7mFP7cBJ6XS
	+JW3DI9GZx2bKKVSRtrojzhd7l1QWgl2DjjgZAY36tYSrFf38aik9PMoFk6XXvzha+KmzqyQT+l
	iqSEuNg+IRoJidnVCnCRGNh70JuCQD3wr1UEYOhy5no4sLnGXb7wLJx2SZnLZoORmZ6OxbkNto7
	m7T/MewYl2pJ9a2aRObe8DK8R4mZXqUedHOvjZLzERcW2juJH1c=
X-Received: by 2002:a17:90b:4d8c:b0:3bc:d548:6ba7 with SMTP id 98e67ed59e1d1-3bcd5488633mr572935a91.27.1798556740602;
        Tue, 29 Dec 2026 07:05:40 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:40 -0800 (PST)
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
Subject: [PATCH v6 09/29] dmaengine: imx-dma: flip per-chan tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:41 -0800
Message-ID: <5269d4f5a46092019c861182f38b3a101f6a5e5b.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_070541_380020_26498894 
X-CRM114-Status: GOOD (  14.11  )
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
 drivers/dma/imx-dma.c | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/drivers/dma/imx-dma.c b/drivers/dma/imx-dma.c
index 81c6276436f81..6b40a88299548 100644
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
@@ -592,9 +591,9 @@ static int imxdma_xfer_desc(struct imxdma_desc *d)
 	return 0;
 }
 
-static void imxdma_tasklet(struct tasklet_struct *t)
+static void imxdma_tasklet(struct dma_chan *chan)
 {
-	struct imxdma_channel *imxdmac = from_tasklet(imxdmac, t, dma_tasklet);
+	struct imxdma_channel *imxdmac = to_imxdma_chan(chan);
 	struct imxdma_engine *imxdma = imxdmac->imxdma;
 	struct imxdma_desc *desc, *next_desc;
 	unsigned long flags;
@@ -1142,7 +1141,7 @@ static int __init imxdma_probe(struct platform_device *pdev)
 		INIT_LIST_HEAD(&imxdmac->ld_free);
 		INIT_LIST_HEAD(&imxdmac->ld_active);
 
-		tasklet_setup(&imxdmac->dma_tasklet, imxdma_tasklet);
+		dmaengine_init_bh(&imxdmac->chan, imxdma_tasklet);
 		imxdmac->chan.device = &imxdma->dma_device;
 		dma_cookie_init(&imxdmac->chan);
 		imxdmac->channel = i;
@@ -1211,7 +1210,7 @@ static void imxdma_free_irq(struct platform_device *pdev, struct imxdma_engine *
 		if (!is_imx1_dma(imxdma))
 			disable_irq(imxdmac->irq);
 
-		tasklet_kill(&imxdmac->dma_tasklet);
+		dmaengine_kill_bh(&imxdmac->chan);
 	}
 }
 
-- 
2.43.0


