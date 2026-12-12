Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443AD606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vX7fOEfk;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KdcB/tU6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9QXNZrYI7SP52D660LObqvm52jgPbVZYezxI8uOLahU=; b=vX7fOEfknHmg1Y0NrmXufl3N1S
	9s8tfXn0dJxoneAZhmaaNaAy5tJUG4VriMbSPABB/9t+T4Iei97Uci3TEOZ2skDBu42X6XwkK3snT
	owkbFdQjLsZj9AH5qA0LqOSj3SVzj0CpSHD8dIAB3bei6QqANwZnc57kXOiSYO63JfnP3aYhjlnC5
	loMwh/K7gt27PLMwZm0DBroueiCbYfS1GxZ/QT26osXBQfmgZ2fG41/uTYeYnFL6vcZSWEsQS/zHs
	2aaoModTwLCyzisvmsUr9FYfAumQhHiEzZHZdsrTt6MEASwSW6JE9mvMxHg2IF14lgQygpww04h2c
	bwpCpz9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcE0f-00000002QLP-1sZf;
	Sat, 12 Dec 2026 03:42:57 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcE0a-00000002QKN-047o
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:42:56 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a964932;
	Sat, 12 Dec 2026 11:42:48 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Michal Simek <michal.simek@amd.com>,
	linux-sound@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: xilinx: xlnx_spdif: init wait queue before the IRQ
Date: Sat, 12 Dec 2026 11:42:45 +0800
Message-ID: <20261212034247.2877183-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26858a04703a1kunm6bf60c041004a0
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSEpKVkMfGU9KSUtDTxlJT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	JKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=KdcB/tU6FkwZRIpD6dIXNjsXONotmXaTGozjVnYOEioKGNBUzokUbrgInoa+qjyw15Keow/gPpvdMn3QTUUD7qIN56YNxqy3D91zteS0N2KI+U+hWsR8bCSJreiWLx9gfIXg6AHu3AEcb1KHbVq4vNhkfatXG9Pp0t9ekPG4HUk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=9QXNZrYI7SP52D660LObqvm52jgPbVZYezxI8uOLahU=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_194254_171530_564F3D34 
X-CRM114-Status: GOOD (  17.31  )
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

xlnx_spdif_probe() requests the receive interrupt handler before it
initializes the wait queue that handler wakes:

	ret = devm_request_irq(dev, ret, xlnx_spdifrx_irq_handler, 0,
			       "XLNX_SPDIF_RX", ctx);
	if (ret)
		return ret;
	init_waitqueue_head(&ctx->chsts_q);

ctx comes from devm_kzalloc_obj(), so chsts_q is all zero until
init_waitqueue_head() runs.  Once devm_request_irq() has returned the
action is installed and unmasked, so an interrupt arriving in that
window runs xlnx_spdifrx_irq_handler() with an uninitialized queue.
The handler calls wake_up_interruptible(&ctx->chsts_q) when the device
reports a channel-status change, and __wake_up_common() dereferences
chsts_q.head.next, which is still NULL, at address 0.

A device that reports a channel-status change right after probe starts,
for example because its interrupt enable and status were left set by
the bootloader or a previous kernel, turns this into a NULL pointer
dereference in interrupt context.

Trace from a v7.3 KASAN test kernel, driver module built from unmodified
v7.3 source.  A test module registers the platform device, keeps the status
register reporting a channel-status change, and delivers the interrupt
through the IRQ core while probe is held after devm_request_irq().  The
interrupt is raised from a kernel thread in the test, so the frames below
show the injection path; the same test run with the interrupt raised from
hardirq context ends in "Kernel panic - not syncing: Fatal exception in
interrupt":

  BUG: spinlock bad magic on CPU#1, repro/79
   lock: 0xffff88800af7bd58, .magic: 00000000, .owner: <none>/-1...
  Call Trace:
   <TASK>
   _raw_spin_lock_irqsave+0x48/0x60
   __wake_up+0x21/0x60
   xlnx_spdifrx_irq_handler+0x88/0xa0 [snd_soc_xlnx_spdif]
   __handle_irq_event_percpu+0x115/0x430
   handle_simple_irq+0xdf/0x100
   handle_irq_desc+0x60/0x80
   generic_handle_irq_safe+0x4c/0x60
   fire_fn+0xe1/0x180 [spdif_stim]
   </TASK>
  BUG: KASAN: null-ptr-deref in __wake_up_common+0x62/0x110
  Read of size 8 at addr 0000000000000000 by task repro/79
  BUG: kernel NULL pointer dereference, address: 0000000000000000

chsts_q is at context + 32 and its head.next at context + 96; both are zero
until init_waitqueue_head() runs.

Move init_waitqueue_head() before devm_request_irq().  The queue is the
only state the handler touches that is not set up earlier; it does not
depend on any later probe step, and the failure path needs no change
because init_waitqueue_head() cannot fail.

Fixes: b1d2a4cca20c ("ASoC: xlnx: add SPDIF audio driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 sound/soc/xilinx/xlnx_spdif.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, the driver
built from unmodified v7.3 source and a test module registering the platform
device: the report above appeared in 4/4 runs.  With this patch applied, the
same test produced no report in 1/1 run and the handler returned normally.
On v7.3 the patched driver builds with no new warnings with W=1, checkpatch
--strict is clean, and the patch applies to master b3b75d4f18c4.

A reproducer is available privately on request.

diff --git a/sound/soc/xilinx/xlnx_spdif.c b/sound/soc/xilinx/xlnx_spdif.c
index 9fdafd45c381..c3ecc90de47f 100644
--- a/sound/soc/xilinx/xlnx_spdif.c
+++ b/sound/soc/xilinx/xlnx_spdif.c
@@ -266,13 +266,14 @@ static int xlnx_spdif_probe(struct platform_device *pdev)
 		if (ret < 0)
 			return ret;
 
+		init_waitqueue_head(&ctx->chsts_q);
+
 		ret = devm_request_irq(dev, ret,
 				       xlnx_spdifrx_irq_handler,
 				       0, "XLNX_SPDIF_RX", ctx);
 		if (ret)
 			return ret;
 
-		init_waitqueue_head(&ctx->chsts_q);
 		dai_drv = &xlnx_spdif_rx_dai;
 	}
 

