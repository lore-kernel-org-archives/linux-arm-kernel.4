Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1F9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 16:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i3SuTPo/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yb/EyQmz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=; b=i3SuTPo/4vxy6A
	C0ZWmLy91g/0SVqZbVe91uQa2oDxdMcDHtxP4jzkuN3hRjwnA0YroEEn2ayMu7yc28I/+yoTNHRsr
	E42UhWXLX3L17o7bQuuplvXjuwnZHrc692M2sMMhSdsYPYOZFo/xrLc1pSCoFdTJPscwFIuEZPpdW
	GfazoSylRDSpvLpqaeoevz8VXWCa0+0/6TE7Zuq1XCvbJbBhRQ04/zmZVC4CGQjMdXIxoOQIYQ9y+
	WE6raA5d72znBFSv1w23W0JWclhpluyudZU3raXDrjJzM28gggK5db3WbNfnjLUJN2Pb8LI+xJkRO
	+tcEUAK0GIz/OT5IYy1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYm7-000000047Au-1kWJ;
	Tue, 29 Dec 2026 15:06:07 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYm1-0000000479E-0PT4
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 15:06:06 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3bb73499772so4091671a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 07:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556760; x=1799161560; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=Yb/EyQmzRcSXkT0qOovhS8FEul+FPnCTGt8OCsz6Swb3R5xTYRIl+zQQTYwFAVEVVd
         AfakA40kAIGuSqEgyvSByP7nE3LWMoenu/mt5wckMdlQRiXuN18iwNXowooR3bTARBT0
         A/yAMoZ5qnVwShrzuH6P/vsOPCGZ/hX4PIAe6TSTAzlClRiuNFyGkicWXO+7kDz+nzmT
         GCex8EtVo/X5Jczm2HoIaez1W8ch4d8tDhy6YkbviZ4nf6kbAZewgU8xQkBs9nYFESIx
         0KYyLP0doJrUe2dpMCy/5ubnKoR5lmmpk1vY+koS0cZfwaLO8D4O77hvooFeM8EaGhxd
         /3Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556760; x=1799161560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=dpRRfy6yOkXd7U+R3cFLeBL1y+ZLJXM33gabxQ/GaiyUhliRLa2fZbzlneaOms/Tso
         XRWyCdaEhmDi/s9ODLiP6uTuGmZSlO4QxxAu4ke35A3X3d/zErEQyf6g7tfTVWxtT3Lc
         nplmraR88z61uKVRlfZeltHpZKwvuVIuLWTTmzIQUKf5nbMeMwdExXwIoVleANTrNyL4
         cYC5grcbm3le5god8dnMRNs7FlX8ylAoN9so3KS4omofUyNXhQ/DLuymeKauDCGZWC3j
         DTLFtun2TaCsg6sMAqIiwku//AMqwZK5W/RiBzWxbC2t4k/ebSlg4fWUHQp/760v4yTB
         J9pg==
X-Forwarded-Encrypted: i=1; AL+hErHm3Fzo4yLU5a5wB3hOwPJ2YijayXCKiedRvzCWrHzAiNa69RaB1zqs4qy2G9xjwItxegO5/6rRWd7KcfXtbrmT@lists.infradead.org
X-Gm-Message-State: AB4q+uEW7x9jRJO5ay8LVzcbl1Wq7bO4AGDfBD26zd3msvffxNlG/g1N
	rc0XbjYs0O8CnHYG3AOCFZzHFSbqINFQkRyZGnXDeSD1/C9AVDaEvn7M
X-Gm-Gg: AZFdTZeK6pXr1Uyd8E0Ps80Dthw/FfUhfi1dNhwQDMR9L/O3B1yc25gJMhvI4EBJoIx
	MngpppTn8v063r/WXepepFfxx+2fGwse5AcV+2bXmdDCbPYK8Zn8HMqVhuU4LLPJUzNbpY4R1z+
	3mcBmHU6uZecbd5ZblGgoOqpRTYlQKQCV7/qHhmfkhfkBx/h4Uyzu3K+eGlYYp/hX1PMddnT9rx
	1fRfKlAJUMx7S0LcnOv7wQRKHNbKzw9DR5XC/15md4HJSGPrAc3QZ17tdsMMX04nTsc93BrbX7b
	WVX0D2pVUFRh+yRmxbEU/AQEy8hy689VaElK6dTm3NxDpzVJI2QKFIicFxIJGUuMLZOblY1WGGw
	Y4pjU9KG+DngeJlzeHl7g0exlyciQk5sVzqD9YmzYIsvi2MxQcmh9VlHPDg23qj69rQIlkcpAhv
	qJAUtli8nVemoTs0xGRvVpRQB5FXAGxPlg/OJx4dMnd2gfwcOj6yQVR6wtgmD8jeaWwefftwpnN
	hZF4fjfymCemSHElUU48hSLmNLp71y/PfcBxXpoH+aOMKs2kVYYSNUEctoPgDxKy9slo7O7x89c
	n93s4VNHfYHoCuXjlrBFOqlDKDQTPSR84m75eYuUgMqWdkp80Yk=
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id 98e67ed59e1d1-3bbbbad09b3mr19033414a91.62.1798556760295;
        Tue, 29 Dec 2026 07:06:00 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:00 -0800 (PST)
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
Subject: [PATCH v6 14/29] dmaengine: mxs-dma: use dmaengine BH scheduling
Date: Tue, 29 Dec 2026 07:03:46 -0800
Message-ID: <ecf7ea38ea5f2129da858fa19b5ecef7984c918a.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_070601_151746_E3C7E06A 
X-CRM114-Status: GOOD (  14.16  )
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
 drivers/dma/mxs-dma.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/mxs-dma.c b/drivers/dma/mxs-dma.c
index 7acb3d29dad30..149ac402f7b4b 100644
--- a/drivers/dma/mxs-dma.c
+++ b/drivers/dma/mxs-dma.c
@@ -109,7 +109,6 @@ struct mxs_dma_chan {
 	struct mxs_dma_engine		*mxs_dma;
 	struct dma_chan			chan;
 	struct dma_async_tx_descriptor	desc;
-	struct tasklet_struct		tasklet;
 	unsigned int			chan_irq;
 	struct mxs_dma_ccw		*ccw;
 	dma_addr_t			ccw_phys;
@@ -300,9 +299,9 @@ static dma_cookie_t mxs_dma_tx_submit(struct dma_async_tx_descriptor *tx)
 	return dma_cookie_assign(tx);
 }
 
-static void mxs_dma_tasklet(struct tasklet_struct *t)
+static void mxs_dma_tasklet(struct dma_chan *chan)
 {
-	struct mxs_dma_chan *mxs_chan = from_tasklet(mxs_chan, t, tasklet);
+	struct mxs_dma_chan *mxs_chan = to_mxs_dma_chan(chan);
 
 	dmaengine_desc_get_callback_invoke(&mxs_chan->desc, NULL);
 }
@@ -386,8 +385,8 @@ static irqreturn_t mxs_dma_int_handler(int irq, void *dev_id)
 		dma_cookie_complete(&mxs_chan->desc);
 	}
 
-	/* schedule tasklet on this channel */
-	tasklet_schedule(&mxs_chan->tasklet);
+	/* schedule BH on this channel */
+	dmaengine_schedule_bh(&mxs_chan->chan);
 
 	return IRQ_HANDLED;
 }
@@ -781,7 +780,7 @@ static int mxs_dma_probe(struct platform_device *pdev)
 		mxs_chan->chan.device = &mxs_dma->dma_device;
 		dma_cookie_init(&mxs_chan->chan);
 
-		tasklet_setup(&mxs_chan->tasklet, mxs_dma_tasklet);
+		dmaengine_init_bh(&mxs_chan->chan, mxs_dma_tasklet);
 
 
 		/* Add the channel to mxs_chan list */
-- 
2.43.0


