Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7D2606A6A3
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 19:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hUqQ7yPJ;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=Vp3G0r7b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sCMa8AvQq5oo91yFzZWgyBIMEkfQ4fuzefsq256dV6Q=; b=hUqQ7yPJ1iVilw
	0lvN9GKE4Kc0HBgdnO5XBOG59RiGQYQ+2s6QsYtpIwtW+y1ywA1XbnfVvzfikHF+44RJzDvz1lchT
	tMk3EDFuyojVTQMWNmHJR+gMRlrMdWH9rksq1ZEw60ojFJSGhpohymVjWly9t9LopURi9jlJNOKCq
	nzj8vjAbeuMljZoipd4ZVazN6dVn9Bs5qGUOXm0rWW7+wHazOu0Itgxw2rlsYH5bkkYQ0I0IXuWqk
	RvbkKYlfc7BeESf8dxsTSqApA/U5C1f+pJUNITdnYuJoQYiLA+pU+KQaQMdal9LoJd85Ed3rbDg4+
	wSyavCuMgGvMCwgBN7Fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfM9n-00000006gLq-2I9I;
	Sun, 20 Dec 2026 19:01:19 +0000
Received: from mxd-1-a11.seznam.cz ([2a02:598:128:8a00::1000:a11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfM9b-00000006gGq-3eVS
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 19:01:09 +0000
Received: from email.seznam.cz
	by smtpc-mxd-5dbf88b787-cbvv8
	(smtpc-mxd-5dbf88b787-cbvv8 [2a02:598:128:8a00::1000:a11])
	id 7cfeb38c820a01267c703d94;
	Sun, 20 Dec 2026 20:00:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797793248; bh=sCMa8AvQq5oo91yFzZWgyBIMEkfQ4fuzefsq256dV6Q=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=Vp3G0r7b6Vsvvd0/vYkmh+oM/NJBWyKCSwjhKmBF2XNBIxFiywl+3ioJR7r+zSGLM
	 V3338pvE9rb5Gr45d0m/HIqByxj0mp7YpgaRTUo4CT51C1R66xqXBKcCaFxK2iozcL
	 KhCAAp1a/uzCzybZN7o/tDX9BOC5kUWa+DY023hRBNDozTQSWw2Vx6bw/1fiGFTyim
	 hiejXcryI9nXDxApB0Q3ykCOfYt7Lo0U1nqtJ1SI2ZXIhmaQq6sbtg82N4oloZsIN8
	 JyzqtDoFToch+bbxcQT2A1qJMWChA6iKunEOqFZZ2rfrEIUrDB4Ra33lCEdpwysUox
	 IdPnSFBubQiQQ==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 4d01987d-ff5a-45e6-8a32-0e3f2c91a1ff;
	Sun, 20 Dec 2026 20:00:44 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>,
	Marek Vasut <marex@denx.de>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 7/7] crypto: mxs-dcp - Reset the block after an error
Date: Sun, 20 Dec 2026 20:00:05 +0100
Message-ID: <20261220190011.313877-8-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220190011.313877-1-tomaspaukrt@email.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_110108_062071_B2B25095 
X-CRM114-Status: GOOD (  24.14  )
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

After an error, a channel stays in the error state and all following
transfers of the channel fail until the block is reset. After a timeout,
the hardware may even still be processing the transfer.

Reset the block after an error or a timeout and fail all requests being
processed, as the reset aborts the transfers of all channels. All
channels are checked before the next transfers are started, so that no
transfer is started right before the reset.

A reset during a transfer can lock up the bus and hang the system, so
wait for the running transfer of the other channel to finish before the
block is reset. The block is reset with the lock of the interrupt status
held, so that the interrupt handler cannot report a transfer finished
before the reset as a transfer started after it. If the reset fails,
the channels stay disabled, the following transfers time out and the
reset is tried again.

Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 102 ++++++++++++++++++++++++++++-----------
 1 file changed, 75 insertions(+), 27 deletions(-)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index 337e62aa4d7c..bae0c379c314 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -432,13 +432,71 @@ static void dcp_wait_idle(struct dcp *sdcp)
 			 stat);
 }
 
+static int dcp_init_hw(struct dcp *sdcp)
+{
+	int i, ret;
+
+	/* Restart the DCP block. */
+	ret = stmp_reset_block(sdcp->base);
+	if (ret)
+		return ret;
+
+	/*
+	 * Initialize control register. The hardware has to save and restore
+	 * the contexts of the channels in memory, so that the state of the
+	 * hash can be saved and restored by the driver.
+	 */
+	writel(MXS_DCP_CTRL_GATHER_RESIDUAL_WRITES |
+	       MXS_DCP_CTRL_ENABLE_CONTEXT_SWITCHING | 0xf,
+	       sdcp->base + MXS_DCP_CTRL);
+
+	/* Enable all DCP DMA channels. */
+	writel(MXS_DCP_CHANNELCTRL_ENABLE_CHANNEL_MASK,
+	       sdcp->base + MXS_DCP_CHANNELCTRL);
+
+	writel(dcp_phys(sdcp, sdcp->coh->context), sdcp->base + MXS_DCP_CONTEXT);
+	for (i = 0; i < DCP_MAX_CHANS; i++)
+		writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(i));
+	writel(0xffffffff, sdcp->base + MXS_DCP_STAT_CLR);
+
+	return 0;
+}
+
+/*
+ * Fail all requests being processed and reset the hardware, which stays in
+ * the error state otherwise. Called with the lock held.
+ */
+static void dcp_recover(struct dcp *sdcp, int err, struct dcp_done *done)
+{
+	int chan;
+
+	for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
+		if (sdcp->chan[chan].ops)
+			dcp_chan_fail(sdcp, chan, err, done);
+	}
+
+	dcp_wait_idle(sdcp);
+
+	/*
+	 * The interrupt handler must not report a transfer finished before
+	 * the reset to the BH work after it. If the reset fails, the channels
+	 * stay disabled, the next transfers time out and it is tried again.
+	 */
+	spin_lock_irq(&sdcp->irq_lock);
+	if (dcp_init_hw(sdcp))
+		dev_err(sdcp->dev, "Failed reset\n");
+	sdcp->irq_stat = 0;
+	spin_unlock_irq(&sdcp->irq_lock);
+}
+
 static void mxs_dcp_done_work(struct work_struct *work)
 {
 	struct dcp *sdcp = container_of(work, struct dcp, done_work);
 	struct dcp_done done = { };
 	struct dcp_channel *ch;
+	unsigned int finished = 0;
 	uint32_t stat;
-	int chan, ret;
+	int chan, ret, err = 0;
 
 	spin_lock(&sdcp->lock);
 
@@ -447,16 +505,25 @@ static void mxs_dcp_done_work(struct work_struct *work)
 	sdcp->irq_stat = 0;
 	spin_unlock_irq(&sdcp->irq_lock);
 
+	/* No transfer is started before all channels have been checked. */
 	for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
-		ch = &sdcp->chan[chan];
-		if (!ch->busy)
+		if (!sdcp->chan[chan].busy)
 			continue;
 
 		ret = dcp_chan_check(sdcp, chan, stat);
 		if (!ret)
-			dcp_chan_done(sdcp, chan, &done);
-		else if (ret != -EINPROGRESS)
-			dcp_chan_fail(sdcp, chan, ret, &done);
+			finished |= BIT(chan);
+		else if (ret != -EINPROGRESS && !err)
+			err = ret;
+	}
+
+	if (err) {
+		dcp_recover(sdcp, err, &done);
+	} else {
+		for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
+			if (finished & BIT(chan))
+				dcp_chan_done(sdcp, chan, &done);
+		}
 	}
 
 	for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
@@ -1283,7 +1350,7 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct dcp *sdcp = NULL;
-	int i, ret;
+	int ret;
 	int dcp_vmi_irq, dcp_irq;
 
 	if (global_sdcp) {
@@ -1339,31 +1406,12 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	if (IS_ERR(sdcp->dcp_clk))
 		return PTR_ERR(sdcp->dcp_clk);
 
-	/* Restart the DCP block. */
-	ret = stmp_reset_block(sdcp->base);
+	ret = dcp_init_hw(sdcp);
 	if (ret) {
 		dev_err(dev, "Failed reset\n");
 		return ret;
 	}
 
-	/*
-	 * Initialize control register. The hardware has to save and restore
-	 * the contexts of the channels in memory, so that the state of the
-	 * hash can be saved and restored by the driver.
-	 */
-	writel(MXS_DCP_CTRL_GATHER_RESIDUAL_WRITES |
-	       MXS_DCP_CTRL_ENABLE_CONTEXT_SWITCHING | 0xf,
-	       sdcp->base + MXS_DCP_CTRL);
-
-	/* Enable all DCP DMA channels. */
-	writel(MXS_DCP_CHANNELCTRL_ENABLE_CHANNEL_MASK,
-	       sdcp->base + MXS_DCP_CHANNELCTRL);
-
-	writel(dcp_phys(sdcp, sdcp->coh->context), sdcp->base + MXS_DCP_CONTEXT);
-	for (i = 0; i < DCP_MAX_CHANS; i++)
-		writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(i));
-	writel(0xffffffff, sdcp->base + MXS_DCP_STAT_CLR);
-
 	/* No interrupt can be pending after the reset of the block. */
 	ret = devm_request_irq(dev, dcp_vmi_irq, mxs_dcp_irq, 0,
 			       "dcp-vmi-irq", sdcp);
-- 
2.43.0


