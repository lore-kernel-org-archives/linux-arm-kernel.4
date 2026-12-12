Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BAD606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 09:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y6rf9Fpj;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Fhg9gi/C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lUnf5KpVkok/vFJpPwYByS1FeuaYssIG1UT6l72DK00=; b=Y6rf9FpjEb323YOAE5YhzKecqw
	UUhTNl+5Fub9yrCY8WdYu4aAY2iEsi5Ssg87y6XRUQD9n5HGnEpS0x5debDxV1uPErVVn571fZojS
	eAQdEu2o1T3nqewxSIGBFrG9vpBsc/NLWrDc4ogSxFrzS0p2nBp3xzxeMjQc2RHpUr/9afyfWsRdv
	5Mkw+dbE2LV9tylh53C7IdxCO1XS9W0jiP0HAF37nEICRFfSQ3lJ8XRjWucqvK2yLYgVq7Q1LBY9c
	x3+UmYGMk7VoS1zfkkYilJ53a3iB9ZTKaMoO0auI0ZRhSoAp39D4xLRc2JigkkmRPfQ6+1xLWcTVx
	oxvxfKrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJNP-00000002klu-3cDt;
	Sat, 12 Dec 2026 09:26:48 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJNM-00000002kjN-35AJ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 09:26:46 +0000
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad8c278;
	Sat, 12 Dec 2026 17:26:41 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: s5p-jpeg: manage the m2m device lifetime with devres
Date: Sat, 12 Dec 2026 17:26:40 +0800
Message-Id: <20261212092640.2752140-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26993769c03a1kunm18db3eb4110f43
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTElKVh8fTh0dHR9ITkhOS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Fhg9gi/CefyfDEA3fhfvVtqxlHU+qJ2oVntKv/bre9WM7XMBCufEZxjmHukcKcsiBUJIqnd4ohz5oNVDcsbpYERoBrMTG22QVLGlq+m/1Rd/vfIxnuZ2pT/qhnZOxa/8OjYClaMCJMzNRbn8siw6byc9p2IXWChj6Qma6SiQ8R4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=lUnf5KpVkok/vFJpPwYByS1FeuaYssIG1UT6l72DK00=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_012645_027502_B5B85911 
X-CRM114-Status: GOOD (  17.14  )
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

s5p_jpeg_remove() releases the mem2mem device with v4l2_m2m_release()
while the interrupt handler registered by devm_request_irq() in
s5p_jpeg_probe() is still installed.  The devres action that removes the
handler runs only after ->remove() returns, so an interrupt delivered
between the kfree() in v4l2_m2m_release() and the end of
s5p_jpeg_remove() executes exynos3250_jpeg_irq() ->
v4l2_m2m_get_curr_priv() -> spin_lock_irqsave(&m2m_dev->job_spinlock)
on freed memory.  The window is only a few microseconds wide, which is
why the race is not observed in normal operation.

The handler stays registered for the whole of ->remove(), so any
interrupt that is taken on the device during that time will run it.  A
KASAN report obtained on Linux 7.4-rc6 is included below.

Fix this by putting the mem2mem device lifetime under devres: initialise it
with v4l2_m2m_init() before devm_request_irq() and register
v4l2_m2m_release() with devm_add_action_or_reset().  Devres actions are run
in reverse order of registration, so the interrupt handler installed
afterwards is removed first and v4l2_m2m_release() runs only after it.  The
manual v4l2_m2m_release() calls in s5p_jpeg_remove() and in the probe error
paths are dropped, and the m2m_init_rollback label is no longer needed;
devm_add_action_or_reset() also releases the mem2mem device if probe fails
after it has been created.

Fixes: c781e4a565a6 ("[media] media/platform: convert drivers to use the new vb2_queue dev field")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (x86-64, CONFIG_KASAN=y,
CONFIG_DEBUG_SHIRQ=y, CONFIG_PROVE_LOCKING=y) with this patch applied to
the unmodified s5p-jpeg driver; only the test environment was modified.  The
removal window is held open by a kretprobe in the test environment only, so
that the race is deterministic.  Without the patch the KASAN report below
appears in 4/4 runs; with this patch the window is still widened after
v4l2_m2m_release() and 9 fake interrupts are still injected inside it, but
no KASAN report and no warning appears.  Probe and unbind complete normally.
A reproducer is available privately on request.

[    9.186351] ==================================================================
[    9.186358] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[    9.186377] Read of size 1 at addr ffff88800c08da30 by task s5p_jpeg_env_ki/79
[    9.186433] Call Trace:
[    9.186439]  <IRQ>
[    9.186565]  __kasan_check_byte+0x3a/0x50
[    9.186580]  lock_acquire+0x106/0x2f0
[    9.186617]  _raw_spin_lock_irqsave+0x3b/0x60
[    9.186675]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[    9.186720]  exynos3250_jpeg_irq+0xe3/0x390 [s5p_jpeg]
[    9.186833]  handle_simple_irq+0xda/0x100
[    9.186861]  irq_work_single+0x94/0x110
[    9.186920]  sysvec_irq_work+0x6b/0x80
[    9.186933]  </IRQ>
...
[    9.187361] Allocated by task 80:
[    9.187415]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[    9.187457]  s5p_jpeg_probe+0x206/0x8b0 [s5p_jpeg]
...
[    9.187669] Freed by task 90:
[    9.187720]  kfree+0x31f/0x500
[    9.187731]  s5p_jpeg_remove+0x83/0x120 [s5p_jpeg]
[    9.187778]  unbind_store+0xac/0xb0
...
[    9.187851] The buggy address belongs to the object at ffff88800c08d800
[    9.187851]  which belongs to the cache kmalloc-1k of size 1024
[    9.187861] The buggy address is located 560 bytes inside of
[    9.187861]  freed 1024-byte region [ffff88800c08d800, ffff88800c08dc00)

 drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c | 32 ++++++++++++++++++--------------
 1 file changed, 18 insertions(+), 14 deletions(-)
diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
index 7670cc705..9b14c6a94 100644
--- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
+++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
@@ -2840,6 +2840,11 @@ static void *jpeg_get_drv_data(struct device *dev);
  * ============================================================================
  */
 
+static void s5p_jpeg_m2m_release_action(void *data)
+{
+	v4l2_m2m_release(data);
+}
+
 static int s5p_jpeg_probe(struct platform_device *pdev)
 {
 	struct s5p_jpeg *jpeg;
@@ -2863,6 +2868,17 @@ static int s5p_jpeg_probe(struct platform_device *pdev)
 	if (IS_ERR(jpeg->regs))
 		return PTR_ERR(jpeg->regs);
 
+	/* mem2mem device */
+	jpeg->m2m_dev = v4l2_m2m_init(jpeg->variant->m2m_ops);
+	if (IS_ERR(jpeg->m2m_dev))
+		return dev_err_probe(&pdev->dev, PTR_ERR(jpeg->m2m_dev),
+				     "Failed to init mem2mem device\n");
+
+	ret = devm_add_action_or_reset(&pdev->dev, s5p_jpeg_m2m_release_action,
+				       jpeg->m2m_dev);
+	if (ret)
+		return ret;
+
 	/* interrupt service routine registration */
 	jpeg->irq = ret = platform_get_irq(pdev, 0);
 	if (ret < 0)
@@ -2893,14 +2909,6 @@ static int s5p_jpeg_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	/* mem2mem device */
-	jpeg->m2m_dev = v4l2_m2m_init(jpeg->variant->m2m_ops);
-	if (IS_ERR(jpeg->m2m_dev)) {
-		v4l2_err(&jpeg->v4l2_dev, "Failed to init mem2mem device\n");
-		ret = PTR_ERR(jpeg->m2m_dev);
-		goto device_register_rollback;
-	}
-
 	vb2_dma_contig_set_max_seg_size(&pdev->dev, DMA_BIT_MASK(32));
 
 	/* JPEG encoder /dev/videoX node */
@@ -2908,7 +2916,7 @@ static int s5p_jpeg_probe(struct platform_device *pdev)
 	if (!jpeg->vfd_encoder) {
 		v4l2_err(&jpeg->v4l2_dev, "Failed to allocate video device\n");
 		ret = -ENOMEM;
-		goto m2m_init_rollback;
+		goto device_register_rollback;
 	}
 	snprintf(jpeg->vfd_encoder->name, sizeof(jpeg->vfd_encoder->name),
 				"%s-enc", S5P_JPEG_M2M_NAME);
@@ -2925,7 +2933,7 @@ static int s5p_jpeg_probe(struct platform_device *pdev)
 	if (ret) {
 		v4l2_err(&jpeg->v4l2_dev, "Failed to register video device\n");
 		video_device_release(jpeg->vfd_encoder);
-		goto m2m_init_rollback;
+		goto device_register_rollback;
 	}
 
 	video_set_drvdata(jpeg->vfd_encoder, jpeg);
@@ -2975,9 +2983,6 @@ static int s5p_jpeg_probe(struct platform_device *pdev)
 enc_vdev_register_rollback:
 	video_unregister_device(jpeg->vfd_encoder);
 
-m2m_init_rollback:
-	v4l2_m2m_release(jpeg->m2m_dev);
-
 device_register_rollback:
 	v4l2_device_unregister(&jpeg->v4l2_dev);
 
@@ -2994,7 +2999,6 @@ static void s5p_jpeg_remove(struct platform_device *pdev)
 	video_unregister_device(jpeg->vfd_decoder);
 	video_unregister_device(jpeg->vfd_encoder);
 	vb2_dma_contig_clear_max_seg_size(&pdev->dev);
-	v4l2_m2m_release(jpeg->m2m_dev);
 	v4l2_device_unregister(&jpeg->v4l2_dev);
 
 	if (!pm_runtime_status_suspended(&pdev->dev)) {
-- 
2.34.1

