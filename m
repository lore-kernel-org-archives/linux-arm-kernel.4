Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FE3606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m4bVXo9k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIYvYRJX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C8rGCQSN6K9EEphz7TqyHFMVOr/BhNfG1WxQ0u3GdJ4=; b=m4bVXo9krScbpU
	puQvHtGMG0ErUhObePFTcBSPQ6eOYOi+8bk7TIma1oIbJs/RWW7D6ACfRoiQ/B+uz2WyaKanr+XbQ
	NmvEYYKdnX4H28J5nGK7j2/Jqlk9CjK3l2kVUndA/aO6DupYXT73Mc1J1TpFNvSMmcstiec1vT5Yo
	jffkWvNIx9m4CUx/0Gpn9i0hiDZ/cwMuNJS6QHRYlze9eRp6lqVQsm2/ZmhtNiH9pwEyB09xfJFhS
	CrRS6b53NnhIWl1OZw39bv2w8pMZkC48rzy4QmBsTXzqK3VPXEo9dIP0sX38eJBV+Mkw/cyKVkRjN
	qx1nPNjuGpLQTrjRe24A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhnr-0000000Cb8H-2tPN;
	Wed, 16 Dec 2026 05:43:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhnq-0000000Cb7O-1ypP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:43:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 26D954123A;
	Wed, 16 Dec 2026 05:43:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84CEB1F00936;
	Wed, 16 Dec 2026 05:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399830;
	bh=C8rGCQSN6K9EEphz7TqyHFMVOr/BhNfG1WxQ0u3GdJ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AIYvYRJX+K8tpL+1WHr7k6+/eTOoHvNPP7iLaEREzLitTi6vjhlsrMtluJQ9mBLIa
	 1dEP+X42ckdFfwQTokcHrD4+rAEQxfqGMEnMJ7M0l8pV/vmr/6GIZuA6UY4E0PO5nm
	 Y0hYbd4FeL0tZ2iwhHQpNbv7i9dLMlcOMR5ZqUqIw0EOp1Z4QerSBnWt1Xe57hfOVl
	 VYL/Mn5VCs9s1KjHF/mayYu7haYEUVVEi/6Tp67orLePer/3u5Y13j1Lgu9LylrwXe
	 f+3rgNRO/WRKEp8mz1GdMiJ20D0uNvhUfpyF5YxJXiG9f6JS1pUPcdSXtOzH4iAvRU
	 sz3B01TwJXkcg==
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
Subject: [PATCH v12 22/37] dma-contiguous: Enforce shared-granule alignment and page counts
Date: Wed, 16 Dec 2026 11:07:52 +0530
Message-ID: <20261216053807.127524-23-aneesh.kumar@kernel.org>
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

Require shared allocations to meet the sharing granule's minimum
alignment. Reject requests if that minimum exceeds CONFIG_CMA_ALIGNMENT.
Keep alignment clamping for ordinary allocations unchanged.

Require shared page counts to cover whole granules and use the same
count for allocation and release.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/contiguous.c | 48 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 40 insertions(+), 8 deletions(-)

diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 70fb55392e65..f879878c7a8b 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -39,6 +39,7 @@
 
 #include <asm/page.h>
 
+#include <linux/cc_shared.h>
 #include <linux/memblock.h>
 #include <linux/err.h>
 #include <linux/sizes.h>
@@ -365,12 +366,33 @@ int __init dma_contiguous_reserve_area(phys_addr_t size, phys_addr_t base,
  * device specific contiguous memory area if available or the default
  * global one. Requires architecture specific dev_get_cma_area() helper
  * function.
+ *
+ * The requested alignment is capped at CONFIG_CMA_ALIGNMENT.
+ * Shared allocations require at least the architecture shared-granule
+ * alignment. Fail the allocation if that exceeds the CMA alignment limit.
+ *
+ * With __DMA_ATTR_ALLOC_CC_SHARED, @count must also be a multiple of the
+ * sharing granule in pages. Callers must round @count before allocation
+ * and pass the same rounded count to dma_release_from_contiguous().
  */
 struct page *dma_alloc_from_contiguous(struct device *dev, size_t count,
 		unsigned int align, unsigned long attrs, bool no_warn)
 {
-	if (align > CONFIG_CMA_ALIGNMENT)
-		align = CONFIG_CMA_ALIGNMENT;
+	unsigned int required_align = 0;
+
+	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED) {
+		size_t granule = cc_shared_granule_size();
+
+		if (!IS_ALIGNED(count, granule >> PAGE_SHIFT))
+			return NULL;
+
+		required_align = get_order(granule);
+	}
+
+	if (required_align > CONFIG_CMA_ALIGNMENT)
+		return NULL;
+
+	align = min(max(align, required_align), CONFIG_CMA_ALIGNMENT);
 
 	return cma_alloc(dev_get_cma_area(dev), count, align, no_warn);
 }
@@ -391,16 +413,17 @@ bool dma_release_from_contiguous(struct device *dev, struct page *pages,
 	return cma_release(dev_get_cma_area(dev), pages, count);
 }
 
-static struct page *cma_alloc_aligned(struct cma *cma, size_t size, gfp_t gfp)
+static struct page *cma_alloc_aligned(struct cma *cma, size_t size, gfp_t gfp,
+				      unsigned int align)
 {
-	unsigned int align = min(get_order(size), CONFIG_CMA_ALIGNMENT);
-
 	return cma_alloc(cma, size >> PAGE_SHIFT, align, gfp & __GFP_NOWARN);
 }
 
 static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 		gfp_t gfp, unsigned long attrs)
 {
+	unsigned int required_align = 0;
+	unsigned int align = get_order(size);
 #ifdef CONFIG_DMA_NUMA_CMA
 	int nid = dev_to_node(dev);
 #endif
@@ -408,8 +431,17 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 	/* CMA can be used only in the context which permits sleeping */
 	if (!gfpflags_allow_blocking(gfp))
 		return NULL;
+
+	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED)
+		required_align = get_order(cc_shared_granule_size());
+
+	if (required_align > CONFIG_CMA_ALIGNMENT)
+		return NULL;
+
+	align = min(max(align, required_align), CONFIG_CMA_ALIGNMENT);
 	if (dev->cma_area)
-		return cma_alloc_aligned(dev->cma_area, size, gfp);
+		return cma_alloc_aligned(dev->cma_area, size, gfp, align);
+
 	if (size <= PAGE_SIZE)
 		return NULL;
 
@@ -418,7 +450,7 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 		struct cma *cma = dma_contiguous_numa_area[nid];
 		struct page *page;
 		if (cma) {
-			page = cma_alloc_aligned(cma, size, gfp);
+			page = cma_alloc_aligned(cma, size, gfp, align);
 			if (page)
 				return page;
 		}
@@ -427,7 +459,7 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 	if (!dma_contiguous_default_area)
 		return NULL;
 
-	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp);
+	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp, align);
 }
 
 /**
-- 
2.43.0


