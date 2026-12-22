Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EF0606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YJAHwAef;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bjbEG7Do
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tMiPVXEkfBKQQqDgKDqlWBbUdSa7QRP1udGblUH76Gk=; b=YJAHwAefnIVE5aiyW5KiW0/PFq
	FT0sGYC47F2MAx3JLoonFh1rOAyOy/GO7ZXba7FNZKlXMtH0eN63b25BhGMRYtro0mlNUFA9oPo/Y
	LIooC0IOks2maogm4Ck5LTlJYQ20fLQteTHBqsN6Ptc5YRt+Tq5CLyQsgdVhr/5qcCmvI7TsnP7UC
	Gn9rjY3ugbBl3zJhTwG9KTiTr2pAwDCakx39+4ekQkBhoB/Lc2vqvJWMleHr4luvvZXX+U+5xF5Z5
	0ERiZRC4pI0FoYGInVDFbbfmFpeY9u3kVEUJP4TMrz1HdEfOccjR0onQTpbQZh15OvKBl2YsIa8xr
	n6YdSpKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg03a-0000000AlrN-0CR8;
	Tue, 22 Dec 2026 13:37:34 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg03V-0000000AloW-0t7u;
	Tue, 22 Dec 2026 13:37:31 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71da8da5c;
	Tue, 22 Dec 2026 21:37:15 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	ray.jui@broadcom.com,
	scott.branden@broadcom.com,
	dmaengine@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] dmaengine: bcm2835: Use managed DMA registration APIs
Date: Tue, 22 Dec 2026 21:37:15 +0800
Message-Id: <20261222133715.3587181-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29df8758f03a2kunmc0d905cf11c52d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTkkfVkIZGE8dGR9MQ0hNGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=bjbEG7DoONRjctnxGczRNrn5BC4KRFMGqgodTm/jnxEz8V+Gn3SRhj4f212wtRZsW0dbYxj7FsE51OzQwGFJmO9iVlQ6Ua0AiydYPN1L+KKlXePtBXUrDRoN5NZuFMwPfJONLtBs99pmeFLky8Iq4aJCXGLkvbDD3ackzRffiyU=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=tMiPVXEkfBKQQqDgKDqlWBbUdSa7QRP1udGblUH76Gk=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_053730_228281_4AC90D7F 
X-CRM114-Status: GOOD (  14.00  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BCM2835 driver leaves the OF DMA controller registered if DMA
engine registration fails or the driver is unbound. A later lookup
can then pass a stale pointer to bcm2835_dma_xlate().

Register the DMA engine before publishing the OF controller and use
managed helpers for both. Install a cleanup action after allocating
the channels so that devres removes the OF controller, unregisters
the DMA engine and only then releases the channel resources and
unmaps the zero page.

Fixes: 96286b576690 ("dmaengine: Add support for BCM2835")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
Changes in v2:
- Use managed registration helpers and drop the static analysis
  paragraph as suggested by Frank Li.
- Send the BCM2835 fix separately from the other two drivers in v1.

v1: https://lore.kernel.org/r/20261210115256.122293-2-202300460064@mail.sdu.edu.cn/
Cross-built bcm2835-dma.o with arm64 defconfig and W=1.
No hardware testing.

 drivers/dma/bcm2835-dma.c | 37 ++++++++++++++-----------------------
 1 file changed, 14 insertions(+), 23 deletions(-)

diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
index d41b0f6ec427..2c13000face1 100644
--- a/drivers/dma/bcm2835-dma.c
+++ b/drivers/dma/bcm2835-dma.c
@@ -822,8 +822,9 @@ static int bcm2835_dma_chan_init(struct bcm2835_dmadev *d, int chan_id,
 	return 0;
 }
 
-static void bcm2835_dma_free(struct bcm2835_dmadev *od)
+static void bcm2835_dma_free(void *data)
 {
+	struct bcm2835_dmadev *od = data;
 	struct bcm2835_chan *c, *next;
 
 	list_for_each_entry_safe(c, next, &od->ddev.channels,
@@ -999,20 +1000,19 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
 
 	dev_dbg(&pdev->dev, "Initialized %i DMA channels\n", i);
 
-	/* Device-tree DMA controller registration */
-	rc = of_dma_controller_register(pdev->dev.of_node,
-			bcm2835_dma_xlate, od);
-	if (rc) {
-		dev_err(&pdev->dev, "Failed to register DMA controller\n");
-		goto err_no_dma;
-	}
+	/* Release the channels after both registrations have been undone. */
+	rc = devm_add_action_or_reset(&pdev->dev, bcm2835_dma_free, od);
+	if (rc)
+		return rc;
 
-	rc = dma_async_device_register(&od->ddev);
-	if (rc) {
-		dev_err(&pdev->dev,
-			"Failed to register slave DMA engine device: %d\n", rc);
-		goto err_no_dma;
-	}
+	rc = dmaenginem_async_device_register(&od->ddev);
+	if (rc)
+		return dev_err_probe(&pdev->dev, rc, "Failed to register DMA engine\n");
+
+	rc = devm_of_dma_controller_register(&pdev->dev, pdev->dev.of_node,
+					     bcm2835_dma_xlate, od);
+	if (rc)
+		return dev_err_probe(&pdev->dev, rc, "Failed to register DMA controller\n");
 
 	dev_dbg(&pdev->dev, "Load BCM2835 DMA engine driver\n");
 
@@ -1023,17 +1023,8 @@ static int bcm2835_dma_probe(struct platform_device *pdev)
 	return rc;
 }
 
-static void bcm2835_dma_remove(struct platform_device *pdev)
-{
-	struct bcm2835_dmadev *od = platform_get_drvdata(pdev);
-
-	dma_async_device_unregister(&od->ddev);
-	bcm2835_dma_free(od);
-}
-
 static struct platform_driver bcm2835_dma_driver = {
 	.probe	= bcm2835_dma_probe,
-	.remove = bcm2835_dma_remove,
 	.driver = {
 		.name = "bcm2835-dma",
 		.of_match_table = of_match_ptr(bcm2835_dma_of_match),

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.34.1


