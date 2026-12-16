Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABBF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pL3H860J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCdm0aI4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Vnr3qfelvEKU9o9lwjnG/SKqQ0InlboLlk1CwDyCwTA=; b=pL3H860JtcniLS
	GIsn/7+O+xdfZ5wgUUqTMpOnoCLlSo5sQKkZXti3UgpI3W00kpnhj76c11oCS41KuHUtRM5ARIW3M
	d6yNrA76RbYeD6VIL7BftVisu3b1hyh3v54n6WpJC40SfJB1qs+QrVPKeWgkf1aTYG8pLaK6QtUFr
	69t6zyjfDKFZc8lbTCav74Eh9/ENAAqSaiN4BoywgyAy2LyfR5nmBVTPXH87Fh9tXYRdqrDuX2Hb0
	rzR82JGM81niVNVCEIEOPfBA7OiJ+bJ0ODLR9LXDBw83T6yslCSH9RgXLWZmr0UaBykEChkx5EXrM
	G8YrPaACAan05h5yZ05w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdho6-0000000CbHc-3Z91;
	Wed, 16 Dec 2026 05:44:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdho4-0000000CbG5-47Iu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:44:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A5315403B1;
	Wed, 16 Dec 2026 05:44:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDA1F1F01565;
	Wed, 16 Dec 2026 05:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399844;
	bh=Vnr3qfelvEKU9o9lwjnG/SKqQ0InlboLlk1CwDyCwTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WCdm0aI4praw+JJYb8lSiGSDVwplkZVNmcXIzP2kOYiVc3FBtljgCdJEm1WYw+0/v
	 GUoBWekPmiu3Lu38R6RdArj5DyaTybdx62ohk51thNSdQCBOHsVm2VMaY90YH7DVzM
	 IG10gR3Nnfu8NWHO9vH1Sg6MLNh7xB6hd+HUFhH+9xsenL9QYnNha5KAFX+a4RLFy3
	 3Kk/KW91ej/JG7fOLJ61qKs9XQzlpLvYZtToeIklqFHPdf83c8o5oPQARlU+PGjlQ4
	 PRUCQugYX8sbrdPefwwnJEbZvY5IQZu0hR8p9FM1KZZObGzLKigqPkPLC7xh9G7rj+
	 wX+UyZWgj0Abw==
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
Subject: [PATCH v12 23/37] dma-contiguous: Support allocations without a device
Date: Wed, 16 Dec 2026 11:07:53 +0530
Message-ID: <20261216053807.127524-24-aneesh.kumar@kernel.org>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow NULL devices in dma_alloc_contiguous() and dma_free_contiguous().
Use NUMA_NO_NODE when no device is supplied and skip device-specific CMA
access. This prepares the shared CMA helpers for atomic-pool use.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/contiguous.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index f879878c7a8b..1ef120027055 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -425,7 +425,10 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 	unsigned int required_align = 0;
 	unsigned int align = get_order(size);
 #ifdef CONFIG_DMA_NUMA_CMA
-	int nid = dev_to_node(dev);
+	int nid = NUMA_NO_NODE;
+
+	if (dev)
+		nid = dev_to_node(dev);
 #endif
 
 	/* CMA can be used only in the context which permits sleeping */
@@ -439,7 +442,7 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 		return NULL;
 
 	align = min(max(align, required_align), CONFIG_CMA_ALIGNMENT);
-	if (dev->cma_area)
+	if (dev && dev->cma_area)
 		return cma_alloc_aligned(dev->cma_area, size, gfp, align);
 
 	if (size <= PAGE_SIZE)
@@ -509,7 +512,7 @@ void dma_free_contiguous(struct device *dev, struct page *page, size_t size,
 	unsigned int count = PAGE_ALIGN(size) >> PAGE_SHIFT;
 
 	/* if dev has its own cma, free page from there */
-	if (dev->cma_area) {
+	if (dev && dev->cma_area) {
 		if (cma_release(dev->cma_area, page, count))
 			return;
 	} else {
-- 
2.43.0


