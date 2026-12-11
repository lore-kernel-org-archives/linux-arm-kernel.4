Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 681BD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dslhaVC5;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=VX+wTKvk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hc6zu/WjSlJP1tjpSxE5d4s2eZlTwRuEIphTZuCMRnE=; b=dslhaVC5RvxDlK+duA9TrmIZIF
	HjK+DxlpYzmS1Kgy5mEtYfpaCvywcK9LHaNsgS7KUsa/x4YQ1Y+Sxwcmxz00dtg3iQkbjgyaW35KN
	yBVepTiMVmulcPpiH5RZvz3H6uYHdKPAuIH8zMl8slHJDFKrD1Uye54n9hNZsY5GwwLeA0A3O4Ydl
	bL7CVXt+/U3mN5aW6CW4FA+tYyze+NtLZtdAH6n45fitedM99m/MmpIOKwCDwkK4aGU0GOQpBXXMo
	tLG5RcwhvKHT27qCt+Uot/pl/CIPBVvaaKDEuk1s51jo7gXIVdAtwn+1UaOBsxBcqenfZKgIDlUR0
	if1WdqfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwiD-00000000BzU-1LUE;
	Fri, 11 Dec 2026 09:14:45 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwi8-00000000BxN-2u1M;
	Fri, 11 Dec 2026 09:14:43 +0000
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70961a2fb;
	Fri, 11 Dec 2026 17:14:36 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: pisp-be: free the IRQ only after the queue is torn down
Date: Fri, 11 Dec 2026 17:14:34 +0800
Message-Id: <20261211091434.2078348-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26462091a03a1kunm6ae9767acf463
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaS09NVk1JGExNS05ITUMYSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=VX+wTKvkOHLqKPrDCLuC5K+8upA9kzgshh0ONXTVnSl5+r/v0gVMOBGm7JkQ5usA9vmKiju8DGOFK+mfMPzRwJyTrZVjN1QoE1dJ+H70aOXKZKQFCJCmObN5DrfUaz9uz7gTny5UfVA/CweaHQJpYif/r+rqoGpz67cnIjB49hg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=hc6zu/WjSlJP1tjpSxE5d4s2eZlTwRuEIphTZuCMRnE=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_011441_578336_BBC52B22 
X-CRM114-Status: GOOD (  16.42  )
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

pispbe_remove() calls pispbe_destroy_devices(), which frees pispbe->config
with dma_free_coherent() as its first action.  The interrupt handler
installed by pispbe_probe() with devm_request_irq(..., pispbe_isr, ...) is
still registered at that point: it is only removed by devres_release_all(),
which runs after pispbe_remove() returns.  An interrupt delivered in that
window enters pispbe_isr(), which calls pispbe_schedule(); that takes the
next job from the job queue, and pispbe_queue_job() reads job->config,
memory that dma_free_coherent() has already returned to the page allocator.
The window is short in normal operation, which is why it has not been seen
without widening it in the test environment.

On 7.4-rc6 (292ac9b693fa) and on current mainline (07aa4b02beee) with the
unmodified pisp-be module, unbinding the driver while a queued job and an
in-flight job exist gives the KASAN use-after-free below; an excerpt is
included after the --- line.

The interrupt handler cannot be removed before the teardown instead: while
the video nodes are being destroyed, pispbe_node_stop_streaming() calls
vb2_wait_for_all_buffers(), and the buffers still in flight are only
completed by pispbe_isr().  Unregistering the IRQ first would leave that
wait with nobody to complete the buffers, and remove() would never return.
So keep the handler registered while the video nodes are torn down, and
unregister it right before the config buffers are freed: the node loop in
pispbe_destroy_devices() runs first, then devm_free_irq(), then
dma_free_coherent().  free_irq() waits for a running handler to finish, so
pispbe_isr() can neither run nor be delivered after devm_free_irq() returns;
it also releases the devres entry, so the later devres_release_all() does
not free the IRQ a second time.  Both callers of pispbe_destroy_devices(),
pispbe_remove() and the probe error path, are covered by the same call, and
no lock order or data structure is changed.

Fixes: 12187bd5d4f8 ("media: raspberrypi: Add support for PiSP BE")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y) with the
unmodified pisp-be module and a stub platform device that supplies MMIO, a
fake virq and a fake clock; only the test environment was modified.  The
remove() window was widened with a kretprobe in the test environment only;
the driver source and the module under test were not changed.  Unbinding
the driver produces the report below in 3 of 3 boots without this patch.
With the patch applied the same unbind produces no KASAN report and
remove() completes in 2 of 2 boots, while the window was still widened and
the fake interrupt was still injected.  A reproducer is available privately
on request.

[    9.014927] BUG: KASAN: use-after-free in pispbe_schedule+0x249/0x390 [pisp_be]
[    9.014951] Read of size 4 at addr ffff88800c5041c8 by task pispbe_env_kick/79
[    9.015153]  pispbe_schedule+0x249/0x390 [pisp_be]
[    9.015177]  pispbe_isr+0x1bf/0x2b0 [pisp_be]

 .../media/platform/raspberrypi/pisp_be/pisp_be.c   | 24 ++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
index 8fb723029..fbb8bbae7 100644
--- a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
+++ b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
@@ -1590,14 +1590,6 @@ static int pispbe_init_devices(struct pispbe_dev *pispbe)
 
 static void pispbe_destroy_devices(struct pispbe_dev *pispbe)
 {
-	if (pispbe->config) {
-		dma_free_coherent(pispbe->dev,
-				  sizeof(struct pisp_be_tiles_config) *
-					PISP_BE_NUM_CONFIG_BUFFERS,
-				  pispbe->config,
-				  pispbe->config_dma_addr);
-	}
-
 	dev_dbg(pispbe->dev, "Unregister from media controller\n");
 
 	v4l2_device_unregister_subdev(&pispbe->sd);
@@ -1611,6 +1603,16 @@ static void pispbe_destroy_devices(struct pispbe_dev *pispbe)
 		mutex_destroy(&pispbe->node[i].queue_lock);
 	}
 
+	devm_free_irq(pispbe->dev, pispbe->irq, pispbe);
+
+	if (pispbe->config) {
+		dma_free_coherent(pispbe->dev,
+				  sizeof(struct pisp_be_tiles_config) *
+					PISP_BE_NUM_CONFIG_BUFFERS,
+				  pispbe->config,
+				  pispbe->config_dma_addr);
+	}
+
 	media_device_cleanup(&pispbe->mdev);
 	v4l2_device_unregister(&pispbe->v4l2_dev);
 }
-- 
2.34.1

