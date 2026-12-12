Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7724606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 08:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B5GuPVOG;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YQ4vcVSi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/Rxcea55LEnp9NF37wuOLdVuMz2SSSkzHAz1f9ntY/w=; b=B5GuPVOGcmz2wc
	SJV3tAR7AoNdJvqV3aOi9i7gRSAK58I58L7mAf26EoLwLgMjWWJQJTDF5Bf1coA90JRUm07a4ylcz
	Z5LJRg2EDwVZUzViLPBQnzgBQU9JrPn4tMvcAPiiClPhC/HvkjxcvyU+h467gRfbm7Apmq8C8fde9
	XLlFJOT1P5+zf39ddQbByRC2IXfh4SEq1SF0S4sAIJjeIDpyLLopHAYjds/AyMkhK7VIAcNvrjk/B
	LOtUOj7trpwVOTwRnj+wwCqW+8iXjI/mDmhfU0DL4YyFW3P9g2h4J1w78Ta3SXbgabPImm5IEEUv4
	JGKhja4JwO2qbIAB3PTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIpE-00000002ith-0X3M;
	Sat, 12 Dec 2026 08:51:28 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIpB-00000002itL-1SPx
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 08:51:26 +0000
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad23ebc;
	Sat, 12 Dec 2026 16:51:20 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH v2] media: imx-pxp: manage the m2m device lifetime with devres
Date: Sat, 12 Dec 2026 16:49:59 +0800
Message-Id: <20261212084959.2721190-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <667fe7ade76b609f2c32d9ae7c60094fc528bb90.camel@pengutronix.de>
References: <667fe7ade76b609f2c32d9ae7c60094fc528bb90.camel@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa269731add03a1kunm02de282010f3ef
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGhgeVktPHUIdSEpJGk0fSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=YQ4vcVSi/NEUamLDpp32fA0uWywSu88TtRlUhN6kSN+0LLqdoFPVy5NooQchc7kfDWWIn4EA55FjNyRqZ2FMaiiT/W0RtK6MOs4gtfnl23IU2c8XfVy4MwclCl3QUOJTz0sO9CyB6Xv5wAHJWU5p1e6Hw93hCJwFQ3e6q8hszMY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=/Rxcea55LEnp9NF37wuOLdVuMz2SSSkzHAz1f9ntY/w=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_005125_667660_07CDB6C2 
X-CRM114-Status: GOOD (  19.75  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pxp_remove() releases dev->m2m_dev with v4l2_m2m_release() while the
interrupt handler registered by pxp_probe() is still installed.  Probe
requests the IRQ with devm_request_irq() before the clock and the m2m
device are set up, so the action is only removed by devres_release_all()
after pxp_remove() returns; the remove path never calls devm_free_irq().
An interrupt delivered in that window enters pxp_irq_handler(), which
calls pxp_job_finish() and then v4l2_m2m_get_curr_priv(); the latter takes
job_spinlock in the m2m_dev that v4l2_m2m_release() has already freed.

Manage the m2m device lifetime with devres instead of adding an explicit
free_irq(): call v4l2_m2m_init() before devm_request_irq() and register
v4l2_m2m_release() with devm_add_action_or_reset().  devres actions run in
reverse order, so the IRQ action registered afterwards is released first
and the m2m device is released only after the interrupt handler has been
removed.  The explicit v4l2_m2m_release() calls in pxp_remove() and in the
probe rollback path are dropped; devm_add_action_or_reset() also releases
the m2m device if probe fails after it has been created.

Fixes: 51abcf7fdb70 ("media: imx-pxp: add i.MX Pixel Pipeline driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Changes in v2:
- Manage the m2m device lifetime with devres as suggested: v4l2_m2m_init()
  is called before devm_request_irq() and v4l2_m2m_release() is registered
  with devm_add_action_or_reset(), instead of calling devm_free_irq() from
  pxp_remove() and the probe error paths.
- Drop the explicit v4l2_m2m_release() calls; devres releases the m2m
  device after the IRQ action.

On the single-core question: this is not about the device raising a new
interrupt after the reset.  The IRQ stays enabled while pxp_remove() runs
and is not masked before v4l2_m2m_release(); a previously latched
interrupt can be delivered in process context at any instruction
boundary, including between v4l2_m2m_release() and the
devres_release_all() call that removes the action.  The test injects an
interrupt into exactly that window to make the ordering deterministic; on
real hardware it would be a late delivery of an already-pending
interrupt rather than a new one.

Test notes:
- QEMU, Linux 7.4.0-rc6, CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y; the
  imx-pxp driver is unmodified, a stub platform device supplies MMIO, a
  fake virq, a fake OF node and a fake clock.
- The removal window is widened with a kretprobe in the test environment
  only, and a fake interrupt is injected after v4l2_m2m_release() returns
  and before devres_release_all().
- Without the patch the same unbind gives the report below in 3 of 3
  boots.  With this version the window is still widened and the interrupt
  is still injected in 1 of 1 run, but no KASAN report and no warning
  appears; probe and unbind complete normally.
- A reproducer is available privately on request.

[   10.885363] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   10.885385] Read of size 1 at addr ffff88800c2ae230 by task sh/93
[   10.885450]  <IRQ>
[   10.885697]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[   10.885742]  pxp_irq_handler+0xdc/0x2f0 [imx_pxp]
[   10.885959]  </IRQ>
[   10.886694] Allocated by task 81:
[   10.886748]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   10.886790]  pxp_probe+0x55e/0x7d0 [imx_pxp]
[   10.886989] Freed by task 93:
[   10.887040]  kfree+0x31f/0x500
[   10.887051]  pxp_remove+0xda/0xf0 [imx_pxp]
[   10.887163]  which belongs to the cache kmalloc-1k of size 1024
[   10.887172]  freed 1024-byte region [ffff88800c2ae000, ffff88800c2ae400)

 drivers/media/platform/nxp/imx-pxp.c |   27 +++++++++++++++------------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/nxp/imx-pxp.c b/drivers/media/platform/nxp/imx-pxp.c
index abad39d74..ffa8a8db9 100644
--- a/drivers/media/platform/nxp/imx-pxp.c
+++ b/drivers/media/platform/nxp/imx-pxp.c
@@ -1768,6 +1768,11 @@ static int pxp_soft_reset(struct pxp_dev *dev)
 	return 0;
 }
 
+static void pxp_m2m_release_action(void *data)
+{
+	v4l2_m2m_release(data);
+}
+
 static int pxp_probe(struct platform_device *pdev)
 {
 	struct pxp_dev *dev;
@@ -1805,6 +1810,16 @@ static int pxp_probe(struct platform_device *pdev)
 
 	spin_lock_init(&dev->irqlock);
 
+	dev->m2m_dev = v4l2_m2m_init(&m2m_ops);
+	if (IS_ERR(dev->m2m_dev))
+		return dev_err_probe(&pdev->dev, PTR_ERR(dev->m2m_dev),
+				     "Failed to init mem2mem device\n");
+
+	ret = devm_add_action_or_reset(&pdev->dev, pxp_m2m_release_action,
+				       dev->m2m_dev);
+	if (ret)
+		return ret;
+
 	ret = devm_request_irq(&pdev->dev, irq, pxp_irq_handler, 0,
 			       dev_name(&pdev->dev), dev);
 	if (ret < 0) {
@@ -1845,17 +1860,10 @@ static int pxp_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, dev);
 
-	dev->m2m_dev = v4l2_m2m_init(&m2m_ops);
-	if (IS_ERR(dev->m2m_dev)) {
-		v4l2_err(&dev->v4l2_dev, "Failed to init mem2mem device\n");
-		ret = PTR_ERR(dev->m2m_dev);
-		goto err_v4l2;
-	}
-
 	ret = video_register_device(vfd, VFL_TYPE_VIDEO, 0);
 	if (ret) {
 		v4l2_err(&dev->v4l2_dev, "Failed to register video device\n");
-		goto err_m2m;
+		goto err_v4l2;
 	}
 
 #ifdef CONFIG_MEDIA_CONTROLLER
@@ -1886,8 +1894,6 @@ static int pxp_probe(struct platform_device *pdev)
 err_vfd:
 	video_unregister_device(vfd);
 #endif
-err_m2m:
-	v4l2_m2m_release(dev->m2m_dev);
 err_v4l2:
 	v4l2_device_unregister(&dev->v4l2_dev);
 err_clk:
@@ -1912,7 +1918,6 @@ static void pxp_remove(struct platform_device *pdev)
 	v4l2_m2m_unregister_media_controller(dev->m2m_dev);
 #endif
 	video_unregister_device(&dev->vfd);
-	v4l2_m2m_release(dev->m2m_dev);
 	v4l2_device_unregister(&dev->v4l2_dev);
 }
 
-- 
2.34.1

