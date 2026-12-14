Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669A8606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n+OSjnxx;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=L+cRK0mS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FEvCtoB7+CqKbP0+2+7xfSTvs4NN2vaYWWY9fMa/XLA=; b=n+OSjnxxTCOj+M
	Fr0+BYxyY6mzycqiQMqGHuydN5kVRjxlde/PQ7CM3pVNvas4RBAfD5IltyPfwSUtJKmSPTRA9HHut
	c+RXItD4UHwE3txueFhsA7WjmthKR5sSubpSA1B0trWDf0j/EP6sGzREZjAp1vvfdhjl8xLn7G3k3
	1Uo7KPOOK9N+SzqgqPruUdZZb1Fn/rpg/+EeI9QhLRPZfBDSbvwehvN87vgw645jYGs4G3CPBXoal
	VH/jp6fzFpDjHF5nia9I7Ot2CFWJYUAusyEhzpi89oGOjzcN+oXl1lHxBgMa3LomVWruw2v7mstl4
	fwCHj0+yhe+TWZ+KLUKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ju-00000007D0a-2PYL;
	Mon, 14 Dec 2026 10:57:06 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ji-00000007Cm2-0kSx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:56:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245913;
	bh=FEvCtoB7+CqKbP0+2+7xfSTvs4NN2vaYWWY9fMa/XLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=L+cRK0mSuQ9LpJm4JxUMnyvMFjaCqtLys19OQvyjLziqyYLWOCwJDCUvQnsYb7geN
	 G2zSg4bjj9ED+JsFieb10unURs5dnJ6FQS+vth1za0I+JpF+izuk53cPGvQtZN4DFy
	 F6jJzwR2uFm2hrhlEzGkvbgDSOx32QG1e7pMDyFgQOJvS5Yz3VJtcYYm7xh5UL6uSO
	 OK3UQtBslGrVxelZmcqMtrwmrW3m7S7ResbSdTUnIz5noz9AjLrdlUj0rNu1fHuDwD
	 9LXKoOdsDWGEGE7p+CY67Nr1F28Ncw6ko/0j3ZtDFDXlc3KCq+9eYpIKs676K8FSzJ
	 dQ0LzvP+ZgTjA==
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
Subject: [PATCH v8 01/15] dmaengine: arm-dma350: Use managed device registration
Date: Mon, 14 Dec 2026 18:56:18 +0800
Message-ID: <20261214105632.1938335-2-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_025654_846605_EFDF957F 
X-CRM114-Status: GOOD (  11.06  )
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

Use managed DMA device registration so probe unwind and device removal
unregister the DMA device before its managed resources are released. Drop
the explicit remove callback.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 52f5242ea332..ef305a61de36 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -634,20 +634,13 @@ static int d350_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, dmac);
 
-	ret = dma_async_device_register(&dmac->dma);
+	ret = dmaenginem_async_device_register(&dmac->dma);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to register DMA device\n");
 
 	return 0;
 }
 
-static void d350_remove(struct platform_device *pdev)
-{
-	struct d350 *dmac = platform_get_drvdata(pdev);
-
-	dma_async_device_unregister(&dmac->dma);
-}
-
 static const struct of_device_id d350_of_match[] __maybe_unused = {
 	{ .compatible = "arm,dma-350" },
 	{}
@@ -660,7 +653,6 @@ static struct platform_driver d350_driver = {
 		.of_match_table = of_match_ptr(d350_of_match),
 	},
 	.probe = d350_probe,
-	.remove = d350_remove,
 };
 module_platform_driver(d350_driver);
 
-- 
2.54.0


