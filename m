Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057F6606A693
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IREPZY0L;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRE3Jjpv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Dpkwjk+PzU8HXlj3It9cOMu8mH1ZS7pfwOKKKLAwXSI=; b=IREPZY0Lg+BT7O
	0york20xywYwpO8zr/mrkYhryOvJnaCPUTX+5IDiDKYK/l1WYzpgiEM6c5bhX6dJAjsZLcLqf8SDt
	EDXIfOcG8o3KUG0ztvhqWdpgb+gavEkasWq0RBRZgZWtUNyRSxe80RhtE+OVi5oW3UQii1qkNjNwk
	CtCAy9myx9Xpl8cxKL1AcKglO7Y2zKXTjfCRfrDTmJzQCXs5MzY7OoQT4sIXmZ5HY+npUotGYtUY8
	ZgW4JhZoecCXPbqv+J/3+kcNUP78tKgVRR1SYbMnGhNMwpr8nVS1Yuk19WMNN0eNd6g5P7libeTjc
	7Nne3Sa4euoLqNot1EtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1x-0000000FTSC-2gqX;
	Thu, 10 Dec 2026 14:21:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1l-0000000FTD8-34s9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76DC145B26;
	Thu, 10 Dec 2026 14:21:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B11121F00936;
	Thu, 10 Dec 2026 14:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912505;
	bh=Dpkwjk+PzU8HXlj3It9cOMu8mH1ZS7pfwOKKKLAwXSI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XRE3JjpvdYGvPfmKbGHWBSWDzxnSPSKDrnjddWVbOUTeN80HIl4nZrQsSh1FaJeHf
	 2NxFlHJ7wRG6TL6n0CeSIIxPzv8jmlWnysp2W+MC8qqdvtRvyOsNS2dUMnUmjDuQoF
	 eqUNJoHSYeJaLI82EQqOHyfifvk03SmzdF+z4rF9EZscF+9/VrCgadKjHD05+Erg7G
	 i4w9yr6RPq3H2LHl09NdUsH2nh3oXD9nLmZ8oKVPRXPxTM4bqinoTUKwFGzFBZcTM5
	 TMz3A46ufjVnSWn8aPVCwMUoyTw8pWEdYArw4MTujgrH4baR6Sv+JfeUcuD1Cyrzgw
	 uD9vbIXkFLE0Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: stable@vger.kernel.org
Subject: [PATCH v2 7/9] mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
Date: Thu, 10 Dec 2026 14:20:29 +0000
Message-ID: <20261210142101.2525555-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210142101.2525555-1-lee@kernel.org>
References: <20261210142101.2525555-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

sun6i_msgbox_shutdown() disables the channel receive interrupt and
immediately flushes the receive FIFO and returns to mbox_free_channel()
without waiting for an already-executing sun6i_msgbox_irq() on another
CPU.  Both contexts can concurrently read MSG_DATA_REG(n) and underflow
the FIFO, and the ISR can invoke mbox_chan_received_data() after the
client is torn down.

Read back LOCAL_IRQ_EN_REG to flush the posted write and call
synchronize_irq(mbox->irq) after disabling the channel receive
interrupt and before flushing the FIFO.

Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1fd2f9
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Read back LOCAL_IRQ_EN_REG after masking interrupts to flush the posted
   MMIO write before calling synchronize_irq()
 - Drop Chen-Yu Tsai's v1 Reviewed-by tag following the code change
 drivers/mailbox/sun6i-msgbox.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msgbox.c
index 4c5669035420..3d88b779d59f 100644
--- a/drivers/mailbox/sun6i-msgbox.c
+++ b/drivers/mailbox/sun6i-msgbox.c
@@ -146,8 +146,12 @@ static void sun6i_msgbox_shutdown(struct mbox_chan *chan)
 		spin_lock(&mbox->lock);
 		writel(readl(mbox->regs + LOCAL_IRQ_EN_REG) & ~RX_IRQ(n),
 		       mbox->regs + LOCAL_IRQ_EN_REG);
+		readl(mbox->regs + LOCAL_IRQ_EN_REG);
 		spin_unlock(&mbox->lock);
 
+		/* Wait for any in-flight ISR to finish before flushing. */
+		synchronize_irq(mbox->irq);
+
 		/* Attempt to flush the FIFO until the IRQ is cleared. */
 		do {
 			while (sun6i_msgbox_peek_data(chan))
-- 
2.56.1.987.g2ec0ab4260-goog


