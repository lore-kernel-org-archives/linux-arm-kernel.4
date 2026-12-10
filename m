Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9B2606A6BF
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u/MffhvE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSo7J/nM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=55WuaqqZYqO/zI+xS33gcxfPlMejCeZ2wQCRjkitUUM=; b=u/MffhvEwyc07M
	uqPyG+TGJaY5iYdC8EwJ9xaZplUmWOm/4iWfAsSS4t4SDJyiZ430RYIg7v6kNU0oNdOs6e2/NmCqu
	SqsFUD+h9aUzZQ5DNdZLKwcLIl3rZDvZaLZ1FmbbmPS6qG8Z3GFXgz28mC89gA+/F6878uySnRcyy
	dp5AK1jhCu+Y5G2uMmKOqyeW8bYDqDMYLBje5VOvUI1roPnEM/8hsmeQa5A6EqqY3U7c39HQ2mqVN
	OgwphSW5WvmQcTotUEaqniWjtwmoJop9kZYGpUFJ6AJB43QVi5vbHTrJ3/gUZiuJYqP79PyZDd6rA
	qCgqaKQ/3+w2w6rvfBpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1k-0000000FTBM-2x03;
	Thu, 10 Dec 2026 14:21:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1g-0000000FT5k-2uZ9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 34D8545B1B;
	Thu, 10 Dec 2026 14:21:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E2CB1F00A14;
	Thu, 10 Dec 2026 14:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912500;
	bh=55WuaqqZYqO/zI+xS33gcxfPlMejCeZ2wQCRjkitUUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YSo7J/nMh/aibzRu2vGMde3ywrDv8qcGKIFaag50FQSM9253EjUl1SWuNA3DS89pj
	 2F+JTJXMxcYdLRRmMMTUXF064Jmt/YcSpOS/gcPtIFgy2kH/UDS8pYBsK9KxcqiVIF
	 kW7etyij5DjVp7LyRokh7WmNotzLEQXYP1LFicNtIOjOJBp1zvhN9ot8KsIAHwZD5l
	 /YV/caaKnsd9akH4IbhMtRLsUxYlXm9Jr4k3+FgAQXsx+im3hZqQXg/Xu0ZZA5rRof
	 7F4axSngXCprWHC7L+dMF5KNAbbGVypmWLULZYdXNFmBhYBecfsEPGeCeuw+L/4h5r
	 A0CfVFCGSjDZg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: stable@vger.kernel.org
Subject: [PATCH v2 6/9] mailbox: sun6i-msgbox: Free IRQ before disabling clock on teardown
Date: Thu, 10 Dec 2026 14:20:28 +0000
Message-ID: <20261210142101.2525555-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210142101.2525555-1-lee@kernel.org>
References: <20261210142101.2525555-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sun6i_msgbox_probe() requests the interrupt using devm_request_irq()
before initialising mbox->controller and mbox->lock, while
sun6i_msgbox_remove() manually calls mbox_controller_unregister() and
clk_disable_unprepare() before devres frees the IRQ.  An interrupt
arriving during probe failure or device removal can access unclocked
MMIO registers or freed controller data in sun6i_msgbox_irq().

Retrieve the IRQ via platform_get_irq() and register it with
request_irq() after initialising mbox->controller and mbox->lock, then
explicitly call free_irq() before disabling the clock in both the probe
error path and sun6i_msgbox_remove().

Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
Closes: https://sashiko.dev/#/bug/linux-b10c9846-995f-40c3-a18c-97b9cb0d0611
Cc: stable@vger.kernel.org
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Chen-Yu Tsai
 drivers/mailbox/sun6i-msgbox.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msgbox.c
index 1cbc4d478beb..4c5669035420 100644
--- a/drivers/mailbox/sun6i-msgbox.c
+++ b/drivers/mailbox/sun6i-msgbox.c
@@ -12,7 +12,6 @@
 #include <linux/mailbox_controller.h>
 #include <linux/module.h>
 #include <linux/of.h>
-#include <linux/of_irq.h>
 #include <linux/platform_device.h>
 #include <linux/reset.h>
 #include <linux/spinlock.h>
@@ -48,6 +47,7 @@ struct sun6i_msgbox {
 	struct clk *clk;
 	spinlock_t lock;
 	void __iomem *regs;
+	int irq;
 };
 
 static bool sun6i_msgbox_last_tx_done(struct mbox_chan *chan);
@@ -255,11 +255,6 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
 	/* Disable all IRQs for this end of the msgbox. */
 	writel(0, mbox->regs + LOCAL_IRQ_EN_REG);
 
-	ret = devm_request_irq(dev, irq_of_parse_and_map(dev->of_node, 0),
-			       sun6i_msgbox_irq, 0, dev_name(dev), mbox);
-	if (ret)
-		goto err_disable_unprepare;
-
 	mbox->controller.dev           = dev;
 	mbox->controller.ops           = &sun6i_msgbox_chan_ops;
 	mbox->controller.chans         = chans;
@@ -271,14 +266,26 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
 	spin_lock_init(&mbox->lock);
 	platform_set_drvdata(pdev, mbox);
 
+	mbox->irq = platform_get_irq(pdev, 0);
+	if (mbox->irq < 0) {
+		ret = mbox->irq;
+		goto err_disable_unprepare;
+	}
+
+	ret = request_irq(mbox->irq, sun6i_msgbox_irq, 0, dev_name(dev), mbox);
+	if (ret)
+		goto err_disable_unprepare;
+
 	ret = mbox_controller_register(&mbox->controller);
 	if (ret) {
 		dev_err(dev, "Failed to register controller: %d\n", ret);
-		goto err_disable_unprepare;
+		goto err_free_irq;
 	}
 
 	return 0;
 
+err_free_irq:
+	free_irq(mbox->irq, mbox);
 err_disable_unprepare:
 	clk_disable_unprepare(mbox->clk);
 
@@ -290,6 +297,7 @@ static void sun6i_msgbox_remove(struct platform_device *pdev)
 	struct sun6i_msgbox *mbox = platform_get_drvdata(pdev);
 
 	mbox_controller_unregister(&mbox->controller);
+	free_irq(mbox->irq, mbox);
 	/* See the comment in sun6i_msgbox_probe about the reset line. */
 	clk_disable_unprepare(mbox->clk);
 }
-- 
2.56.1.987.g2ec0ab4260-goog


