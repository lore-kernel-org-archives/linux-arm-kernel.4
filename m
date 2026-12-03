Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53951606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 08:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sZ7r9dbx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbKLF8w+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AMtrj1s+Ea9N0NJyGrmikOVvUHqulkVuJ8Lth7CY/OQ=; b=sZ7r9dbxd5yi86
	Dcu8hPpn+gjCPFnIwtqg+V3MlumALpznU8YuYrCSNsmWW4mBfMNuwaulmtnp+x3W1F1673GSohnv7
	sMBA36j4+Hi311a/Iyq2ZYgjr0TsvM9g3E9wm/x5z14YkuyG8m7cWT16KtNZZp171nogv4Ow5Yw8o
	q/43vol2x13TRGQQ48BRL/ueLULS1f6LMT/N/g9OroXmDf7RpqpLQ81j47tznbIfQZR1fMtaEjWk5
	KpCuCxcdAizzq7fwhwypnH6X0Cxbm+bO5xWLQD+1ZhD0Q+1Kug9CVlgFru0ChhFWK6YRJAaS50NmQ
	rqlmBzEf4DT0Ap+4+7Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2B7-0000000Dr4K-1ljy;
	Thu, 03 Dec 2026 08:28:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2B5-0000000Dr1x-2LMZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 08:28:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5238B41B1D;
	Thu,  3 Dec 2026 08:28:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C36D1F0089F;
	Thu,  3 Dec 2026 08:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286511;
	bh=AMtrj1s+Ea9N0NJyGrmikOVvUHqulkVuJ8Lth7CY/OQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YbKLF8w+EIL3DT0z+MS+4dITMNCzzObrdjfrhHAPLR04ocmz/3HkWhB8rjr8siVTV
	 0Kxj913cmva02RIenTDg6i5mLUdarvYE6ZkxU8uCWFHBNcfRKsZMCfQ7YYplQ+nxs6
	 mVJWF7oke1dti0ok5eeljIr1fPepcdFn+YLv+uaeTUG3Lgd53kxykFdowP5T1WdbWl
	 p3YjuBWoYQn5KRqsTDzJNThWcxCWdBaSxZt8As5DMIO4/UFH6ujPhCEDgceqS6DO6m
	 e14kle9Wj1xmRw+Gu72PneIm99UytfVMhdOX3Jarkfl/I+VunsIWvpzyY5nD5A1l2M
	 hBGuKGQ/+7zcw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Samuel Holland <samuel@sholland.org>
Subject: [PATCH 08/10] mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
Date: Thu,  3 Dec 2026 08:28:08 +0000
Message-ID: <3de6323c3365658d81976170b9ea1460d9033f39.1796286447.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796286447.git.lee@kernel.org>
References: <cover.1796286447.git.lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Call synchronize_irq(mbox->irq) after disabling the channel receive
interrupt and before flushing the FIFO.

Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1fd2f9
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

Cc: Chen-Yu Tsai <wens@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-sunxi@lists.linux.dev
Cc: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Samuel Holland <samuel@sholland.org>

 drivers/mailbox/sun6i-msgbox.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msgbox.c
index 4c5669035420..0d941b2bda6a 100644
--- a/drivers/mailbox/sun6i-msgbox.c
+++ b/drivers/mailbox/sun6i-msgbox.c
@@ -148,6 +148,9 @@ static void sun6i_msgbox_shutdown(struct mbox_chan *chan)
 		       mbox->regs + LOCAL_IRQ_EN_REG);
 		spin_unlock(&mbox->lock);
 
+		/* Wait for any in-flight ISR to finish before flushing. */
+		synchronize_irq(mbox->irq);
+
 		/* Attempt to flush the FIFO until the IRQ is cleared. */
 		do {
 			while (sun6i_msgbox_peek_data(chan))
-- 
2.56.1.911.g883d8bcb20-goog


