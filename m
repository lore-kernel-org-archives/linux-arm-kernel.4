Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED31606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 23:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hTjUQAay;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=DO4RiBt6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qk+XOfb2DY3B2gBYWPVY1MDNIIxCeG4zbgEN5Z/nnM4=; b=hTjUQAayjJXRQ+
	672tthAhbPDXvZGRCxPcKh0lnCSFpUG9S6MczsPw77c1R86O19iZoda6coK7eK5+GKeGlgFefXWB+
	lyKYc1luNW47UipaIImTOUMRAcsl2iAPBsR4ICz4UlSGHiOAF4cHOCrNsfW1vTxIblhZPd9eqyTKK
	igdj7lDbNakuQ0K88FTZT4i4lRTm3n+fM0kkULP1gELKjysKSZswfmBls1hKAXNJJOEFd3dA35GeE
	UHQ4D/Ea27qPddlA5CUSa2DKBQip8xMhzx14R5qEB5wXs1UU6+ECi3l6jCJcT5C5PHfo9/STyQKUm
	bFM5gTG4mtaIFnXUR34g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcsmi-00000005qHP-3HMs;
	Sun, 13 Dec 2026 23:15:16 +0000
Received: from mxd-1-a0f.seznam.cz ([2a02:598:128:8a00::1000:a0f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcsmg-00000005qFi-0BS2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 23:15:15 +0000
Received: from email.seznam.cz
	by smtpc-mxd-6df5d499bc-nvfvc
	(smtpc-mxd-6df5d499bc-nvfvc [2a02:598:128:8a00::1000:a0f])
	id 5a9ccec3a4687c695a1240db;
	Mon, 14 Dec 2026 00:15:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797203707; bh=qk+XOfb2DY3B2gBYWPVY1MDNIIxCeG4zbgEN5Z/nnM4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=DO4RiBt6DtiIkboA66lC5MDQmlNt8u4xp4SAYNzctTetTrFrdJ4hV41hOzUVZG2DH
	 +BjFKWTVv3Joc/i6GWkP7Yq3tABxw1RD+HVZ+AttjuyF8fLxjeo8GJe2vFTjNG6v66
	 asY+FxtwZDksmdvusK82FFRCnJtaUutwvoxpNSvZF0oVFlXX6NLEKADd5iSvWXczJI
	 ggnxvQgj7tSwZPm9TFy25YZgBbI4UKCYFiO0WISDvMn1WD9xc1W+GvUPHkabbskDmJ
	 zg9sA0Sx1hNy2O6C+cxnEv3fpS2cmgn643Su6EdQbnSkvdGSeatbuEV5zUgx9dtxf6
	 8JVAIZOvg32eQ==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-h68zn (szn-email-smtpd/2.1.8) with ESMTPA
	id 92777926-f373-436d-a5dc-d2efdf33ca27;
	Mon, 14 Dec 2026 00:14:25 +0100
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
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6/6] crypto: mxs-dcp - Reset the block after an error
Date: Mon, 14 Dec 2026 00:11:32 +0100
Message-ID: <20261213231310.397182-7-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213231310.397182-1-tomaspaukrt@email.cz>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_151514_234885_A90A7183 
X-CRM114-Status: GOOD (  21.83  )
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
processed, as the reset aborts the transfers of all channels. Forget the
interrupts of the aborted transfers.

A reset during a transfer can lock up the bus and hang the system, so
wait for the running transfer of the other channel to finish before the
block is reset.

Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 93 +++++++++++++++++++++++++++++-----------
 1 file changed, 69 insertions(+), 24 deletions(-)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index 53b3c400558c..1d0af82d7524 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -8,6 +8,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -197,6 +198,7 @@ static struct dcp *global_sdcp;
 #define MXS_DCP_STAT				0x10
 #define MXS_DCP_STAT_CLR			0x18
 #define MXS_DCP_STAT_IRQ_MASK			0xf
+#define MXS_DCP_STAT_CUR_CHANNEL_MASK		(0xf << 24)
 
 #define MXS_DCP_CHANNELCTRL			0x20
 #define MXS_DCP_CHANNELCTRL_ENABLE_CHANNEL_MASK	0xff
@@ -380,13 +382,72 @@ static void dcp_chan_fail(struct dcp *sdcp, int chan, int err,
 	ch->busy = false;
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
+	uint32_t stat;
+	int chan;
+
+	for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
+		if (sdcp->chan[chan].ops)
+			dcp_chan_fail(sdcp, chan, err, done);
+	}
+
+	/*
+	 * A reset during a transfer can lock up the bus, so let the transfer
+	 * of the other channel finish first.
+	 */
+	readl_poll_timeout_atomic(sdcp->base + MXS_DCP_STAT, stat,
+				  !(stat & MXS_DCP_STAT_CUR_CHANNEL_MASK),
+				  1, 1000);
+
+	if (dcp_init_hw(sdcp))
+		dev_err(sdcp->dev, "Failed reset\n");
+
+	/* Forget the interrupts of the aborted transfers. */
+	atomic_set(&sdcp->irq_stat, 0);
+}
+
 static void mxs_dcp_done_work(struct work_struct *work)
 {
 	struct dcp *sdcp = container_of(work, struct dcp, done_work);
 	struct dcp_done done = { };
 	struct dcp_channel *ch;
 	unsigned int stat;
-	int chan, ret;
+	int chan, ret, err = 0;
 
 	spin_lock(&sdcp->lock);
 
@@ -400,15 +461,18 @@ static void mxs_dcp_done_work(struct work_struct *work)
 		if (stat & BIT(chan)) {
 			ret = dcp_chan_done(sdcp, chan, &done);
 			if (ret)
-				dcp_chan_fail(sdcp, chan, ret, &done);
+				err = ret;
 		} else if (time_after_eq(jiffies, ch->started + DCP_TIMEOUT)) {
 			dev_err(sdcp->dev,
 				"Channel %i timeout (DCP_STAT=0x%08x)\n",
 				chan, readl(sdcp->base + MXS_DCP_STAT));
-			dcp_chan_fail(sdcp, chan, -ETIMEDOUT, &done);
+			err = -ETIMEDOUT;
 		}
 	}
 
+	if (err)
+		dcp_recover(sdcp, err, &done);
+
 	for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
 		ch = &sdcp->chan[chan];
 		if (!ch->ops)
@@ -1133,7 +1197,7 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct dcp *sdcp = NULL;
-	int i, ret;
+	int ret;
 	int dcp_vmi_irq, dcp_irq;
 
 	if (global_sdcp) {
@@ -1196,31 +1260,12 @@ static int mxs_dcp_probe(struct platform_device *pdev)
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
 	global_sdcp = sdcp;
 
 	platform_set_drvdata(pdev, sdcp);
-- 
2.43.0


