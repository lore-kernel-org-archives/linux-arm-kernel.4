Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99972606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ffK6/djU;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=UU2LjSlS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=enptkCBbgaYuQGBeCz4kHur9aTPUhPKoRsmfxI4zJY0=; b=ffK6/djU2465aU7ywDxj4yKOUy
	FsTrJknAh6VCWmA4GM5DGINpGi8WsFSX42yE4foZus53y4VqFUF7wzUtYJOMlaKj2YcGwYqYlvFF2
	9Nsp2Rqffz/ytvV8llDpqk+DZJXkz1hSVZfRTU8NZZxaQrGuOaq5q3kO9VSa83VYWjITm78E6whWj
	jXS3AutvR0FKQa8eT0D+vTdkPaFs8MAHMgx2IcjtJDA2F6NF50Ve/PAtiP7OvBKKdPCPfSeRnb4GO
	/aQZ7FyJsaFmIK+dvNxu3F2blcDi1G95XDoXhz07dl+CY6Td+Jqy7N4ViLrJWGIXYjlp/z+CMUjBZ
	tm3mHrBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Fy-00000001nhd-3wQG;
	Fri, 11 Dec 2026 19:26:14 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Fv-00000001ng3-2zB6;
	Fri, 11 Dec 2026 19:26:13 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2d33db;
	Sat, 12 Dec 2026 03:26:08 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	linux-kernel@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] mailbox: bcm2835: fix NULL deref in IRQ handler during probe
Date: Sat, 12 Dec 2026 03:26:05 +0800
Message-ID: <20261211192607.2249341-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26691e9e703a1kunm14a3a567eca7e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZS0gYVh8dHh0aS0xCQxpOQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=UU2LjSlSscQbC7leEbPiis/lzwbNhkJ83l3G3eqwvWz0aHHiZiewtSoBn5RvY6FigHnYMth8wlVI+rY2GtI8J1OuumZJDp4y0V9qxld5Wys9vX/wuN9CZ9CEGgv+sULju0/HRpdVpduX+6+tX7Hm5zIs5wlHfC/GGE9nWmSxa4k=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=enptkCBbgaYuQGBeCz4kHur9aTPUhPKoRsmfxI4zJY0=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_112611_970501_A02DCEC5 
X-CRM114-Status: GOOD (  16.79  )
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

bcm2835_mbox_probe() calls devm_request_irq() at
drivers/mailbox/bcm2835-mailbox.c:159 and allocates
mbox->controller.chans at :170 (master b3b75d4f18c4).  The request passes
IRQF_NO_SUSPEND but not IRQF_NO_AUTOEN, so __setup_irq()
(kernel/irq/manage.c:1771) starts the line before devm_request_irq()
returns and the handler can run while probe is still between the two
statements.

bcm2835_mbox_irq() takes &mbox->controller.chans[0] (:70) and hands it
to mbox_chan_received_data() (:75), which dereferences chan->cl
(drivers/mailbox/mailbox.c:152).  chans is NULL in that window, so the
first access is a read of struct mbox_chan.cl at offset 16 of a NULL
pointer:

 BUG: KASAN: null-ptr-deref in mbox_chan_received_data+0x1c/0x50
 Read of size 8 at addr 0000000000000010 by task repro/85
 Call Trace:
  <TASK>
  mbox_chan_received_data+0x1c/0x50
  bcm2835_mbox_irq+0x8b/0xe0 [bcm2835_mailbox]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_level_irq+0x120/0x250
  handle_irq_desc+0x60/0x80
  ...
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000010
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

The interrupt is level-triggered and probe neither clears the pending
message nor the receive enable bit, so the window is reached when the
firmware or a previous kernel (kexec) leaves MAIL0_CNF bit0 set and a
message in the FIFO before the driver binds.  Nothing on the path checks
chans, the controller registration or chan->cl; the MAIL0_STA
FIFO-not-empty test (:72) is the condition that lets the handler
proceed, not a guard, and probe and the handler share no lock.  A driver
binding is required, so an unprivileged user cannot reach this.

Moving the allocation earlier is not enough on its own: chan->cl is set
only by __mbox_bind_client() (drivers/mailbox/mailbox.c:367), and no
client can bind before devm_mbox_controller_register() at :174, so cl is
NULL for the whole window wherever chans is allocated.  Clear MAIL0_CNF,
which gates the receive interrupt, before the handler is installed - the
write bcm2835_shutdown() already does at :106 - and move the chans
allocation and the rest of the controller setup ahead of
devm_request_irq().  bcm2835_startup() (:97) enables the interrupt again
once a client is bound, and by then cl is set.

Fixes: 0bae6af6d704 ("mailbox: Enable BCM2835 mailbox support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/mailbox/bcm2835-mailbox.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
bcm2835-mailbox module built out of tree from an unmodified v7.3 source
and bound to a stub platform device.  A kretprobe held the probe for 3 s
right after request_threaded_irq(); inside that window a stub kernel
thread called generic_handle_irq() on the line, the same path into the
driver as a hard interrupt (handle_level_irq -> handle_irq_event ->
__handle_irq_event_percpu -> action->handler).  The report above appeared
in 4/4 runs.  With this patch the same test gave no report in 2/2 runs
(the stub observed MAIL0_CNF cleared by the driver and did not deliver).
The two failure returns left in probe (the chans allocation and
devm_request_irq) both unwind through devm; no new resource needs to be
released by hand.  checkpatch --strict reports 0 errors, 0 warnings and
1 check (the alignment of the moved devm_request_irq() continuation
line), the same check checkpatch reports on the unmodified file.  The
order is the same on master b3b75d4f18c4, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/mailbox/bcm2835-mailbox.c b/drivers/mailbox/bcm2835-mailbox.c
index 0ca75c378a60..8098371e1545 100644
--- a/drivers/mailbox/bcm2835-mailbox.c
+++ b/drivers/mailbox/bcm2835-mailbox.c
@@ -155,11 +155,7 @@ static int bcm2835_mbox_probe(struct platform_device *pdev)
 
 	spin_lock_init(&mbox->lock);
 	mbox->regs = regs;
-
-	ret = devm_request_irq(dev, irq, bcm2835_mbox_irq,
-			IRQF_NO_SUSPEND, dev_name(dev), mbox);
-	if (ret)
-		return ret;
+	writel(0, mbox->regs + MAIL0_CNF);
 
 	mbox->controller.txdone_poll = true;
 	mbox->controller.txpoll_period = 5;
@@ -172,6 +168,11 @@ static int bcm2835_mbox_probe(struct platform_device *pdev)
 	if (!mbox->controller.chans)
 		return -ENOMEM;
 
+	ret = devm_request_irq(dev, irq, bcm2835_mbox_irq,
+			IRQF_NO_SUSPEND, dev_name(dev), mbox);
+	if (ret)
+		return ret;
+
 	return devm_mbox_controller_register(dev, &mbox->controller);
 }
 

