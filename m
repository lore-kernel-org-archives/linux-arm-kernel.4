Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB372606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 09:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YTl8hcD/;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KCwNIBUO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OYHeiqlIgjHd/Uht3wHX5NppmgI3yWMb7jAafFFy5XA=; b=YTl8hcD/66B4UAqOCIRTO4i7qu
	vHyoEt0o9NvzMjtii6Rhm2s4/I093CUcpZNzy4KLAJI11VKm8fA11P/ipiC95OhHT8xbUlH/OsctT
	ZKX2wgJKvBXVfg7FoPeSZmqfhcf7TuW5fDj92wW7NABPdAvYmu+1y/DbdugNTAVA8yaQPyzCVEPEd
	TYYNj+o94/WoV8sRa2aH3LSXdzGfcZSW6UFk2F2EX3DhECMQOzBYJ7xUuc48ZwCPAM/lD3W2KTA+U
	tdRFE/ubnPIekKgi4l29WsNc0A/qc0+/3gqDTidBCO9GchF4Vwl0TsOjsWH+nQ6EjCaqfnsLHivD7
	Gpytcw+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJNK-00000002kiq-3970;
	Sat, 12 Dec 2026 09:26:42 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJNH-00000002kgm-1Pph
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 09:26:41 +0000
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad8bda1;
	Sat, 12 Dec 2026 17:26:36 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: =?UTF-8?q?=C5=81ukasz=20Stelmach?= <l.stelmach@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: s5p-g2d: unregister video device before releasing m2m_dev
Date: Sat, 12 Dec 2026 17:26:35 +0800
Message-Id: <20261212092635.2752070-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2699360c603a1kunmb74a9576110f2d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGUhNVkNKHRhJTUxCSRkfTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=KCwNIBUOHcP2ijbyyCdkcDBR6umKeq/QuBj2jHyHV0LB05J0h4DIemHXxJh/BlosBGwmeQWNQ3JVJA3L0g9HPjU31sbRGH+0qON/rEPWLJTK4ArnfwqofVUEcCYyK7t8UCniPQq6JmQgA+rfy5MK9YR/un1bRQwSnlvvW0Pm49w=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=OYHeiqlIgjHd/Uht3wHX5NppmgI3yWMb7jAafFFy5XA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_012640_513639_C0EF5C0A 
X-CRM114-Status: GOOD (  19.80  )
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

g2d_remove() releases the memory-to-memory device while the video device
is still registered.  v4l2_m2m_release(dev->m2m_dev) just kfree()s the
struct v4l2_m2m_dev, so the window before video_unregister_device() is
the bug: /dev/videoN stays openable because V4L2_FL_REGISTERED is
cleared only by video_unregister_device().  A g2d_open() in that window
stores the freed m2m_dev pointer in a new m2m context, and
g2d_release() later dereferences it through v4l2_m2m_ctx_release() ->
v4l2_m2m_cancel_job() -> spin_lock_irqsave(&m2m_dev->job_spinlock).

The same window also leaves the interrupt handler installed: probe()
uses devm_request_irq() and remove() never calls free_irq(), so the
handler is released only by devres_release_all() after remove()
returns.  An interrupt delivered in the window enters g2d_isr(), which
passes the freed m2m_dev to v4l2_m2m_job_finish().  A KASAN report from
Linux 7.4-rc6 is included below; the same report reproduces on current
mainline (07aa4b02beee) with the unmodified s5p_g2d module.

Fix this by tying the m2m device lifetime to the device lifetime instead
of releasing it by hand in the middle of teardown.  Create the m2m device
before requesting the interrupt and register v4l2_m2m_release() as a
devres action with devm_add_action_or_reset().  Devres actions are
released in reverse order of registration, so the interrupt is freed
before the m2m device, while video_unregister_device() in g2d_remove()
runs even earlier and removes the video node before either is released;
v4l2_open() therefore rejects new opens with -ENODEV and no context can
reference the freed m2m_dev.  Delete the manual v4l2_m2m_release() from
g2d_remove() and from the probe error paths.  An interrupt delivered
while the video device is being unregistered still sees a valid m2m_dev,
so no new race window is introduced.

Fixes: 918847341af0 ("[media] v4l: add G2D driver for s5p device family")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
(07aa4b02beee), with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and
CONFIG_PROVE_LOCKING=y, using a stub platform device that supplies MMIO,
IRQ, OF and clock resources; only the test environment was modified and
the s5p_g2d module under test was unmodified.  In the test environment
only, the removal window was widened with a kretprobe.  Without the
patch the KASAN report reproduces in 4/4 runs on 7.4-rc6 and in 1/1 run
on mainline.  With this patch applied the same unbind still reaches the
widened window, but the racing open() is rejected because the video
device is already unregistered and no KASAN report appears (1/1).  The
unpatched module was re-run with the same harness to confirm the trigger
reproduces.  A reproducer is available privately on request.

[   12.505346] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   12.505356] Read of size 1 at addr ffff88800c1ed230 by task sh/73
[   12.505368] CPU: 1 UID: 0 PID: 73 Comm: sh Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[   12.505384] Call Trace:
[   12.505488]  _raw_spin_lock_irqsave+0x3b/0x60
[   12.505517]  v4l2_m2m_cancel_job+0x97/0x320 [v4l2_mem2mem]
[   12.505591]  v4l2_m2m_ctx_release+0xd/0x30 [v4l2_mem2mem]
[   12.505612]  g2d_release+0x60/0xb0 [s5p_g2d]
[   12.505623]  v4l2_release+0x12b/0x1a0
[   12.505661]  __x64_sys_close+0x50/0x90
[   12.505727] Allocated by task 83:
[   12.505752]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   12.505771]  g2d_probe+0x381/0x610 [s5p_g2d]
[   12.505864] Freed by task 91:
[   12.505888]  kfree+0x31f/0x500
[   12.505893]  g2d_remove+0x4b/0xd0 [s5p_g2d]
[   12.505942]  which belongs to the cache kmalloc-1k of size 1024
[   12.505946]  freed 1024-byte region [ffff88800c1ed000, ffff88800c1ed400)

 drivers/media/platform/samsung/s5p-g2d/g2d.c | 30 ++++++++++++++++++----------
 1 file changed, 19 insertions(+), 11 deletions(-)
diff --git a/drivers/media/platform/samsung/s5p-g2d/g2d.c b/drivers/media/platform/samsung/s5p-g2d/g2d.c
index 6f8e26110..703d598d1 100644
--- a/drivers/media/platform/samsung/s5p-g2d/g2d.c
+++ b/drivers/media/platform/samsung/s5p-g2d/g2d.c
@@ -615,6 +615,11 @@ static const struct v4l2_m2m_ops g2d_m2m_ops = {
 
 static const struct of_device_id exynos_g2d_match[];
 
+static void g2d_m2m_release_action(void *data)
+{
+	v4l2_m2m_release(data);
+}
+
 static int g2d_probe(struct platform_device *pdev)
 {
 	struct g2d_dev *dev;
@@ -665,6 +670,18 @@ static int g2d_probe(struct platform_device *pdev)
 
 	dev->irq = ret;
 
+	dev->m2m_dev = v4l2_m2m_init(&g2d_m2m_ops);
+	if (IS_ERR(dev->m2m_dev)) {
+		ret = PTR_ERR(dev->m2m_dev);
+		dev_err_probe(&pdev->dev, ret, "Failed to init mem2mem device\n");
+		goto unprep_clk_gate;
+	}
+
+	ret = devm_add_action_or_reset(&pdev->dev, g2d_m2m_release_action,
+				       dev->m2m_dev);
+	if (ret)
+		goto unprep_clk_gate;
+
 	ret = devm_request_irq(&pdev->dev, dev->irq, g2d_isr,
 						0, pdev->name, dev);
 	if (ret) {
@@ -690,26 +707,20 @@ static int g2d_probe(struct platform_device *pdev)
 	vfd->device_caps = V4L2_CAP_VIDEO_M2M | V4L2_CAP_STREAMING;
 
 	platform_set_drvdata(pdev, dev);
-	dev->m2m_dev = v4l2_m2m_init(&g2d_m2m_ops);
-	if (IS_ERR(dev->m2m_dev)) {
-		v4l2_err(&dev->v4l2_dev, "Failed to init mem2mem device\n");
-		ret = PTR_ERR(dev->m2m_dev);
-		goto rel_vdev;
-	}
 
 	def_frame.stride = (def_frame.width * def_frame.fmt->depth) >> 3;
 
 	of_id = of_match_node(exynos_g2d_match, pdev->dev.of_node);
 	if (!of_id) {
 		ret = -ENODEV;
-		goto free_m2m;
+		goto rel_vdev;
 	}
 	dev->variant = (struct g2d_variant *)of_id->data;
 
 	ret = video_register_device(vfd, VFL_TYPE_VIDEO, 0);
 	if (ret) {
 		v4l2_err(&dev->v4l2_dev, "Failed to register video device\n");
-		goto free_m2m;
+		goto rel_vdev;
 	}
 	video_set_drvdata(vfd, dev);
 	dev->vfd = vfd;
@@ -718,8 +729,6 @@ static int g2d_probe(struct platform_device *pdev)
 
 	return 0;
 
-free_m2m:
-	v4l2_m2m_release(dev->m2m_dev);
 rel_vdev:
 	video_device_release(vfd);
 unreg_v4l2_dev:
@@ -741,7 +750,6 @@ static void g2d_remove(struct platform_device *pdev)
 	struct g2d_dev *dev = platform_get_drvdata(pdev);
 
 	v4l2_info(&dev->v4l2_dev, "Removing " G2D_NAME);
-	v4l2_m2m_release(dev->m2m_dev);
 	video_unregister_device(dev->vfd);
 	v4l2_device_unregister(&dev->v4l2_dev);
 	vb2_dma_contig_clear_max_seg_size(&pdev->dev);
-- 
2.43.0

