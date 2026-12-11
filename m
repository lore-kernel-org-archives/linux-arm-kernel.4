Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B795E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=of7SE+hK;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=badEmzRu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IR9xS6KT/tbdSCGrSu4gMCXIeIsj01WdVDpT3CFGIpA=; b=of7SE+hK4j01jQ
	O9BVTzj7VV5PK11F7Omdy1sfZWQSRBtT5tOPRqUcCI4oRp8JOo8xRNavHbpNqeCokJu/hC444uYjj
	Wx/tBDsFjKcrPGt782/fNqzGTKISvgKZpZBCCnYC+5A0CNm4HR/Bs900+kCTIcesC+glYtCzTkUTR
	SZ6dWnnRVsQSqMwyhFjRRiFR+t6rmWiLleu7tcKsaxSbjXJYjIwTWeSQOW3v/12/6QBvCoH32by2h
	x3OMiR51acdfJJoMIZXJaO0+5ohiVf4+Dt9IGTO2VLzV5YxuZw5SShuY5TAgz5LZe/RyFiBPqRRdP
	a2f5S/Cs23ZpN9TKAjOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1a5-00000000x7W-2T9i;
	Fri, 11 Dec 2026 14:26:41 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1Zu-00000000wvV-2EEr;
	Fri, 11 Dec 2026 14:26:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796999188;
	bh=HrzyAKwObBefCm3RXFucoVoHH0sCN4Zfz7RA81UxRjc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=badEmzRu3dkk2AWug81F/Au8Qv/GI3AHf5UhgkxkLPIIiSyLpOR2FRRcWoMx/xE6u
	 gKhay+RTCLfgJDwISZidy1sZmcCQ/JWQpaPe+OblQq5xSz4KOMvUKG8pf1Harvi0h7
	 A2cY9d1zAqfmFg9G8UgqHhkUyJ4FHNjnh8zQ9mxZf9cRo/C86ADMxiPAnqibSIajMm
	 9r6jHTIpo9GKUEaKEvoPtfm0VppvHgu6OfKE0ycxqjuhoyPQZeI1YDNnubHIl0fU8i
	 1UUpnPitjICWnwWqPGR4F8tH7Pi8Verne6dU3a0ss1UYycvsOh6Zel6rwF3xphxv4U
	 vwliV4Jl+N1/Q==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E5A3117E0E6C;
	Fri, 11 Dec 2026 15:26:26 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Fri, 11 Dec 2026 09:26:08 -0500
Subject: [PATCH v3 3/6] media: rkvdec: Use the DMA API to map SRAM RCB
 buffers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-rkvdec-multicore-v3-3-4046795546a1@collabora.com>
References: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
In-Reply-To: <20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, Jonas Karlman <jonas@kwiboo.se>
Cc: =?utf-8?q?Sven_P=C3=BCschel?= <s.pueschel@pengutronix.de>, 
 kernel@collabora.com, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_062630_727275_E8CCFDCB 
X-CRM114-Status: GOOD (  16.35  )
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

When an IOMMU is present, the SRAM RCB buffers are mapped with
iommu_map() directly in the device's default DMA domain, using the CPU
virtual address returned by the gen_pool as IOVA. That IOVA is not
reserved in the DMA API IOVA allocator managing the domain, so it can
clash with other DMA mappings of the device.

Use dma_map_resource()/dma_unmap_resource() instead, so that the IOVA
is properly allocated when an IOMMU is used, and the correct bus address
is used for the device when it is not.

Fixes: e5640dbb991c ("media: rkvdec: Add RCB and SRAM support")
Reported-by: Jason Gunthorpe <jgg@ziepe.ca>
Link: https://lore.kernel.org/all/20261118195130.GE3115493@ziepe.ca/
Suggested-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 .../media/platform/rockchip/rkvdec/rkvdec-rcb.c    | 32 ++++++++--------------
 1 file changed, 11 insertions(+), 21 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-rcb.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-rcb.c
index 039e575f4fbd..359a16fe13cd 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-rcb.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-rcb.c
@@ -9,7 +9,7 @@
 #include "rkvdec.h"
 #include "rkvdec-rcb.h"
 
-#include <linux/iommu.h>
+#include <linux/dma-mapping.h>
 #include <linux/genalloc.h>
 #include <linux/sizes.h>
 #include <linux/types.h>
@@ -63,7 +63,6 @@ void rkvdec_free_rcb(struct rkvdec_ctx *ctx)
 {
 	struct rkvdec_dev *dev = ctx->dev;
 	struct rkvdec_rcb_config *cfg = ctx->rcb_config;
-	unsigned long virt_addr;
 	int i;
 
 	if (!cfg)
@@ -77,11 +76,11 @@ void rkvdec_free_rcb(struct rkvdec_ctx *ctx)
 
 		switch (cfg->rcb_bufs[i].type) {
 		case RKVDEC_ALLOC_SRAM:
-			virt_addr = (unsigned long)cfg->rcb_bufs[i].cpu;
-
-			if (dev->iommu_domain)
-				iommu_unmap(dev->iommu_domain, virt_addr, rcb_size);
-			gen_pool_free(dev->sram_pool, virt_addr, rcb_size);
+			dma_unmap_resource(dev->dev, cfg->rcb_bufs[i].dma,
+					   rcb_size, DMA_BIDIRECTIONAL, 0);
+			gen_pool_free(dev->sram_pool,
+				      (unsigned long)cfg->rcb_bufs[i].cpu,
+				      rcb_size);
 			break;
 		case RKVDEC_ALLOC_DMA:
 			dma_free_coherent(dev->dev,
@@ -145,29 +144,20 @@ int rkvdec_allocate_rcb(struct rkvdec_ctx *ctx, u32 width, u32 height,
 							SZ_4K);
 		}
 
-		/* If an IOMMU is used, map the SRAM address through it */
-		if (cpu && rkvdec->iommu_domain) {
-			unsigned long virt_addr = (unsigned long)cpu;
+		/* Map the SRAM physical address for the device (IOMMU or direct) */
+		if (cpu) {
 			phys_addr_t phys_addr = dma;
 
-			ret = iommu_map(rkvdec->iommu_domain, virt_addr, phys_addr,
-					rcb_size, IOMMU_READ | IOMMU_WRITE, 0);
-			if (ret) {
+			dma = dma_map_resource(rkvdec->dev, phys_addr, rcb_size,
+					       DMA_BIDIRECTIONAL, 0);
+			if (dma_mapping_error(rkvdec->dev, dma)) {
 				gen_pool_free(ctx->dev->sram_pool,
 					      (unsigned long)cpu,
 					      rcb_size);
 				cpu = NULL;
-				goto ram_fallback;
 			}
-
-			/*
-			 * The registers will be configured with the virtual
-			 * address so that it goes through the IOMMU
-			 */
-			dma = virt_addr;
 		}
 
-ram_fallback:
 		/* Fallback to RAM */
 		if (!cpu) {
 			cpu = dma_alloc_coherent(ctx->dev->dev,

-- 
2.56.1


