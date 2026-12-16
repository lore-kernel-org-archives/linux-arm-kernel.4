Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51741606A331
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=asMwpkXV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHEvGkP/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KFp9/czl0uVMLWy1UWeQDU+4aDKReNBXez3TSiFnFNU=; b=asMwpkXV5QKKIx
	9PUGFoKWtniPPnpANgLkVQuXJsHjyoFb5mWv7MrlrUaKSHeBs3ebij1+8f1gjVVuQSb/Gdv9reFN0
	0AkDo5PQujrS0L6nhnOXNLn1R0KAh204ZX1ajSD8giDpfGpIBpT2rzsiWinHi3RsWQJRca9KDi6qy
	kq/1dIDOkl9ZPZ+9+odGnOcVzeZ429fdTMFpUwINtlGH4H4+ZA/PqI6lYVYXwaY+JGeUTL8WvbfGc
	rtgb7edGV/0zblgZVHru3KebCqtzf8D+8jVrtMK3PYFgjev/e3qNKWxqr9tkZlwPPQyidMjjXBuSx
	+dcZ3uVoKtWojG+M9aUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhoo-0000000Cbaz-0KCr;
	Wed, 16 Dec 2026 05:44:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhom-0000000CbZh-2f5a
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:44:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3027941217;
	Wed, 16 Dec 2026 05:44:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61E761F01568;
	Wed, 16 Dec 2026 05:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399888;
	bh=KFp9/czl0uVMLWy1UWeQDU+4aDKReNBXez3TSiFnFNU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LHEvGkP/sSYSOJW+nxwGwlz1XJL1oqKlBKbWulJnghu7fPP0cY5xDOJUbv3KV/Bwy
	 MSMX/X6asET/syRAtB124KdVEou7AKMUBydH1+UTU2dPTBMkWOV54B9S8Vcszy1zdI
	 NFnve9zvlQwhXO3/kcTCYEvoloheAky576jVnzVkKQ5gqRdBA3Dns4Y96Acq/GWx09
	 Ds3ODBcF8GjF8rHebXFjSkbX2clzJsetyJVeeuyaQHauk37XD8RwIXB6N0cSellew4
	 Rec9C+12Uv2pTToB2FOeuJ4A/lAKhtNObDlQlG4luW2kQdWSvCrE03nQJAd1Pd4nQG
	 26YBPReutzuHQ==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: [PATCH v12 26/37] dma-direct: Add __dma_direct_free_pages()
Date: Wed, 16 Dec 2026 11:07:56 +0530
Message-ID: <20261216053807.127524-27-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce __dma_direct_free_pages() to centralize freeing pages returned
by __dma_direct_alloc_pages().

This prepares for a follow-up patch that selects the release path based
on the allocation source and whether the memory is shared. No functional
change.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/direct.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
index b892592ee831..16c3144004ad 100644
--- a/kernel/dma/direct.c
+++ b/kernel/dma/direct.c
@@ -114,6 +114,13 @@ static struct page *dma_direct_alloc_swiotlb(struct device *dev, size_t size,
 	return page;
 }
 
+/* Backing can come from CMA or the exact-size buddy fallback. */
+static void __dma_direct_free_pages(struct device *dev, struct page *page,
+		size_t size, unsigned long attrs)
+{
+	dma_free_contiguous(dev, page, size, attrs);
+}
+
 static struct page *__dma_direct_alloc_pages(struct device *dev, size_t size,
 		gfp_t gfp, bool allow_highmem)
 {
@@ -131,7 +138,7 @@ static struct page *__dma_direct_alloc_pages(struct device *dev, size_t size,
 		    (allow_highmem || !PageHighMem(page)))
 			return page;
 
-		dma_free_contiguous(dev, page, size, 0);
+		__dma_direct_free_pages(dev, page, size, 0);
 	}
 
 	while ((va = alloc_pages_exact_nid(node, size, gfp)) &&
@@ -369,7 +376,7 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 		goto out_leak_pages;
 
 	if (!swiotlb_free(dev, page, size))
-		dma_free_contiguous(dev, page, size, 0);
+		__dma_direct_free_pages(dev, page, size, 0);
 	return NULL;
 out_leak_pages:
 	return NULL;
@@ -395,7 +402,7 @@ void dma_direct_free(struct device *dev, size_t size,
 
 	if (dma_direct_use_no_mapping(dev, attrs)) {
 		/* cpu_addr is a struct page cookie, not a kernel address */
-		dma_free_contiguous(dev, cpu_addr, size, 0);
+		__dma_direct_free_pages(dev, cpu_addr, size, 0);
 		return;
 	}
 
@@ -444,8 +451,8 @@ void dma_direct_free(struct device *dev, size_t size,
 	if (swiotlb_pool)
 		swiotlb_free_from_pool(dev, phys, swiotlb_pool);
 	else
-		dma_free_contiguous(dev, dma_direct_to_page(dev, dma_addr),
-				    size, 0);
+		__dma_direct_free_pages(dev, dma_direct_to_page(dev, dma_addr),
+					size, 0);
 }
 
 struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
@@ -524,7 +531,7 @@ void dma_direct_free_pages(struct device *dev, size_t size,
 	if (swiotlb_pool)
 		swiotlb_free_from_pool(dev, phys, swiotlb_pool);
 	else
-		dma_free_contiguous(dev, page, size, 0);
+		__dma_direct_free_pages(dev, page, size, 0);
 }
 
 #if defined(CONFIG_ARCH_HAS_SYNC_DMA_FOR_DEVICE) || \
-- 
2.43.0


