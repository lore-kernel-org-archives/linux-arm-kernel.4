Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F294C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 18:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KWXrd/Cx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzHpocwq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AlKofe6no/PKmOjrmRk5fjYD+iwN03UqFIhSF77wc+w=; b=KWXrd/Cxl+xn39
	YUqaD7zbbfzFAL/JYdj919dIqLnYhPF2mgfsHlQBEvMNl+F1lk8Sg/tZNB7Y1cEWxI7i0NNO3QPWF
	HbhRZJa+0MLWwbnaTipFWszZU6yO+c8A8GlbQFodHZFZNuc6WP7/cJEfAoGm4Mxn89PRrmXaLHSeg
	ozdKPZqVrB/yyDugeFuokHdvzQ8gZXoHYoRz4HSrT3aWsC8ntI6JO5O1HU00WhNH8TyRItG8KDl6w
	IyTTbh3iwrwAr4LJOu5Od8tK9Cn39KZEYOHkopUpMB1bt6RHT8LFGR9GX3BnT5iUdA+3+QpDvYzkx
	dNffcHKUCvqUcV7LXjuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBbi-0000000FaDe-49hi;
	Thu, 03 Dec 2026 18:32:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBbf-0000000FaCU-3RXf
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 18:32:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BE96862041;
	Thu,  3 Dec 2026 18:32:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4801F000C1;
	Thu,  3 Dec 2026 18:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322754;
	bh=AlKofe6no/PKmOjrmRk5fjYD+iwN03UqFIhSF77wc+w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dzHpocwqXkO2Lve8WVPBmXBwv+zV7wd7KGcarqpCYbp4foc16VQrcHX+nUnXr4pTY
	 pqLNGeA9KM+goLXNtZrGRQmd3c0niDAya0D2orRiq7fRc8BteR2NmCn5jk4Ripo7c6
	 xuy2dZJ892ZjK7u+QZPdYM2w++O7Hci45jGdq6/vd2DTkYkl42lwcFcfBMGe4pCum1
	 2Oo2qZQ7Lgd+DsSWL3gRHgEHeD8MfPUECZs+iUCY0Tr91X7uQOqvqRKvqHPTvJvESR
	 lDbqwNAIY0laK1j1G1Knua5HDceBkhDqqLdqeUZ6oPA4jei1QYnC0uym23MMhArMAp
	 /u3FiRQruwTEw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Carlos Song <carlos.song@nxp.com>,
	Gao Pan <pandy.gao@nxp.com>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/10] i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in lpi2c_imx_dma_xfer()
Date: Thu,  3 Dec 2026 18:31:05 +0000
Message-ID: <20261203183214.1939736-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203183214.1939736-1-lee@kernel.org>
References: <20261203183214.1939736-1-lee@kernel.org>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lpi2c_imx->dma persists across transfers.  On a DMA read, the
disable_dma path frees dma->rx_cmd_buf without clearing the pointer.
If a subsequent DMA read fails in lpi2c_dma_config() or
lpi2c_dma_submit() before lpi2c_imx_alloc_rx_cmd_buf() runs, the
cleanup path calls kfree(dma->rx_cmd_buf) a second time on the stale
pointer.

Reset dma->rx_cmd_buf to NULL immediately after freeing it.

Fixes: a09c8b3f9047 ("i2c: imx-lpi2c: add eDMA mode support for LPI2C")
Closes: https://sashiko.dev/#/bug/linux-17d925e1-8c99-4efb-a920-2c90ce2b53b5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/i2c/busses/i2c-imx-lpi2c.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-imx-lpi2c.c b/drivers/i2c/busses/i2c-imx-lpi2c.c
index ecf2bed01b29..f911b3b7367e 100644
--- a/drivers/i2c/busses/i2c-imx-lpi2c.c
+++ b/drivers/i2c/busses/i2c-imx-lpi2c.c
@@ -1097,8 +1097,10 @@ static int lpi2c_imx_dma_xfer(struct lpi2c_imx_struct *lpi2c_imx,
 	/* Disable I2C DMA function */
 	writel(0, lpi2c_imx->base + LPI2C_MDER);
 
-	if (dma->dma_msg_flag & I2C_M_RD)
+	if (dma->dma_msg_flag & I2C_M_RD) {
 		kfree(dma->rx_cmd_buf);
+		dma->rx_cmd_buf = NULL;
+	}
 
 	if (ret)
 		i2c_put_dma_safe_msg_buf(dma->dma_buf, msg, false);
-- 
2.56.1.911.g883d8bcb20-goog


