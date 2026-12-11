Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E15606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CHyXGna7;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eDk+ENCo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yA8rHODLQzjYA07q08g8Ag9SX+fOUwX2i7D0g5lpE9A=; b=CHyXGna7dccShD+mq2SVp5C4Tl
	QO830pkGFHkq2ZkStx5ugVX7Uhjoiz4GGenzeRHuem+M5pqC266t2sI+/OAieBIVBR0RMpyhnC7Q9
	H7P57xr4FmALgzk9RkPF2nO8VokeCGoG6lxvNPCaAVEng91gXscQc7Z2IbsL82KoSCwQjZQWevPDw
	7G8n7aTInLcaRl/rYtBxMSE/Y1KCjQV0UVCIdRHprOiO9sEvuSRPuZD70S66vGuOKYwDcK3YoXcXZ
	XZahk3Kpdz4q3LTN/MIBynXYW7rbKEu8E8PAQwOtXC4ZB3m5I+NWdj7cxmBP8MvrkacMMBrWmo8d0
	sQhjTIDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwbn-000000008rP-0MSv;
	Fri, 11 Dec 2026 09:08:07 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwbj-000000008q4-2hJU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:08:05 +0000
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7095cf577;
	Fri, 11 Dec 2026 17:07:58 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Mirela Rabulea <mirela.rabulea@nxp.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	imx@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: imx-jpeg: free the IRQ before releasing m2m_dev
Date: Fri, 11 Dec 2026 17:07:53 +0800
Message-Id: <20261211090753.2073660-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2645bf90303a1kunm645da05bced79
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT04aVk9CS0wfSB1PS0lPTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=eDk+ENCo6tNHQUh20aDiZerlyNbIYnT1hrs4t3RYNP9MsiB+YqM7/VXSNH9XObUtyU4XzYuekwzBxY0mOF/BHpTh5h91vMiwUP/w9MeJ5JXjnQ9IBDdmG+2T9ENxQBC8JdDRcg6fNLrFC/5De02M9fNYL/kuP49jcf3ZcFiLPeg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=yA8rHODLQzjYA07q08g8Ag9SX+fOUwX2i7D0g5lpE9A=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_010803_929374_A38FE055 
X-CRM114-Status: GOOD (  11.52  )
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

mxc_jpeg_remove() frees jpeg->m2m_dev with v4l2_m2m_release() while the
interrupt handler registered by mxc_jpeg_probe() is still installed.
Probe requests the IRQ with devm_request_irq(), so the action is only
removed by devres_release_all() after mxc_jpeg_remove() returns; the
remove path never calls devm_free_irq().  An interrupt delivered in that
window enters mxc_jpeg_dec_irq(), which calls v4l2_m2m_get_curr_priv() and
takes job_spinlock in the m2m_dev that v4l2_m2m_release() has already
freed.  The window is short in normal operation, which is why it has not
been seen without widening it in the test environment.

On 7.4-rc6 (292ac9b693fa) and on current mainline (07aa4b02beee) with the
unmodified mxc-jpeg module, unbinding the driver while an interrupt is
pending gives the KASAN report below: slab-use-after-free in
_raw_spin_lock_irqsave(), reading job_spinlock of the m2m_dev that
v4l2_m2m_init() allocated in mxc_jpeg_probe() and v4l2_m2m_release() freed
in mxc_jpeg_remove().  An excerpt is included below the --- line.

Free the interrupt before the object it uses: call devm_free_irq() after
video_unregister_device(), before v4l2_m2m_release().  devm_free_irq()
matches the same device, irq and dev_id that devm_request_irq() installed,
and free_irq() waits for a running handler to finish, so mxc_jpeg_dec_irq()
cannot run or be delivered after it returns.  It also drops the devres
entry, so the later devres_release_all() does not free the IRQ a second
time.  The change is one call in the remove path and takes no lock that
the driver holds at this point.

Fixes: 2db16c6ed72c ("media: imx-jpeg: Add V4L2 driver for i.MX8 JPEG Encoder/Decoder")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y) with the
unmodified mxc-jpeg module and a stub platform device that supplies MMIO, a
fake virq and a fake OF node; only the test environment was modified.  The
remove() window was widened with a kretprobe in the test environment only;
the driver source and the module under test were not changed.  Unbinding the
driver produces the report below in 3 of 3 boots without this patch.  With
the patch applied the same unbind gives no KASAN report and no warning in
1 of 1 boot, while the window was still widened and 4 interrupts were still
injected.  A reproducer is available privately on request.

[   11.191454] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   11.191474] Read of size 1 at addr ffff88800bd7f230 by task mxc_poc_kick/83
[   11.191497] CPU: 1 UID: 0 PID: 83 Comm: mxc_poc_kick Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[   11.191530] Call Trace:
[   11.191536]  <IRQ>
[   11.191713]  _raw_spin_lock_irqsave+0x3b/0x60
[   11.191770]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[   11.191815]  mxc_jpeg_dec_irq+0x6e/0x5f0 [mxc_jpeg_encdec]
[   11.192024]  </IRQ>
[   11.192444] Allocated by task 82:
[   11.192498]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   11.192540]  mxc_jpeg_probe+0x57c/0xb40 [mxc_jpeg_encdec]
[   11.192801] Freed by task 95:
[   11.192852]  kfree+0x31f/0x500
[   11.192863]  mxc_jpeg_remove+0x53/0x70 [mxc_jpeg_encdec]
[   11.192975]  which belongs to the cache kmalloc-1k of size 1024
[   11.192985]  freed 1024-byte region [ffff88800bd7f000, ffff88800bd7f400)

 drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c b/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
--- a/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
+++ b/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
@@ -3145,6 +3145,7 @@
 	mxc_jpeg_free_slot_data(jpeg);
 
 	video_unregister_device(jpeg->dec_vdev);
+	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), jpeg);
 	v4l2_m2m_release(jpeg->m2m_dev);
 	v4l2_device_unregister(&jpeg->v4l2_dev);
 	mxc_jpeg_detach_pm_domains(jpeg);
-- 
2.34.1

