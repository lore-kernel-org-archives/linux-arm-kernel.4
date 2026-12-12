Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08975606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D7PYRpxL;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=D7ODpF2m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lPyofjfBx11GovwteTVlhIycPvv+bz9qmytVZCN84nA=; b=D7PYRpxL4fTVunNa+bohApVxra
	nAUlC/nHFV4gLgOQubWlLfPjfMdhcsf15ZXM9uHlvPEo7m9QbXUEs6G1tzmkR021th2Cfer27bKDU
	jrbWrPOyxqsbsczBxZ3WCf6/vx0RyPoHnb3q3HWpOSm8ra3ipfND2RBwn4bM4fGkhneZa3GEiQL+r
	9VTFgbRVGi02epmvUHAgHf6GY3qr34LxKdBE05I/t8Q22I7DpxLLFonaWLbZEwgIaav/TurRQlC10
	OcslaCQ2exgPJioc0fVs3QFD3CNFQt39qtgZGNpwOYOON1GJEBs+vvKN/QVQo4bQ5J3ouvRV3uH6A
	0IKjUxDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEwa-00000002UvU-07HW;
	Sat, 12 Dec 2026 04:42:48 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEwW-00000002UuI-2FMG
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:42:47 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa23e8d;
	Sat, 12 Dec 2026 12:42:41 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Frank Li <Frank.Li@kernel.org>,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Masahiro Yamada <yamada.masahiro@socionext.com>,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: uniphier-mdmac: init channel before requesting IRQ
Date: Sat, 12 Dec 2026 12:42:38 +0800
Message-ID: <20261212044239.2937843-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2688f74b003a1kunm0064476710358f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSh0aVk5CH0keHklDHRpLS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=D7ODpF2my7w4y+BppafoI+vLKhSrsiHoFeIC25qJetYXpg+uOmA1Q8labx1Kp+6FbMZEK1gZm10S1wFmmmTx95FWgR10YsAwiQwQb/X2aGTApQlt0S3qnl2ctMWfPJ0ZGv9FVLga0A8N3k7N9ga7YZUVqEa5v8sbSs6p7Uji4uw=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=lPyofjfBx11GovwteTVlhIycPvv+bz9qmytVZCN84nA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_204245_802776_5D3AB877 
X-CRM114-Status: GOOD (  13.95  )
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

uniphier_mdmac_chan_init() calls devm_request_irq() for the channel
interrupt (drivers/dma/uniphier-mdmac.c:365, master 07aa4b02beee)
before mc->reg_ch_base is assigned (:371) and before vchan_init()
initializes mc->vc.lock (:375).  __setup_irq() puts the new action on
the shared action chain and enables the interrupt line before it
returns (kernel/irq/manage.c irq_startup() and *old_ptr = new), so an
interrupt asserted on the line while devm_request_irq() is still in
progress runs uniphier_mdmac_interrupt() with mc->vc.lock all zeros
and mc->reg_ch_base == NULL.  The handler takes spin_lock(&mc->vc.lock)
unconditionally (:182) and then reads mc->reg_ch_base +
UNIPHIER_MDMAC_CH_IRQ_DET (:184), which dereferences address 0x1c.

 BUG: kernel NULL pointer dereference, address: 000000000000001c
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI
 CPU: 1 UID: 0 PID: 83 Comm: sh Tainted: G           O        7.3.0
 RIP: 0010:uniphier_mdmac_interrupt+0x3f/0x250 [uniphier_mdmac]
 CR2: 000000000000001c
 Call Trace:
  <TASK>
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100
  ...
  </TASK>

mc is one of the channels of mdev, which comes from
devm_kzalloc_flex() and is zeroed, so both fields are zero during the
window.  Some channels share a single interrupt line and every channel
line is requested with IRQF_SHARED, so an interrupt asserted on such a
line during probe hits the window.

uniphier_mdmac_chan_init() only depends on mdev, mdev->reg_base and
mdev->ddev, all of which are ready before it is called, so initialize
mc->mdev, mc->reg_ch_base, mc->chan_id, mc->vc.desc_free and call
vchan_init() first, and request the IRQ last.  If devm_request_irq()
fails after vchan_init(), the channel has not been registered with
dma_async_device_register() yet, so no additional rollback is needed;
irq and memory are released by devres as before.

Fixes: 32e74aabebc8 ("dmaengine: uniphier-mdmac: add UniPhier MIO DMAC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep,
CONFIG_UNIPHIER_MDMAC=m, with the driver module built from unmodified
sources.  The natural window is only the few microseconds between
__setup_irq() and the assignments above, so the test widens it: a test
module arms a kretprobe that busy-waits 3 s in register_irq_proc (the
tail of devm_request_irq()), a stub module registers a platform device
named "uniphier-mio-dmac" backed by a reserved RAM page so the driver
probes, and another stub raises a private virtual IRQ from process
context on a second CPU while the probe thread is held, as an asserted
interrupt on the shared line would.  With the unmodified driver the
handler crashed as shown above in 6/6 runs.  With this patch applied,
the handler ran through the same window without an oops in 1/1 run;
the injection stub itself produces two unrelated warnings in this
setup (kernel/irq/handle.c:214 "handler enabled interrupts" and
entry-common.h:292 "syscall left IRQs disabled"), which are absent
without the stub.  The order is unchanged on master
07aa4b02beee, where the patch applies; checkpatch --strict is clean.

A reproducer is available privately on request.

 drivers/dma/uniphier-mdmac.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/uniphier-mdmac.c b/drivers/dma/uniphier-mdmac.c
index a5e38879dd54..4074a3cc77a5 100644
--- a/drivers/dma/uniphier-mdmac.c
+++ b/drivers/dma/uniphier-mdmac.c
@@ -362,11 +362,6 @@ static int uniphier_mdmac_chan_init(struct platform_device *pdev,
 	if (!irq_name)
 		return -ENOMEM;
 
-	ret = devm_request_irq(dev, irq, uniphier_mdmac_interrupt,
-			       IRQF_SHARED, irq_name, mc);
-	if (ret)
-		return ret;
-
 	mc->mdev = mdev;
 	mc->reg_ch_base = mdev->reg_base + UNIPHIER_MDMAC_CH_OFFSET +
 					UNIPHIER_MDMAC_CH_STRIDE * chan_id;
@@ -374,7 +369,10 @@ static int uniphier_mdmac_chan_init(struct platform_device *pdev,
 	mc->vc.desc_free = uniphier_mdmac_desc_free;
 	vchan_init(&mc->vc, &mdev->ddev);
 
-	return 0;
+	ret = devm_request_irq(dev, irq, uniphier_mdmac_interrupt,
+			       IRQF_SHARED, irq_name, mc);
+
+	return ret;
 }
 
 static int uniphier_mdmac_probe(struct platform_device *pdev)
-- 
2.43.0


