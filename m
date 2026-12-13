Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC65606A685
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 16:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BDWFn8uz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+ne1yTM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gpDsN5Ah1MQ9RjAZ5joeWW499iapfMo/pkOUtcn6dTU=; b=BDWFn8uzbcOTE2
	2crGiXpVhYOz5kSIGdV3vA/Qblxp5liXF1JqLM7nIOZicBVdSgQmAxDlyurNzKy4YPY+q3/1iiobH
	O/qHkv/mM3JWiEyNgaTifB/N6cOPemwaU2cudZc5i5r/6eQPXlYXKNUjBslz1PCjwAVNMJiYbE+66
	IQv/nRFmSGam9urmve9dnRY+fxbkBFM4XKq8DetYyD06nr8sOtcck85/sgMljMWEuNFssyN6qva5h
	4rbpFx0T1oJ37yjAWdmkriZQVXPPsPpfSMS5CZ3+JcPvc68nuTkEKlM7GNIfcmKA05p1YKm2Q0tbO
	5LfDgN9GPX0WaPYloU1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcm3c-00000005H33-1wtL;
	Sun, 13 Dec 2026 16:04:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcm3a-00000005H2a-2voH
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 16:04:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7565F40816;
	Sun, 13 Dec 2026 16:04:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB6B31F01565;
	Sun, 13 Dec 2026 16:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177854;
	bh=gpDsN5Ah1MQ9RjAZ5joeWW499iapfMo/pkOUtcn6dTU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U+ne1yTM55Y1qHUP2M2S1CeMaZFHXG/d8EDLbPh12zYE5zqJmZ21Q8KTjSLuID/AT
	 f8GlIdxlVqNo//upQDl8vo+OBCip3Mqur4z2EvNHhw2NY0Oxsf4NzAX21EQWI7GV0u
	 xs5VluC5IDT5FzDClus9erekfHk9shFljH+nF0jTP+8gJKrOGmNrik22weHnt+3Hu1
	 WxkfPmSC4YLuY2/3Q42jkFWoUcnRmwQNGbdzEzfuyekyxkc+lpj9SvXiH4sWtNDkoG
	 HVAsEat7H1a37xvsdZCWrD5D+owfJ+cmYooUu3fSlKjX+iFE6pY995ycN9KBHM1xq/
	 sDdXniPNDD7fg==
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
Subject: [PATCH v3 7/9] mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
Date: Sun, 13 Dec 2026 16:01:17 +0000
Message-ID: <20261213160241.3094679-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213160241.3094679-1-lee@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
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

v2 => v3:
 - Add a short comment explaining why LOCAL_IRQ_EN_REG is read back
   before synchronize_irq(), as requested by Paul Kocialkowski

 drivers/mailbox/sun6i-msgbox.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msgbox.c
index 2898e67cff57..46c938212e29 100644
--- a/drivers/mailbox/sun6i-msgbox.c
+++ b/drivers/mailbox/sun6i-msgbox.c
@@ -145,8 +145,17 @@ static void sun6i_msgbox_shutdown(struct mbox_chan *chan)
 		spin_lock(&mbox->lock);
 		writel(readl(mbox->regs + LOCAL_IRQ_EN_REG) & ~RX_IRQ(n),
 		       mbox->regs + LOCAL_IRQ_EN_REG);
+		/*
+		 * Read back to ensure the posted write has reached the
+		 * register before synchronize_irq() waits for in-flight
+		 * handlers.
+		 */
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


