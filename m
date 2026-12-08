Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96B1606A681
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eXzTwA1n;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEO/ESkA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A//jZfVFMDWu/9H4ABAQjoOte62Gv4b0osZJHHHLMYU=; b=eXzTwA1nK79hbK
	Lz3G3vo+OBUBvo34IZdaEwaVg3JM/PbXSf8+mCw0AnIrtf2BHJeqIB2X/9/OXv/S/bp27OkIYXHnp
	Kja1ejxWnea8bYxfI5zjHn8pBJXkccYj6YyJOgA9EavBiUAOa2jrXixeQLsCn5D6ippdxlNYpbU/W
	IUBLL1IewIDhv/l7iKHAS3WpKuHhVExuXYWWf9m/yDr/z9iXLFBh0YVf/O8dyqaiGHg8VsYYGrzyT
	otyH7KQxWp4VWWdz2q+NohbEml4meinTTs1BTIGlnEitPA3qZJ0VyUfWG5wf+6IdyiU4I1o+MzQ9q
	8n9vfVdF+crGG0IdkQCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay89-00000009dGX-2JLL;
	Tue, 08 Dec 2026 16:33:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay7n-00000009d2q-2Q4e
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:33:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 55DF0456F1;
	Tue,  8 Dec 2026 16:33:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB441F00936;
	Tue,  8 Dec 2026 16:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747587;
	bh=A//jZfVFMDWu/9H4ABAQjoOte62Gv4b0osZJHHHLMYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cEO/ESkAlJ8wLAeCSYpzL8gFIpQZqaPiz4Tk39fAbqoem7zrmj+0ibCIdr7s0CcSI
	 6GLMV5AWs9Yn/J068xfctnmOAtAaVTEQSrcEEBbM2pJ5pcbUJjrDpgUvegbI7/ft/y
	 87cgTwklDt+oaFFrGYcbsKbajhEsEk9FhUAysfkx2f73pe4g2MH1EHxQUyLFs8qEW8
	 tkwG65F/IN7eKhhpVno0v8IzsyneucgJILWVyhYUNTfLy47lZursFCPNElTwdqOknZ
	 6J4sy+q4r8+OQN/PNtyUckTQWgLn+d8sdQlkX6NJiCNhW+J2DIaxcpKNHpVQqjdC9M
	 8kUQZMJWA3ekQ==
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
	stable@vger.kernel.org,
	Peng Fan <peng.fan@nxp.com>
Subject: [PATCH v2 1/9] i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in lpi2c_imx_dma_xfer()
Date: Tue,  8 Dec 2026 16:31:44 +0000
Message-ID: <20261208163248.1658285-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208163248.1658285-1-lee@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org>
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tags from Frank Li and Peng Fan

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
2.56.1.987.g2ec0ab4260-goog


