Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFFE606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Op11HiiO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i67d2Lnf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2ghFFUhGi4LJtpOyiLentf64DCRMrHVc0FgBwcaEQyw=; b=Op11HiiOeu9JI0
	5gLLopztwSEhndOiZhMNUTGg50UvgEcZpl2Z78R+Aww8Fq6m7irB1nFb2nolqvrL/1y9paI/gW7Ly
	8sWJN3hwmGWfdMxfNWfmOlcDxspdUwC7ZkuyCVSNehJLW1/iV1SsrBhD56ZtNiazg66QM5p9807Rj
	vk/rteeGT5DkqMHvm0ylw2FVyccgNfkYqSGKrOxMMow0NtsYiwABZXNHJanQE5U4UTp+vrZmFryI/
	OmtikFBPzMo63rYiHa1LB+B7PAq7hjcis3yluQePnh6Ou9WdpU1M0IpbWISIje7/YA7A8/Dz7zfDT
	xS8AUSaGWNl8YZL0GmWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhlk-0000000Ca8M-3GTQ;
	Wed, 16 Dec 2026 05:41:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhlj-0000000Ca7r-2vDS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:41:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 70589416B8;
	Wed, 16 Dec 2026 05:41:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A79141F0156B;
	Wed, 16 Dec 2026 05:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399699;
	bh=2ghFFUhGi4LJtpOyiLentf64DCRMrHVc0FgBwcaEQyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i67d2LnfVjyLVNxgikpRnreftRpVNxkLwWjVgLCcueV12/+nDmooOwzdVjuNGOCYn
	 8C6FfUQYu0jGPR6q9ZMfIAJPeduR7kafqiv5OdhC/L1zkHaFGEp7s4ixjgTeXL9Qxl
	 tq3LiOJasIZmwfRGpyFEaFdAcyKv7gYpiHHGqv01fIQOcriSJduPwyPBYITTl9h4Dl
	 ggulp7TbU6iOPOycEjpxoO05qSe9n/PnjXYvkmy8uN2p6mKDGCBq1CNeV9Tco0zkMv
	 NgkOko0gVKeDPrcYTg6GsaCv1GkmOBVqwwBvfrGAeguFqVEpERMZmsaRcn6bZXhVnl
	 2pTyxrjEqGlzg==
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
Subject: [PATCH v12 13/37] mm: Avoid zeroing CoCo shared allocations twice
Date: Wed, 16 Dec 2026 11:07:43 +0530
Message-ID: <20261216053807.127524-14-aneesh.kumar@kernel.org>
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

cc_make_shared() now clears memory as part of the private-to-shared
transition. The subsequent memset() in alloc_cc_shared_node() therefore
clears the same allocation again.

Remove that memset() and leave __GFP_ZERO masked when memory encryption
is active. When encryption is inactive, set __GFP_ZERO so the page
allocator supplies zeroed memory.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 mm/cc_shared.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/mm/cc_shared.c b/mm/cc_shared.c
index e60e2269adb6..7f114ea68ae4 100644
--- a/mm/cc_shared.c
+++ b/mm/cc_shared.c
@@ -120,6 +120,9 @@ int cc_make_private(void *addr, size_t size)
  * allocation or free individual pages. Release the entire allocation with
  * free_cc_shared().
  *
+ * When memory encryption is active, making the allocation shared always
+ * zeroes it. Clear __GFP_ZERO before allocating to avoid zeroing it twice.
+ *
  * Must be called from sleepable context.
  * Return: The allocation's linear-map address, or NULL on failure.
  */
@@ -148,7 +151,10 @@ void *alloc_cc_shared_node(int nid, gfp_t gfp, size_t len)
 	 */
 	gfp &= ~(__GFP_HIGHMEM | __GFP_MOVABLE);
 	gfp |= __GFP_COMP;
-	gfp &= ~__GFP_ZERO;
+	if (encrypted)
+		gfp &= ~__GFP_ZERO;
+	else
+		gfp |= __GFP_ZERO;
 
 	if (nid == NUMA_NO_NODE)
 		page = alloc_pages(gfp, order);
@@ -171,7 +177,6 @@ void *alloc_cc_shared_node(int nid, gfp_t gfp, size_t len)
 		return NULL;
 	}
 
-	memset(addr, 0, size);
 	return addr;
 }
 EXPORT_SYMBOL_GPL(alloc_cc_shared_node);
-- 
2.43.0


