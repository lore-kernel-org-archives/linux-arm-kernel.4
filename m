Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13524606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O3f6Rhu3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec8pNox3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BWPZkRsqgytX82J3ry9wsENCJqTzhCeSDGnPhzVsWtA=; b=O3f6Rhu3oHbqBm
	6PxDnaoF8WzvPziDVb9x2gBV10+pquM/JQklgf/iWP3fuek/EbP6Js57PzrVsHG6DZAPY2BabuNsh
	Izh3F+OqUZW8fnzetuFnWd3MbLmG24SoeTI+1XDlWwrN/6JzGo+hhcaRJo/Ote+q0KQBfjW5TpLKk
	CQSeHFuk9UF8MxekXspV+a5aEIa9vFvRfEUoG3+E1CAVWWoHy0UoE+tdpsvjURPTzQgAxEWN0NWNS
	fzatByTSo1LrXOp2q1u06obSPRllxvuVzVrHFcU/wtJImYjQ9W9iZq+wer57GY8XVjqF8cZMhsm0H
	POrOwyPDLXID6fMygk4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhpV-0000000Cc2K-387N;
	Wed, 16 Dec 2026 05:45:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhpU-0000000Cc1G-1ize
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:45:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2B10744434;
	Wed, 16 Dec 2026 05:45:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E625D1F01566;
	Wed, 16 Dec 2026 05:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399932;
	bh=BWPZkRsqgytX82J3ry9wsENCJqTzhCeSDGnPhzVsWtA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ec8pNox3HmCCfV2I4TWvTGIrqyBy1c0AtsoTs13cGftqBJX2q0QsSzETqCdYl77yl
	 6HZIjnzBRLFAROx/++o6hewbS/ilDRTRA19z5o31doHFjDCiOUcJXIccJWbm5jjHi2
	 hpsRPfNxyi+xvxKZh/Fb+g8h/384bdb1GWdLILFYOTlzJWJNX5C71f6mNzQ4wDf338
	 97rip8B+2PnMgk80vz0OOGtXMyxmosCAy5TfWqnuYOnEo1rQHxAHgtMc59kJHiSi2b
	 xJQvIL9n6QG6VF7GCUwWNY1Nzcz7v1//D42Mn2koNOCZpLp8FeHK+jIv9hsPd8IrhT
	 GEPeILDhFHCJw==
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
Subject: [PATCH v12 29/37] swiotlb: Use the shared allocator for dynamic pools
Date: Wed, 16 Dec 2026 11:07:59 +0530
Message-ID: <20261216053807.127524-30-aneesh.kumar@kernel.org>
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

Allocate shared buddy pages with alloc_cc_shared() and release them with
free_cc_shared(), leaving sharing-granule rounding and memory
transitions to the common helpers.

Return the usable allocation size through swiotlb_alloc_tlb() and use it
for pool capacity and slot metadata. This allows SWIOTLB to use the
extra space from allocation rounding.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 80 +++++++++++++++++++++++++++-----------------
 1 file changed, 50 insertions(+), 30 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 786954bc5e6a..14c5ecfad1dc 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -22,6 +22,7 @@
 
 #include <linux/cache.h>
 #include <linux/cc_platform.h>
+#include <linux/cc_shared.h>
 #include <linux/ctype.h>
 #include <linux/debugfs.h>
 #include <linux/dma-direct.h>
@@ -711,42 +712,49 @@ void __init swiotlb_exit(void)
  * @bytes:	Size of the buffer.
  * @phys_limit:	Maximum allowed physical address of the buffer.
  * @attrs:	DMA attributes for the allocation.
+ * @alloc_size: Receives the actual allocation size on success.
  *
- * Allocate pages from the buddy allocator. If successful, make the allocated
- * pages decrypted that they can be used for DMA.
+ * Allocate private or shared pages from the buddy allocator.
  *
- * Return: Decrypted pages, %NULL on allocation failure, or ERR_PTR(-EAGAIN)
+ * Return: Allocated pages, %NULL on allocation failure, or ERR_PTR(-EAGAIN)
  * if the allocated physical address was above @phys_limit.
  */
 static struct page *alloc_dma_pages(gfp_t gfp, size_t bytes,
-		u64 phys_limit, unsigned long attrs)
+		u64 phys_limit, unsigned long attrs, size_t *alloc_size)
 {
-	unsigned int order = get_order(bytes);
 	bool cc_shared = attrs & __DMA_ATTR_ALLOC_CC_SHARED;
+	unsigned int order = get_order(bytes);
 	struct page *page;
 	phys_addr_t paddr;
 	void *vaddr;
 
-	page = alloc_pages(gfp, order);
-	if (!page)
-		return NULL;
+	if (cc_shared) {
+		vaddr = alloc_cc_shared(gfp, bytes);
+		if (!vaddr)
+			return NULL;
+
+		page = virt_to_page(vaddr);
+		bytes = cc_shared_alloc_size(vaddr);
+	} else {
+		page = alloc_pages(gfp, order);
+		if (!page)
+			return NULL;
+
+		bytes = PAGE_SIZE << order;
+	}
 
 	paddr = page_to_phys(page);
-	if (paddr + bytes - 1 > phys_limit) {
-		__free_pages(page, order);
+	if (paddr > phys_limit || bytes - 1 > phys_limit - paddr) {
+		if (cc_shared)
+			free_cc_shared(vaddr);
+		else
+			__free_pages(page, order);
+
 		return ERR_PTR(-EAGAIN);
 	}
 
-	vaddr = phys_to_virt(paddr);
-	if (cc_shared && set_memory_decrypted((unsigned long)vaddr, PFN_UP(bytes)))
-		goto error;
+	*alloc_size = bytes;
 	return page;
-
-error:
-	/* Intentional leak if pages cannot be encrypted again. */
-	if (cc_shared && !set_memory_encrypted((unsigned long)vaddr, PFN_UP(bytes)))
-		__free_pages(page, order);
-	return NULL;
 }
 
 /**
@@ -757,15 +765,19 @@ static struct page *alloc_dma_pages(gfp_t gfp, size_t bytes,
  * @phys_limit:	Maximum allowed physical address of the buffer.
  * @gfp:	GFP flags for the allocation.
  * @vaddr:	Receives the virtual address for the allocated buffer.
+ * @alloc_size: Returns the usable buffer size on success.
  *
  * Return: Allocated pages, or %NULL on allocation failure.
  */
 static struct page *swiotlb_alloc_tlb(struct device *dev,
 		struct io_tlb_mem *mem, size_t bytes,
-		u64 phys_limit, gfp_t gfp, void **vaddr)
+		u64 phys_limit, gfp_t gfp, void **vaddr, size_t *alloc_size)
 {
 	struct page *page;
-	unsigned long attrs = mem->cc_shared ? __DMA_ATTR_ALLOC_CC_SHARED : 0;
+	unsigned long attrs = 0;
+
+	if (mem->cc_shared)
+		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
 
 	*vaddr = NULL;
 	/*
@@ -777,8 +789,12 @@ static struct page *swiotlb_alloc_tlb(struct device *dev,
 		if (!IS_ENABLED(CONFIG_DMA_COHERENT_POOL))
 			return NULL;
 
-		return dma_alloc_from_pool(dev, bytes, vaddr, gfp,
-					   attrs, dma_coherent_ok);
+		page = dma_alloc_from_pool(dev, bytes, vaddr, gfp, attrs,
+					   dma_coherent_ok);
+		if (page)
+			*alloc_size = bytes;
+
+		return page;
 	}
 
 	gfp &= ~GFP_ZONEMASK;
@@ -787,7 +803,8 @@ static struct page *swiotlb_alloc_tlb(struct device *dev,
 	else if (phys_limit <= DMA_BIT_MASK(32))
 		gfp |= __GFP_DMA32;
 
-	while (IS_ERR(page = alloc_dma_pages(gfp, bytes, phys_limit, attrs))) {
+	while (IS_ERR(page = alloc_dma_pages(gfp, bytes, phys_limit, attrs,
+					     alloc_size))) {
 		if (IS_ENABLED(CONFIG_ZONE_DMA32) &&
 		    phys_limit < DMA_BIT_MASK(64) &&
 		    !(gfp & (__GFP_DMA32 | __GFP_DMA)))
@@ -817,9 +834,9 @@ static void swiotlb_free_tlb(void *vaddr, size_t bytes, bool cc_shared)
 	    dma_free_from_pool(NULL, vaddr, bytes))
 		return;
 
-	/* Intentional leak if pages cannot be encrypted again. */
-	if (!cc_shared ||
-	    !set_memory_encrypted((unsigned long)vaddr, PFN_UP(bytes)))
+	if (cc_shared)
+		free_cc_shared(vaddr);
+	else
 		__free_pages(virt_to_page(vaddr), get_order(bytes));
 }
 
@@ -834,8 +851,9 @@ static void swiotlb_free_tlb(void *vaddr, size_t bytes, bool cc_shared)
  * @gfp:	GFP flags for the allocations.
  *
  * Allocate and initialize a new IO TLB memory pool. The actual number of
- * slabs may be reduced if allocation of @nslabs fails. If even
- * @minslabs cannot be allocated, this function fails.
+ * slabs may be reduced if allocation of @nslabs fails, or increased to use
+ * allocation padding. If even @minslabs cannot be allocated, this function
+ * fails.
  *
  * Return: New memory pool, or %NULL on allocation failure.
  */
@@ -865,7 +883,7 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
 
 	tlb_size = nslabs << IO_TLB_SHIFT;
 	while (!(tlb = swiotlb_alloc_tlb(dev, mem, tlb_size,
-					 phys_limit, gfp, &tlb_vaddr))) {
+					 phys_limit, gfp, &tlb_vaddr, &tlb_size))) {
 		if (nslabs <= minslabs)
 			goto error_tlb;
 		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
@@ -873,6 +891,8 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
 		tlb_size = nslabs << IO_TLB_SHIFT;
 	}
 
+	nslabs = tlb_size >> IO_TLB_SHIFT;
+
 	slot_order = get_order(array_size(sizeof(*pool->slots), nslabs));
 	pool->slots = (struct io_tlb_slot *)
 		__get_free_pages(gfp, slot_order);
-- 
2.43.0


