Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4198F606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 09:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fdCn8b2o;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BhHcNMV1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=AaQGgkcFVJnEaDumYth7nS4toAnYLHnWIrr2jEENf20=; b=fdCn8b2ofjWLMx3wHW6agnB+XE
	PesUJs3+YBV1dOmelc0T1+T7I0oxaUyxydhGLCETsQLNyhFM/68UKDINgrWBebZ0zO1kIS/yLy41c
	4+n0AOAEyaldFNGZStrpV3Slf8ER92t0xTCsjaJZ6exhtV8qC/3WZ+QLiuEAM3CJnCiVy6LAdf/3x
	wmeveJcP1YWZc/HjK7BoIg5q4IORg5I0JullOuPZjDegxdWXaI5zbLXgKBDrmjRv+Z5AF6sygOeWM
	J2IrQYy1zo4dUKnGUTU4jiSS3CxquptbPEhkX1ASGD6Tj8xgTVpujA/serOeR6xP6TVVhDXQrjRTT
	P8b4qRfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJND-00000002kfT-1kWL;
	Sat, 12 Dec 2026 09:26:35 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJNA-00000002kdh-14m3
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 09:26:34 +0000
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad8cb4f;
	Sat, 12 Dec 2026 17:26:28 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: exynos-gsc: disable the IRQ before releasing m2m_dev
Date: Sat, 12 Dec 2026 17:26:27 +0800
Message-Id: <20261212092627.2751926-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26993444a03a1kunm3feb95b2110efd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQ0hKVhodQx5DGBhISU1MGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=BhHcNMV1nxoG47trGFB4H6PGS9UjayOiguC2i0ohGilongUulpKQDX2rg8fnAN9z9lAXgonbtrUWv+LMSrzlb5wSlB19FjaKmN2SfrlMKmNptUdWw2hp0enUK1L6mGNaOHLW6I5c/RR2eQh1SxhL0wOq9Jiiat9bEqrWqFKHeWs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=AaQGgkcFVJnEaDumYth7nS4toAnYLHnWIrr2jEENf20=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_012632_600672_65E087DD 
X-CRM114-Status: GOOD (  15.02  )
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

gsc_remove() releases the m2m device before the IRQ handler is gone.  Its
first statement is gsc_unregister_m2m_device(), which ends in
v4l2_m2m_release() freeing the struct v4l2_m2m_dev allocated by
v4l2_m2m_init() in gsc_probe().  The handler registered there with
devm_request_irq() is only released after gsc_remove() returns, when the
driver core runs devres_release_all().  An interrupt arriving in that window
runs gsc_irq_handler(); with ST_M2M_PEND set by gsc_m2m_device_run() it calls
v4l2_m2m_get_curr_priv(), which takes m2m_dev->job_spinlock on the freed
object.  The window is reachable while a stream is running and the device is
unbound or the module is removed.

A KASAN report for this path is included below; the freed object is the
v4l2_m2m_dev and the freeing stack is gsc_unregister_m2m_device() <-
gsc_remove().

Stop the handler at the top of gsc_remove(): disable the IRQ before
gsc_unregister_m2m_device().  The driver keeps using devm_request_irq(), so
the action is still released by devres_release_all() after gsc_remove()
returns.  disable_irq() keeps gsc_irq_handler() from being invoked in the
meantime and, when it actually disables the line, waits for a handler that
is already running (it calls synchronize_irq() internally), so no separate
synchronize_irq() call is needed.  The m2m device can then no longer be used
by the handler after v4l2_m2m_release() frees it, and no explicit free_irq()
is needed.  The rest of the teardown order is unchanged.

Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_DEBUG_LOCK_ALLOC=y).  The unpatched kernel reports the use-after-free
on every run (3/3); with this version applied the same test produces no
report (1/1), while the removal window was still widened with a kretprobe
and a fake interrupt was still injected into it; the IRQ is disabled, so
gsc_irq_handler() does not run.

A reproducer is available privately on request.

[   11.298277] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   11.298298] Read of size 1 at addr ffff88800bf04a30 by task sh/106
[   11.298322] CPU: 0 UID: 0 PID: 106 Comm: sh Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[   11.298354] Call Trace:
[   11.298360]  <IRQ>
[   11.298587]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[   11.298630]  gsc_irq_handler+0x108/0x1d0 [exynos_gsc]
[   11.298656]  ? __pfx_gsc_irq_handler+0x10/0x10 [exynos_gsc]
[   11.298681]  __handle_irq_event_percpu+0x110/0x430
[   11.298702]  handle_irq_event+0x54/0xc0
[   11.299619] Allocated by task 83:
[   11.299670]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   11.299708]  gsc_register_m2m_device+0x149/0x220 [exynos_gsc]
[   11.299734]  gsc_probe+0x45d/0x500 [exynos_gsc]
[   11.299996] Freed by task 106:
[   11.300044]  kfree+0x31f/0x500
[   11.300054]  gsc_unregister_m2m_device+0x25/0x40 [exynos_gsc]
[   11.300079]  gsc_remove+0x30/0xd0 [exynos_gsc]
[   11.300189] The buggy address is located 560 bytes inside of
[   11.300189]  freed 1024-byte region [ffff88800bf04800, ffff88800bf04c00)

 .../media/platform/samsung/exynos-gsc/gsc-core.c   |    5 +++++
 1 file changed, 5 insertions(+)
diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-core.c b/drivers/media/platform/samsung/exynos-gsc/gsc-core.c
index 084db7654..f1f6066f6 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-core.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-core.c
@@ -1204,6 +1204,11 @@ static void gsc_remove(struct platform_device *pdev)
 {
 	struct gsc_dev *gsc = platform_get_drvdata(pdev);
 	int i;
+	int irq;
+
+	irq = platform_get_irq(pdev, 0);
+	if (irq > 0)
+		disable_irq(irq);
 
 	gsc_unregister_m2m_device(gsc);
 	v4l2_device_unregister(&gsc->v4l2_dev);
-- 
2.43.0

