Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7C460A261C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jSv8CQql;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKwCpVI2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gxCb4GkWxFrq2SeJQ6bNMz+frEogMEP7eW9VtPbnMlY=; b=jSv8CQqlsGNuUm
	yCKZZgjIC/woyo6BnEnzOSVriIsTKjWuUH4k5qkl0d9/7kL+Eh9bhJorNf6ga921eYBWmBPFR9qNL
	wa3XLha/CGZiyOjdbkn+Gc2h2NEEhFobBzHLAkdf8rQ1oySZYh7FboRV9nezldA79RlhYmGoXzW11
	yuoC18JMhoLPHVB4ZCBeQC1HjCu5osQ+OV5TQJznMpuowgi4c1sVFskCDJFYMVTGt4Qw3hWOrzadF
	k9HkCZaSrFMBRZUwURWutly0oKQtOJQWc5cICVBK73ZnOK+oil5VHWN+dF8AEl9+vZGF2cl+cpNf7
	Pk4UpSBa6dzpRge0da2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhoa-0000000CbTC-0zJO;
	Wed, 16 Dec 2026 05:44:36 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhoY-0000000CbRh-2FGr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:44:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CB3A4620AE;
	Wed, 16 Dec 2026 05:44:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1D701F00936;
	Wed, 16 Dec 2026 05:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399873;
	bh=gxCb4GkWxFrq2SeJQ6bNMz+frEogMEP7eW9VtPbnMlY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cKwCpVI2DY8FZro/4Eb1cng/YDYnPqzPkB9Xb91AIS0lcnp5NVY+HxafY2jR5AiE7
	 WqUHQlVngaOjyxSlMmDlMA11fai77fkNrh5atwO1FxslFQ28ISn8vVKWBHOERcwQfi
	 Pf6lKa52nIo1FEWAT2rLL2VLvZYaHhSUJxKVmpD+FsA6hHfpi3+Na4rY/UK/H51geS
	 2//2dVzha+EuhS0AE1IWmPV004OoP1fEu0+KYO7XzNC/T+3cqojvxPjM8pF2hZFViq
	 9NhO0a78lJblqzBQei8uFrGUcH6zJNrM2AV0s6UNTKANybXsO22JlKRHdR6uPzHbE6
	 5ZZOJmMHEJDVw==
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
Subject: [PATCH v12 25/37] dma-pool: Use CoCo shared allocation helpers for atomic pools
Date: Wed, 16 Dec 2026 11:07:55 +0530
Message-ID: <20261216053807.127524-26-aneesh.kumar@kernel.org>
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

Use dma_alloc_contiguous() with __DMA_ATTR_ALLOC_CC_SHARED for shared
CMA allocations and alloc_cc_shared() for buddy fallback. Obtain the
actual CMA allocation size from dma_alloc_contiguous() and the shared
buddy allocation size through cc_shared_alloc_size(). Use that size for
mapping, pool registration and accounting.

Atomic DMA pools never free their backing memory, so there is no need to
track whether an allocation came from CMA.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/pool.c | 85 +++++++++++++++++++++++++++++------------------
 1 file changed, 53 insertions(+), 32 deletions(-)

diff --git a/kernel/dma/pool.c b/kernel/dma/pool.c
index 088149b99103..372183bde445 100644
--- a/kernel/dma/pool.c
+++ b/kernel/dma/pool.c
@@ -4,12 +4,12 @@
  * Copyright (C) 2020 Google LLC
  */
 #include <linux/cma.h>
+#include <linux/cc_shared.h>
 #include <linux/debugfs.h>
 #include <linux/dma-map-ops.h>
 #include <linux/dma-direct.h>
 #include <linux/init.h>
 #include <linux/genalloc.h>
-#include <linux/set_memory.h>
 #include <linux/slab.h>
 #include <linux/workqueue.h>
 #include <linux/cc_platform.h>
@@ -82,46 +82,68 @@ static bool cma_in_zone(gfp_t gfp)
 	return true;
 }
 
+static struct page *atomic_pool_alloc_single(struct dma_gen_pool *dma_pool,
+		unsigned int order, gfp_t gfp, bool *from_cma, size_t *alloc_size)
+{
+	size_t size = PAGE_SIZE << order;
+	unsigned long attrs = 0;
+	struct page *page;
+	void *addr;
+
+	*from_cma = false;
+
+	if (dma_pool->cc_shared)
+		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
+
+	if (cma_in_zone(gfp)) {
+		page = dma_alloc_contiguous(NULL, size, gfp, attrs, &size);
+		if (page) {
+			*from_cma = true;
+			*alloc_size = size;
+			return page;
+		}
+	}
+
+	if (dma_pool->cc_shared) {
+		addr = alloc_cc_shared(gfp | __GFP_NOWARN, size);
+		if (!addr)
+			return NULL;
+
+		*alloc_size = cc_shared_alloc_size(addr);
+		return virt_to_page(addr);
+	}
+
+	page = alloc_pages(gfp | __GFP_NOWARN, order);
+	if (page)
+		*alloc_size = size;
+
+	return page;
+}
+
 static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 			      gfp_t gfp)
 {
+	unsigned long attrs = 0;
 	unsigned int order;
 	struct page *page = NULL;
-	bool leak_pages = false;
+	bool from_cma;
 	void *addr;
 	int ret = -ENOMEM;
 	pgprot_t prot __maybe_unused;
 
+	if (dma_pool->cc_shared)
+		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
+
 	/* Cannot allocate larger than MAX_PAGE_ORDER */
 	order = min(get_order(pool_size), MAX_PAGE_ORDER);
 
 	do {
-		pool_size = 1 << (PAGE_SHIFT + order);
-		if (cma_in_zone(gfp))
-			page = dma_alloc_from_contiguous(NULL, 1 << order,
-							 order, 0, false);
-		if (!page)
-			page = alloc_pages(gfp | __GFP_NOWARN, order);
+		page = atomic_pool_alloc_single(dma_pool, order, gfp, &from_cma,
+						&pool_size);
 	} while (!page && order-- > 0);
 	if (!page)
 		goto out;
 
-	/*
-	 * Memory in the atomic DMA pools must be unencrypted, the pools do not
-	 * shrink so no re-encryption occurs in dma_direct_free().
-	 */
-	if (dma_pool->cc_shared) {
-		ret = set_memory_decrypted((unsigned long)page_to_virt(page),
-					   1 << order);
-		/*
-		 * On failure the encryption state of the pages is unknown,
-		 * so they must not be returned to the page allocator or CMA.
-		 * Leak them intentionally.
-		 */
-		if (ret)
-			goto out;
-	}
-
 	arch_dma_prep_coherent(page, pool_size);
 
 #ifdef CONFIG_DMA_DIRECT_REMAP
@@ -134,7 +156,7 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 			__builtin_return_address(0));
 	if (!addr) {
 		ret = -ENOMEM;
-		goto encrypt_pages;
+		goto free_pages;
 	}
 #else
 	addr = page_to_virt(page);
@@ -150,14 +172,13 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 remove_mapping:
 #ifdef CONFIG_DMA_DIRECT_REMAP
 	dma_common_free_remap(addr, pool_size);
-encrypt_pages:
+free_pages:
 #endif
-	if (dma_pool->cc_shared &&
-	    set_memory_encrypted((unsigned long)page_to_virt(page), 1 << order))
-		leak_pages = true;
-
-	if (!leak_pages &&
-	    !dma_release_from_contiguous(NULL, page, 1 << order))
+	if (from_cma)
+		dma_free_contiguous(NULL, page, pool_size, attrs);
+	else if (dma_pool->cc_shared)
+		free_cc_shared(page_to_virt(page));
+	else
 		__free_pages(page, order);
 out:
 	return ret;
-- 
2.43.0


