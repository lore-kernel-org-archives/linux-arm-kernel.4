Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11C0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xl1P9Fx8;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eCjU7xMO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oHWgK/vGTZU1vN74jTJJyF1HHAJLcVrFFMJ1Y2EJ49M=; b=Xl1P9Fx8DfESixcjh4ZiYt5MDc
	oxdttkXi++uA8EPLhG5WK2m+ru6VnN2oTA9kBb0kaofv7uS8xtp4G8Zapgfc13TpXblmIGAA8vVOD
	ZwVE5zYsRsBItuTYm888iX10/YFeZ4dEdMueV2LQ24e73tjub71LNjo+HjCJexJFzRg0G8K9Bkh96
	19eZMzBpZsyPt7ChyNx5UyAZMzDqJQPgjzNbOK2Aa97brRjOw/BuSnw5spK2QcNXX0gL0MVeJK3IV
	8YzcbEv5DSOi+ySe8LL26ybpH9C/pUfaJwvK444YLvtrZDtK4HFnw4LpWM+2Hb2Sv7w0IKQlP+MWD
	JoNa7Ilg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcE4g-00000002QYX-40dI;
	Sat, 12 Dec 2026 03:47:07 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcE4b-00000002QXz-27z4
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:47:04 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9726aa;
	Sat, 12 Dec 2026 11:46:57 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
	Vinod Koul <vkoul@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org
Cc: Frank Li <Frank.Li@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: st_fdma: request the IRQ after slim_rproc init
Date: Sat, 12 Dec 2026 11:46:55 +0800
Message-ID: <20261212034656.2882414-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2685c6cc203a1kunmbb3ca0e21007e8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSExJVhofQx8dTB0aSU0ZTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=eCjU7xMO2/JlSmXaIDflsfXi/vAV35ZDuDCCf/f4xqHXy576GuZz3yiLRfN1SmdOyo+wkMpI3HXietLz+8TRtww/rIBSX8dM7IYHFS2o3a4Gu+cJbc5buI2Ro5dMJpgE0vi0V2ksQfxeG46TB4O+NAYiM81OFbizbdBvnGIUYps=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=oHWgK/vGTZU1vN74jTJJyF1HHAJLcVrFFMJ1Y2EJ49M=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_194701_794334_1BEC76D9 
X-CRM114-Status: GOOD (  18.70  )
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

st_fdma_probe() publishes the interrupt handler before the state that the
handler reads exists.  devm_request_irq() is called at
drivers/dma/st_fdma.c:772, while fdev->slim_rproc is assigned at :779 and
each fchan->fdev in the loop starting at :791.  fdev comes from
devm_kzalloc_obj() (:749) and stays zeroed until then.

No IRQF_NO_AUTOEN is passed, so __setup_irq() starts the interrupt line
and installs the action before request_threaded_irq() returns
(kernel/irq/manage.c:1773 irq_startup(), :1796 *old_ptr = new).  An
interrupt that arrives in that window runs st_fdma_irq_handler() against
the zeroed device.  Its first access is
fdma_read(fdev, FDMA_INT_STA_OFST), which drivers/dma/st_fdma.h:166
expands to readl((fdev)->slim_rproc->peri + 0xFD0), so the handler
dereferences slim_rproc before looking at anything else.  An interrupt
that arrives after :779 but before :791 reaches the same kind of
dereference through fchan->fdev in fchan_read().  Either way the fault is
in interrupt context and panics the machine.

Trace from the unmodified driver on a v7.3 KASAN test kernel:

 BUG: KASAN: null-ptr-deref in st_fdma_irq_handler+0x56/0x4e0 [st_fdma]
 Read of size 8 at addr 0000000000000040 by task repro/80
 Call Trace:
  <IRQ>
  st_fdma_irq_handler+0x56/0x4e0 [st_fdma]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100
  irq_sim_handle_irq+0x165/0x170
  </IRQ>
 BUG: kernel NULL pointer dereference, address: 0000000000000040
 RIP: 0010:st_fdma_irq_handler+0x56/0x4e0 [st_fdma]
 Kernel panic - not syncing: Fatal exception in interrupt

0x40 is the offset of peri in struct st_slim_rproc, and the faulting
instruction reads that field first (mov 0x40(%rbx),%rax with rbx zero)
before it loads FDMA_INT_STA_OFST from the result.

Move platform_get_irq() and devm_request_irq() after the slim rproc
allocation and the channel loop, so the handler is only published once
everything it dereferences is set up.  Both new failure paths jump to
err_rproc, which releases the slim rproc and the channels; the channel
list and the vchan state have been initialised by then, so st_fdma_free()
only acts on set-up objects.

A reproducer is available privately on request.

Fixes: 6b4cd727eaf1 ("dmaengine: st_fdma: Add STMicroelectronics FDMA engine driver support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/dma/st_fdma.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
st_fdma built as a module from the unmodified v7.3 source.  A kprobe held
the probe thread for 3 s right after request_threaded_irq() and an
interrupt was injected into that window: the handler dereferenced the
zeroed fdev->slim_rproc in 3/3 runs, RIP st_fdma_irq_handler+0x56, CR2
0x40, ending in "Fatal exception in interrupt".  With this patch applied
the same injection ran 28 times inside the window and the driver probed to
completion in 1/1 run, with no warning and no panic.  The test kernel has
CONFIG_REMOTEPROC unset, so the module was linked against a small stub
providing st_slim_rproc_alloc(), st_slim_rproc_put(), rproc_boot() and
rproc_shutdown(), and the device was provided by a test module; the driver
source itself was not modified.  On master only git am and checkpatch
--strict were run.

diff --git a/drivers/dma/st_fdma.c b/drivers/dma/st_fdma.c
index a82058e27aa4..6400a492a489 100644
--- a/drivers/dma/st_fdma.c
+++ b/drivers/dma/st_fdma.c
@@ -765,17 +765,6 @@ static int st_fdma_probe(struct platform_device *pdev)
 	fdev->drvdata = drvdata;
 	platform_set_drvdata(pdev, fdev);
 
-	fdev->irq = platform_get_irq(pdev, 0);
-	if (fdev->irq < 0)
-		return -EINVAL;
-
-	ret = devm_request_irq(&pdev->dev, fdev->irq, st_fdma_irq_handler, 0,
-			       dev_name(&pdev->dev), fdev);
-	if (ret) {
-		dev_err(&pdev->dev, "Failed to request irq (%d)\n", ret);
-		goto err;
-	}
-
 	fdev->slim_rproc = st_slim_rproc_alloc(pdev, fdev->fw_name);
 	if (IS_ERR(fdev->slim_rproc)) {
 		ret = PTR_ERR(fdev->slim_rproc);
@@ -793,6 +782,19 @@ static int st_fdma_probe(struct platform_device *pdev)
 		vchan_init(&fchan->vchan, &fdev->dma_device);
 	}
 
+	fdev->irq = platform_get_irq(pdev, 0);
+	if (fdev->irq < 0) {
+		ret = -EINVAL;
+		goto err_rproc;
+	}
+
+	ret = devm_request_irq(&pdev->dev, fdev->irq, st_fdma_irq_handler, 0,
+			       dev_name(&pdev->dev), fdev);
+	if (ret) {
+		dev_err(&pdev->dev, "Failed to request irq (%d)\n", ret);
+		goto err_rproc;
+	}
+
 	/* Initialise the FDMA dreq (reserve 0 & 31 for FDMA use) */
 	fdev->dreq_mask = BIT(0) | BIT(31);
 

