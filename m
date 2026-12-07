Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1180B606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3phptFRx;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=e1eN4sHu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BmA0DP2Yz/S6e0HtROV2BtkOmVRn7593/Dpi2PaovrQ=; b=3phptFRx1ya1Wf
	krHNKG6VS5rsI+e78zwBfH5oLs69/WPmO95lOqPoWj4qhCjuDU4knDJDU6OfBreSLo9cxIV176AnU
	+FOmcMd/11MlVHLjpH+TtuHyUKEvO3nGcv0NrVYnzJ5ch7A/1vGGmEW5r86Flq4q35atM3JaY/DeV
	F83XlsRqp/caG5Fnt/oCDaE57ZZqEB8pCmbsacgpoU5pl9DN79O1ls2PfkdmFlsMOlHGjmImlpPW9
	JOFk+bObKU89IlsAiWy9P+ASgtep2DMNlY+e7uh/LLNtrtHzXG+CqXQcbKPxbRkz5Kv8x9RdW0wXK
	MR5hG/RiucxurtKDuJrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZvC-000000061jL-2kQl;
	Mon, 07 Dec 2026 14:42:30 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZv7-000000061gU-1WWa
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:42:29 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700584b33;
	Mon, 7 Dec 2026 22:42:20 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	amelie.delaunay@foss.st.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	cedric.madianga@gmail.com,
	pierre-yves.mordret@st.com,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v4 5/6] dmaengine: stm32-dmamux: Use managed DMA router registration
Date: Mon,  7 Dec 2026 22:42:15 +0800
Message-Id: <20261207144216.935649-6-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207144216.935649-1-202300460064@mail.sdu.edu.cn>
References: <20261207144216.935649-1-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa250f4a6d903a2kunmad5d328bf6c0a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHUIZVkhLGEtJH0IeSR8aSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=e1eN4sHuyuw997UOneuIrltQZm7AP5x2nStAx8+V00K1D2oO+mzz3z1hrLLd3na6wBHPy7OET/2T3ouQZRR3yc4Srb6zl+3TK+TXD6emmv/vTEPwzpYk+xTh5fQGl58adZctwim7AuoBQgFjxUu9aL0Jzzny8E2WoGYF/o3/SvE=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=BmA0DP2Yz/S6e0HtROV2BtkOmVRn7593/Dpi2PaovrQ=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_064225_630385_B515E1C0 
X-CRM114-Status: UNSURE (   9.73  )
X-CRM114-Notice: Please train this message.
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The STM32 DMAMUX registers an OF DMA router backed by managed driver
data. The router entry can outlive that data when the device is
detached.

Use devm_of_dma_router_register() to remove the entry before devres
releases the router data. Keep the probe error unwind for runtime PM
and clocks when registration fails.

Fixes: df7e762db5f6 ("dmaengine: Add STM32 DMAMUX driver")
Cc: stable+noautosel@kernel.org # relies on new API
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/stm32/stm32-dmamux.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/stm32/stm32-dmamux.c b/drivers/dma/stm32/stm32-dmamux.c
index 57318715d9f3..19a4e2eb640b 100644
--- a/drivers/dma/stm32/stm32-dmamux.c
+++ b/drivers/dma/stm32/stm32-dmamux.c
@@ -290,8 +290,9 @@ static int stm32_dmamux_probe(struct platform_device *pdev)
 
 	pm_runtime_put(&pdev->dev);
 
-	ret = of_dma_router_register(node, stm32_dmamux_route_allocate,
-				     &stm32_dmamux->dmarouter);
+	ret = devm_of_dma_router_register(&pdev->dev, node,
+					  stm32_dmamux_route_allocate,
+					  &stm32_dmamux->dmarouter);
 	if (ret)
 		goto pm_disable;
 

