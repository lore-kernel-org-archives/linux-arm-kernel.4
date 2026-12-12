Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A83A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 09:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BP5I2YpK;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Ki9wsDFv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wbVddz2LwbkNBjxQo8PW+ihs1fKsY+aQrk8JNFnsyds=; b=BP5I2YpK57hhc19LwcgoKQJt/d
	CXjuIQVYaxo3cUwmFlUG65mvy/JtPZG98v6ZJBiQSLYDVuld8Zrbz4N1u4FtNBG0k8txps9BEbaCs
	M1G64CzbJMoY4jZMwBKgDfzTd6MWOl8OT0RbPD3gLRas5zaSl9a5OS+YN/VCshEilYG5xoq+UVLlT
	x2vOCM0A/H9aI6vxNWy3/rcXRgj6HOG9ALlQ0aMhSpVUuUUiIsBBromtcV+SRcwqih/QwY4I89gf9
	hWzzT7FhgPewGuhcNXlOLCfWQZs7YztXA3hnArJ29eSMWJlyq4uXonG66o6n4rn9iJ4of4CKpZzYD
	Zs43S4yA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJOX-00000002l9D-2jGg;
	Sat, 12 Dec 2026 09:27:57 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJOV-00000002l7K-1zt1
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 09:27:56 +0000
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad8f1ab;
	Sat, 12 Dec 2026 17:27:52 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Jernej Skrabec <jernej.skrabec@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Samuel Holland <samuel@sholland.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: sun8i-rotate: manage the m2m device lifetime with devres
Date: Sat, 12 Dec 2026 17:27:49 +0800
Message-Id: <20261212092749.2752630-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26994898103a1kunm2a83090f11104a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTUkaVhhOThlMSkMYT0hPQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=Ki9wsDFveMl3ccCCb8TwZT3t+hZOa78bNDssmC8QS/WZ0W8FWttEtZ6ZGOqxB23BUnX9SU1zI3KYNT4X8K6gs0zbbXG+8+r12vyh1/25hWaNpINFqBd9aJtCDKKPzdEHoEdKFG4hFY+SNQKSY9DGAJMhoFGy9jCtaBYDyL5W8As=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=wbVddz2LwbkNBjxQo8PW+ihs1fKsY+aQrk8JNFnsyds=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_012755_751999_69AAE81B 
X-CRM114-Status: GOOD (  19.73  )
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

rotate_remove() frees dev->m2m_dev with v4l2_m2m_release() while the
interrupt handler is still installed.  v4l2_m2m_release() is only a
kfree() of the struct v4l2_m2m_dev, but the rotate_irq handler registered
by devm_request_irq() in rotate_probe() stays in the genirq action chain
until devres_release_all() runs after rotate_remove() returns.  If an
interrupt arrives in that window, rotate_irq() calls
v4l2_m2m_get_curr_priv(dev->m2m_dev) and takes m2m_dev->job_spinlock, so
it reads the freed m2m device structure.  The video device is
unregistered after the same free as well.

KASAN reports a slab-use-after-free in rotate_irq() when the driver is
unbound; an excerpt is included below the --- line.  It was reproduced on
7.4-rc6 with CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y, using a stub
platform device that supplies the clocks, reset controller, MMIO page and
interrupt, and raises one interrupt during the teardown window.  The
unbind produces the report 3 of 3 times without this patch; with the
patch applied the same interrupt does not reach rotate_irq() and no
report appears (1 of 1 boot).

Create the m2m device before the interrupt is requested, and release it
through devres instead of explicitly in remove(): call v4l2_m2m_init()
before devm_request_irq() and hand v4l2_m2m_release() to
devm_add_action_or_reset().  Devres actions run in reverse order of
registration, so the IRQ action installed afterwards is released first
and v4l2_m2m_release() runs only after the interrupt handler has been
removed.  The explicit v4l2_m2m_release() in rotate_remove() is gone, and
so is the err_video rollback path that only existed for a
v4l2_m2m_init() failure: devm_add_action_or_reset() also releases the m2m
device when probe fails after it has been created.  No explicit
free_irq()/devm_free_irq() is needed, so the IRQ stays owned by devres.

Fixes: d77182ada3d4 ("media: sun8i: Add Allwinner A83T Rotate driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_DEBUG_LOCK_ALLOC=y, CONFIG_LOCKDEP=y) with sun8i-rotate built
from the 7.4-rc6 source and a stub platform device that provides the
OF node, clocks, reset controller, MMIO page and interrupt.  Unbinding
the driver gives the report below 3 of 3 times without this patch.
With this patch applied the same test still reaches the injection point
after v4l2_m2m_release() and still injects the fake interrupt, but the
handler never runs and no report appears in 1 of 1 boot.

A reproducer is available privately on request.

[   10.813951] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   10.813961] Read of size 1 at addr ffff88800c07d230 by task swapper/1/0
[   10.813970] CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[   10.813982] Call Trace:
[   10.813984]  <IRQ>
[   10.814066]  _raw_spin_lock_irqsave+0x3b/0x60
[   10.814070]  ? v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[   10.814092]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[   10.814112]  rotate_irq+0x25/0x140 [sun8i_rotate]
[   10.814289] Allocated by task 80:
[   10.814306]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   10.814320]  rotate_probe+0x3d8/0x570 [sun8i_rotate]
[   10.814411] Freed by task 89:
[   10.814428]  kfree+0x31f/0x500
[   10.814432]  rotate_remove+0x3a/0x60 [sun8i_rotate]
[   10.814442]  unbind_store+0xac/0xb0
[   10.814535] sun8i-rotate sun8i-rotate: Instance released before the end of transaction

 .../platform/sunxi/sun8i-rotate/sun8i_rotate.c     |   27 +++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)
diff --git a/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c b/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
index b603f70dc..f6b2934bb 100644
--- a/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
+++ b/drivers/media/platform/sunxi/sun8i-rotate/sun8i_rotate.c
@@ -728,6 +728,11 @@ static const struct v4l2_m2m_ops rotate_m2m_ops = {
 	.device_run	= rotate_device_run,
 };
 
+static void rotate_m2m_release_action(void *data)
+{
+	v4l2_m2m_release(data);
+}
+
 static int rotate_probe(struct platform_device *pdev)
 {
 	struct rotate_dev *dev;
@@ -745,6 +750,16 @@ static int rotate_probe(struct platform_device *pdev)
 	if (irq <= 0)
 		return irq;
 
+	dev->m2m_dev = v4l2_m2m_init(&rotate_m2m_ops);
+	if (IS_ERR(dev->m2m_dev))
+		return dev_err_probe(dev->dev, PTR_ERR(dev->m2m_dev),
+				     "Failed to initialize V4L2 M2M device\n");
+
+	ret = devm_add_action_or_reset(dev->dev, rotate_m2m_release_action,
+				       dev->m2m_dev);
+	if (ret)
+		return ret;
+
 	ret = devm_request_irq(dev->dev, irq, rotate_irq,
 			       0, dev_name(dev->dev), dev);
 	if (ret) {
@@ -805,23 +820,12 @@ static int rotate_probe(struct platform_device *pdev)
 	v4l2_info(&dev->v4l2_dev,
 		  "Device registered as /dev/video%d\n", vfd->num);
 
-	dev->m2m_dev = v4l2_m2m_init(&rotate_m2m_ops);
-	if (IS_ERR(dev->m2m_dev)) {
-		v4l2_err(&dev->v4l2_dev,
-			 "Failed to initialize V4L2 M2M device\n");
-		ret = PTR_ERR(dev->m2m_dev);
-
-		goto err_video;
-	}
-
 	platform_set_drvdata(pdev, dev);
 
 	pm_runtime_enable(dev->dev);
 
 	return 0;
 
-err_video:
-	video_unregister_device(&dev->vfd);
 err_v4l2:
 	v4l2_device_unregister(&dev->v4l2_dev);
 
@@ -832,7 +836,6 @@ static void rotate_remove(struct platform_device *pdev)
 {
 	struct rotate_dev *dev = platform_get_drvdata(pdev);
 
-	v4l2_m2m_release(dev->m2m_dev);
 	video_unregister_device(&dev->vfd);
 	v4l2_device_unregister(&dev->v4l2_dev);
 

-- 
2.34.1

