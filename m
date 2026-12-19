Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3118606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZIUbM0Fi;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=l0V60FtN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WlNFPNSEztVMhTwfun99eLiJHnNee1rmB4BGXcAx5aM=; b=ZIUbM0FiphvsRS
	lzUTJWLjzBHlrY2qzJ64YVCBgqVvvBauvU5HM+3feNN1CPms47w8Ovj2hYlAcks3RQXnp/8sZ/o7u
	73Jcm+M1p6iSdriFvZeWqNoBnKopDC8fHZoo/h68iKVOJcqG3k8+DQLt4ImALzz8kOE74VvZupAlI
	xuIh4O7LtHLPRb7DqDonJAP2F2boCKO68EEFVMZr5ajVHF9MGpUFM+Ui1Rjic09DInF5GcyiU3fxk
	cLxzoiSPrSwgT5uU0c6kXD26ToqdoO6eYetkYMsefTguoqzzFG49SWwVmss5VM/900a9LLW9jZx4U
	zZZBPi75kUas8IdQN+XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesfZ-00000004gOT-0gvR;
	Sat, 19 Dec 2026 11:32:09 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesfQ-00000004gJh-1iRl
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:32:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680036;
	bh=WlNFPNSEztVMhTwfun99eLiJHnNee1rmB4BGXcAx5aM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=l0V60FtNZJkmN/cU7o4Apixjg7NdERboKEAHlIFfYjeuF2Ey1KNfx29aOpmHjO4CT
	 CuKVkl9gGplV/GRoOBCIhIfDt+WA0u+zk1U7jnHajslTsv/bNKS6ngqU4rFs3qEnA4
	 zKJcqYNglX3ZeUKKAEqFoTutofsS9PAWtDo1brkIEICjVkevUXWPLFtDrYkfvJZLc1
	 QySDPD4R6FoMdXALn27H87baRUvleFMvAfwjuw2ozmd8AqVMlYybA9wjsb1BqfqVgx
	 QLe5snWLhoXvMm3gq9TFaPyy+1EuyzJSrvJtcrwrPGIDdJ6BewkjhBULMr/unFC/Le
	 Sb5QEVEjUwbvA==
From: Jelly Jia <Jelly.Jia@cixtech.com>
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
	jelly.jia@cixtech.com,
	joakim.zhang@cixtech.com
Subject: [PATCH v9 04/15] dmaengine: arm-dma350: Initialize channel coherency
Date: Sat, 19 Dec 2026 19:31:01 +0800
Message-ID: <20261219113112.2900649-5-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_033200_686559_ED1D024E 
X-CRM114-Status: UNSURE (   8.39  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Command preparation chooses memory attributes from dch->coherent, but probe
only uses the device's coherency for the command-link attributes. The zero-
initialized channel field therefore selects noncoherent memory attributes
even for a coherent controller.

Initialize each usable channel's coherency from the DMA device attribute.

Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 8f114608675407a0ea776164d3922c33b94bb643..78253460d2419ac3db598e50481b911cdebe3cc9 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -625,6 +625,7 @@ static int d350_probe(struct platform_device *pdev)
 		reg |= FIELD_PREP(CH_LINK_MEMATTR, coherent ? MEMATTR_WB : MEMATTR_NC);
 		writel_relaxed(reg, dch->base + CH_LINKATTR);
 
+		dch->coherent = coherent;
 		dch->vc.desc_free = d350_desc_free;
 		vchan_init(&dch->vc, &dmac->dma);
 	}
-- 
2.54.0


