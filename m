Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEDB606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yVOJrjoH;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=hBu97LA6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mbKjKGTtTchx2BCgpqT+vmXJBuTokIUTPWQUUhB5Fjg=; b=yVOJrjoHMgK9ai
	eTZM7M8RPcZAHFiJFzrqcYI9GfqhVoT4obsOXkdHtkJWQj3lBW+zS8oKyKjK0zwilfQxh5zmy39Ia
	bdZRGF47YhmWnwseMDt4BxvbVrFjFVkfjfsRkD1G6wRN9H8NltFFEPXLzH/pRzRplAcqTWnulcYMi
	RGRFvRTfIpwAxYS7j4uaVysdJnWqo3oWLGcMtcUZ/i7/dqdRAU58+QJRMpCELnzZDSHMIvPbl+KOn
	QmWbIvL12kFn1HhJ1LVW9oUkMqDdoKGIvhIdj758leiEsF7KKVTkMcZJmnl0b1XlcqPrZTfDorUWS
	wvMKfKR/oLhwIEDG/Qrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ju-00000007D1D-3TIH;
	Mon, 14 Dec 2026 10:57:06 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ji-00000007CmD-0fAW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:56:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245917;
	bh=mbKjKGTtTchx2BCgpqT+vmXJBuTokIUTPWQUUhB5Fjg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hBu97LA6JBkExJc19vZOwpBPkXfQGQdVsUIaeToE+Ex1N8k70cQNQWOiB5oa4oLEz
	 A5mbBVm71+u7pJ7v3bWbHqmRfsVyf/T/MRW11Z8dqj/Yw9fJXsLTZUzIVV1+nnVdzs
	 woItKPLdAB6wCXI8IS81yj7U/BYqVAFrq2yo9CLa+1BbDWXfLvGztXlzYE5/xjmQ/F
	 enlNyy5VZDHfdgeporZcg5+NTZL12L5wpdU3omqgRsG9iR9XQB84D9xc2qH4EUPtzS
	 ajH+jHKDdklUiKRmuZeY4Tk9Ar4Xp+UG+IAlXKZ9GjXU4Am+j51kXSvG9S5CT4oIgy
	 cksc3nUJaVOtg==
From: Jelly Jia <jelly.jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com
Subject: [PATCH v8 03/15] dmaengine: arm-dma350: Check DMA mask setup errors
Date: Mon, 14 Dec 2026 18:56:20 +0800
Message-ID: <20261214105632.1938335-4-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_025654_873374_A7E9D9C1 
X-CRM114-Status: GOOD (  11.45  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jelly Jia <Jelly.Jia@cixtech.com>

The controller's address width is used to configure its DMA mask. If
dma_set_mask_and_coherent() fails, continuing probe leaves the device
registered with an unsupported DMA address configuration.

Check the return value and fail probe before allocating DMA resources.

Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 27c19c279901..8f1146086754 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -553,7 +553,9 @@ static int d350_probe(struct platform_device *pdev)
 	dw = 1 << FIELD_GET(DMA_CFG_DATA_WIDTH, reg);
 	aw = FIELD_GET(DMA_CFG_ADDR_WIDTH, reg) + 1;
 
-	dma_set_mask_and_coherent(dev, DMA_BIT_MASK(aw));
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(aw));
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to set DMA mask\n");
 	coherent = device_get_dma_attr(dev) == DEV_DMA_COHERENT;
 
 	dmac = devm_kzalloc(dev, struct_size(dmac, channels, nchan), GFP_KERNEL);
-- 
2.54.0


