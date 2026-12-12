Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE68606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 08:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b0Sln7cR;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eBzeWomz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lCmv01/iZYPuJa5q12IVAHs2h8ULFkl6/0R9M68xRao=; b=b0Sln7cRaa+vdb
	ACCyRHg1ldKBVjKbYrEkxXTPHvG0UsFX/+RAE4buVAqrPhNVv8R3Kju/8/PF9soTK/16aiDUpNFKL
	BaUDccZUrKV8QGzvSeOrohUfeXoIpmacrYM+XFIfNM9L2g8+YcmppmSf3g3eSO8+BN3DSeb198kFY
	I+dMP/Mg1epU0A3zYEACBkpyxQVkCtmmY82uNuTfZARvIAxVrvvE/89pLdJDeucnR2Cvg+7oDWQ3z
	if6qpBU/lYwjXPGDX30Dre7JEEHAkbvhN7ykqn8094jiB3w4sLxBUgZNi2eE1i6O1kYCfC6OCRc5r
	oCgRYUeMrFyi/9wM5d2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIkT-00000002igg-2CeM;
	Sat, 12 Dec 2026 08:46:33 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIkO-00000002ifM-3YJJ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 08:46:31 +0000
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad15cf3;
	Sat, 12 Dec 2026 16:46:19 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Mirela Rabulea <mirela.rabulea@nxp.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	imx@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH v2] media: imx-jpeg: disable the IRQ before freeing the slot data
Date: Sat, 12 Dec 2026 16:45:57 +0800
Message-Id: <20261212084557.2719366-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axwN7lMS5LpxJk0d@SMW015318>
References: <axwN7lMS5LpxJk0d@SMW015318>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2696e80ab03a1kunmec9b648f10efd7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTRpNVkMdTU0fHkhPQx9DQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=eBzeWomzKNWJp3rT1U/ki1VsNTN+Igte7keOU6SdoyoEPh3wB1NZaU3abPuPKhRIv4q5n6MjuV57DzJ7bVCndc9zdY8ji/GcqSj1gVDKg6EPbdttCtWJXFl0nY70mpHYWSXD0q0ztz84oChzv1CtmNUkUPzbr2/3EjITpK168N0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=lCmv01/iZYPuJa5q12IVAHs2h8ULFkl6/0R9M68xRao=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_004629_793770_AA9F9C34 
X-CRM114-Status: GOOD (  17.07  )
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

mxc_jpeg_remove() frees the slot data with mxc_jpeg_free_slot_data()
while the interrupt handler registered by mxc_jpeg_probe() is still
installed.  Probe requests the IRQ with devm_request_irq(), so the action
is only removed by devres_release_all() after mxc_jpeg_remove() returns.
An interrupt delivered in that window enters mxc_jpeg_dec_irq(), which
calls v4l2_m2m_get_curr_priv() and takes job_spinlock in the m2m_dev that
v4l2_m2m_release() has already freed.

Disable the IRQ at the beginning of mxc_jpeg_remove(), before
mxc_jpeg_free_slot_data().  disable_irq() prevents mxc_jpeg_dec_irq()
from being invoked and waits for a handler that is already running, so
the slot data can no longer be accessed by the handler.  The IRQ stays
owned by devm_request_irq() and is released later by
devres_release_all(), so no explicit free_irq() is needed.

Fixes: 2db16c6ed72c ("media: imx-jpeg: Add V4L2 driver for i.MX8 JPEG Encoder/Decoder")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Changes in v2:
- Disable the IRQ before freeing the slot data instead of calling
  devm_free_irq() from mxc_jpeg_remove(), as suggested.
- Keep the IRQ owned by devm_request_irq(); it is released by devres.

On the hardware question: the report was produced with the remove window
widened in the test environment, so this is a cheap ordering guarantee
rather than a behaviour change.  A devm version of
video_unregister_device() and the other teardown helpers would make this
kind of driver simpler; that is V4L2 core work and is out of scope for
this patch.

Test notes:
- QEMU, Linux 7.4.0-rc6, CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y; the
  mxc-jpeg driver is unmodified, a stub platform device supplies MMIO, a
  fake virq and a fake OF node.
- The removal window is widened with a kretprobe in the test environment
  only, and four fake interrupts are injected into it.
- Without the patch the same unbind gives the report below in 3 of 3
  boots.  With this version the window is still widened and the four
  interrupts are still injected in 1 of 1 run, but no KASAN report and no
  warning appears; the interrupts are discarded because the IRQ is
  disabled.  Probe and unbind complete normally.
- A reproducer is available privately on request.

[   11.191454] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   11.191474] Read of size 1 at addr ffff88800bd7f230 by task reproducer/83
[   11.191497] CPU: 1 UID: 0 PID: 83 Comm: reproducer Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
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

 drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c |   5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c b/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
index 6054cd595..da65abf89 100644
--- a/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
+++ b/drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c
@@ -3141,6 +3141,11 @@ static const struct dev_pm_ops	mxc_jpeg_pm_ops = {
 static void mxc_jpeg_remove(struct platform_device *pdev)
 {
 	struct mxc_jpeg_dev *jpeg = platform_get_drvdata(pdev);
+	int irq;
+
+	irq = platform_get_irq(pdev, 0);
+	if (irq > 0)
+		disable_irq(irq);
 
 	mxc_jpeg_free_slot_data(jpeg);
 
-- 
2.34.1

