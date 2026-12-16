Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F0C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jYpxOHkp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFDwS0A8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qI3+krtCpybv20cHWAd3nqyqm0lcljTcmFpecZKR8MI=; b=jYpxOHkpBo0Q6F
	0nZls1AoWMRianQ1Yun7+VpqFx2q4kadXPk1TB8jfJMyug438HI0fLGw7KiNnbfL6izTGz/wKJDCM
	fCTvnYdEGh/WaS3XnPLLpPJbbibHZL0A/JTXFnd7WfbwxbbqnDcX1lh4ZP6HMJV1uFNXDL+FyBsq4
	D0+fmUHjR689JDMvoiPSG0qrdpK0aGbn6dyBPYpA5w0dfjU81S4bLeAeiJFARTk5Ky9M0Pm5VNLQm
	4EkzmD9iCqqreMy3ihfC1F1PsWVhjArUZudARdwmawMhAcJBS2hGaYbsn8KgZhHvPitIiUkQDGZWr
	X96Mn08r4cBkkoUo2Tgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhoL-0000000CbMa-1Nof;
	Wed, 16 Dec 2026 05:44:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhoJ-0000000CbLs-3uNI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:44:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5FE5060F67;
	Wed, 16 Dec 2026 05:44:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D9B21F01568;
	Wed, 16 Dec 2026 05:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399859;
	bh=qI3+krtCpybv20cHWAd3nqyqm0lcljTcmFpecZKR8MI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZFDwS0A8ECBiG0UwrEGwdTa6FYQqmfJpVEGg302co3d6r75bhXcVQv5EpsXouX88n
	 fnV1GLCl4UNOydB6KJCcAipgd52ecDgMacrHk3ae4dU8PZ9bqgRG4GeHBUkW1ucW8i
	 SLiMxmIpp4mgkiSU9dvp/BZvSFSNwlFwgX47YdeX+WEAcA7bUYOEcxG+AdDSAsCDCd
	 C1Uf7kL8kkTGojxPD/UgZlrL+cz0Z8MTF89V+n2U/1o0sEOS7t5xhbHrxV+TMKWxAX
	 ZU7V68GBB0Vs66M6quMcSJtxwYNNhUjDuweWIiiUKWwMRnpoecVESWUHQzrmTOp8zZ
	 8fYBknLAq+G6w==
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
Subject: [PATCH v12 24/37] dma-contiguous: Allocate shared CMA memory based on DMA attributes
Date: Wed, 16 Dec 2026 11:07:54 +0530
Message-ID: <20261216053807.127524-25-aneesh.kumar@kernel.org>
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

Select shared CMA allocations in dma_alloc_contiguous() and
dma_free_contiguous() with __DMA_ATTR_ALLOC_CC_SHARED.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/contiguous.c | 135 +++++++++++++++++++++++++++++++++-------
 1 file changed, 111 insertions(+), 24 deletions(-)

diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 1ef120027055..4cb3c3cde1a8 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -465,6 +465,101 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp, align);
 }
 
+static void __dma_free_contiguous(struct device *dev, struct page *page,
+		size_t size)
+{
+	unsigned int count = PAGE_ALIGN(size) >> PAGE_SHIFT;
+
+	/* if dev has its own cma, free page from there */
+	if (dev && dev->cma_area) {
+		if (cma_release(dev->cma_area, page, count))
+			return;
+	} else {
+		/*
+		 * otherwise, page is from either per-numa cma or default cma
+		 */
+#ifdef CONFIG_DMA_NUMA_CMA
+		if (cma_release(dma_contiguous_numa_area[page_to_nid(page)],
+					page, count))
+			return;
+#endif
+		if (cma_release(dma_contiguous_default_area, page, count))
+			return;
+	}
+
+	/* not in any cma, free from buddy */
+	free_pages_exact(page_address(page), size);
+}
+
+/**
+ * __dma_alloc_shared_contiguous() - allocate zeroed shared CMA memory
+ * @dev: Device to allocate for, or NULL for the default/NUMA CMA areas.
+ * @size: Requested allocation size in bytes.
+ * @gfp: Allocation flags.
+ * @alloc_size: Optional output for the actual allocation size, set only on success.
+ *
+ * Return linear-mapped shared memory, or NULL on failure. Release through
+ * dma_free_contiguous() with __DMA_ATTR_ALLOC_CC_SHARED.
+ */
+static struct page *__dma_alloc_shared_contiguous(struct device *dev,
+		size_t size, gfp_t gfp, size_t *alloc_size)
+{
+	unsigned long attrs = __DMA_ATTR_ALLOC_CC_SHARED;
+	struct page *page;
+	void *addr;
+
+	if (cc_shared_round_size(size, &size))
+		return NULL;
+
+	page = __dma_alloc_contiguous(dev, size, gfp, attrs);
+	if (!page)
+		return page;
+
+	/*
+	 * Shared allocations require a linear-map address, but CMA can return
+	 * highmem pages
+	 */
+	if (PageHighMem(page)) {
+		__dma_free_contiguous(dev, page, size);
+		return NULL;
+	}
+
+	addr = page_address(page);
+	if (cc_make_shared(addr, size)) {
+		/* Conversion failure may leave partially shared pages. */
+		pr_warn_ratelimited("leaking shared DMA CMA allocation\n");
+		return NULL;
+	}
+
+	if (alloc_size)
+		*alloc_size = size;
+
+	return page;
+}
+
+/**
+ * __dma_free_shared_contiguous() - restore and release shared CMA memory
+ * @dev: Device used for allocation, or NULL.
+ * @page: First page returned by __dma_alloc_shared_contiguous().
+ * @size: Requested allocation size in bytes.
+ *
+ * Retain the allocation if restoring private state fails.
+ */
+static void __dma_free_shared_contiguous(struct device *dev, struct page *page,
+		size_t size)
+{
+	might_sleep();
+	if (WARN_ON_ONCE(cc_shared_round_size(size, &size)))
+		return;
+
+	if (cc_make_private(page_address(page), size)) {
+		pr_warn_ratelimited("leaking shared DMA CMA allocation\n");
+		return;
+	}
+
+	__dma_free_contiguous(dev, page, size);
+}
+
 /**
  * dma_alloc_contiguous() - allocate contiguous pages
  * @dev:   Pointer to device for which the allocation is performed.
@@ -481,12 +576,19 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
  * global area as the addresses within one page are always contiguous, so
  * there is no need to waste CMA pages for that kind; it also helps reduce
  * fragmentations.
+ *
+ * With __DMA_ATTR_ALLOC_CC_SHARED, round the size to the sharing granule and
+ * return zeroed, linear-mapped shared CMA memory. Release it with
+ * dma_free_contiguous() using the same attributes and requested size.
  */
 struct page *dma_alloc_contiguous(struct device *dev, size_t size,
 		gfp_t gfp, unsigned long attrs, size_t *alloc_size)
 {
 	struct page *page;
 
+	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED)
+		return __dma_alloc_shared_contiguous(dev, size, gfp, alloc_size);
+
 	page = __dma_alloc_contiguous(dev, size, gfp, attrs);
 	if (page && alloc_size)
 		*alloc_size = size;
@@ -501,35 +603,20 @@ struct page *dma_alloc_contiguous(struct device *dev, size_t size,
  * @size:  Size of allocated pages.
  * @attrs: DMA allocation attributes used for allocation.
  *
- * This function releases memory allocated by dma_alloc_contiguous(). As the
- * cma_release returns false when provided pages do not belong to contiguous
- * area and true otherwise, this function then does a fallback
- * free_pages_exact() upon a false-return.
+ * Release CMA allocations to their CMA area and other pages to the buddy
+ * allocator.
+ *
+ * With __DMA_ATTR_ALLOC_CC_SHARED, @page must come from a matching shared
+ * allocation. Round @size to the sharing granule and make the memory
+ * private before releasing it to CMA. Retain it if the transition fails.
  */
 void dma_free_contiguous(struct device *dev, struct page *page, size_t size,
 		unsigned long attrs)
 {
-	unsigned int count = PAGE_ALIGN(size) >> PAGE_SHIFT;
-
-	/* if dev has its own cma, free page from there */
-	if (dev && dev->cma_area) {
-		if (cma_release(dev->cma_area, page, count))
-			return;
-	} else {
-		/*
-		 * otherwise, page is from either per-numa cma or default cma
-		 */
-#ifdef CONFIG_DMA_NUMA_CMA
-		if (cma_release(dma_contiguous_numa_area[page_to_nid(page)],
-					page, count))
-			return;
-#endif
-		if (cma_release(dma_contiguous_default_area, page, count))
-			return;
-	}
+	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED)
+		return __dma_free_shared_contiguous(dev, page, size);
 
-	/* not in any cma, free from buddy */
-	free_pages_exact(page_address(page), size);
+	__dma_free_contiguous(dev, page, size);
 }
 
 /*
-- 
2.43.0


