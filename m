Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7412A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QXVteRnE;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ceVsaZEX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oJlQRMadyPtRC8tt82YmNP45U8YAO2twrGPVexxlvbo=; b=QXVteRnEeDFM6e
	KBUdPOj6qUYR3SOQ0SzBAXdEa8lrXj4Gtcby9GKDiWpcn5k0MaSY5M4ivAsNR+TVb3UdBikmbloXM
	gCpKZEqFJ4BPS9+C/e9yObSuEm+9AOvC+FJ1jglG6dspbw9E8F+Q6S3Ip8u1DCy0sCj586eDeg98X
	U0nlpK3jDktZc/zsY3CSP0Ad1hbNOJhYLDF4o3RcsHQYqRSzP/5rQvybIbc62jzS9M/CVJkCh5Jji
	06xFr3lskBdhGqLQ7O8emGe5VHjo57URuZamucjQggA4rPYpKIruOj6x0Lz5x72T7YMmXt4AzXCLg
	3jjtQw0PNQrbpw1so5Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98n-00000008F7W-2AQH;
	Mon, 14 Dec 2026 16:43:09 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98V-00000008Esu-455H
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:42:56 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7F09A143D;
	Mon, 14 Dec 2026 08:42:48 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BFF8D3F628;
	Mon, 14 Dec 2026 08:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266571; bh=CH7QQV+4oEjtP6x4GcgEJ5Mp+vfI4AojVNNNuTzd94M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ceVsaZEX4Pq2WvfpbAdpDbDBMZm7wXIygShL8dE/GEyTEgQxotqkxDWeHIM0On+Ul
	 1+ddnCgfnH17mhjYa0I8oyz4xJWUiMLnttgOQc8rAFbnNtfmbQXPuZeIy0op/E3D0v
	 JyTrIiE0qGXYiYoAogc9iX9NMJfhevENn7CyL3BI=
From: Ryan Roberts <ryan.roberts@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org
Subject: [PATCH v1 14/14] arm64: Skip redundant BBM flushes for full-range protection commits
Date: Mon, 14 Dec 2026 16:41:54 +0000
Message-ID: <20261214164156.176202-15-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_084252_142263_01F82C11 
X-CRM114-Status: GOOD (  17.63  )
X-Spam-Score: -4.4 (----)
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

The protection start path already unfolds partial contiguous blocks and
invalidates their translations where BBM requires it. A commit covering
the same range preserves the resulting layout, so flushing its edges
again is redundant.

Pass a full_range flag to modify_prot_commit_ptes() and skip the extra
flush when it is set. Keep the edge flush for subrange commits, which
can split a contiguous block that the start path cleared in full.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/arm64/include/asm/pgtable.h |  2 +-
 arch/arm64/mm/mmu.c              |  6 +++---
 include/linux/pgtable.h          |  3 ++-
 mm/mprotect.c                    | 18 +++++++++++-------
 4 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index c3f4cf827295..6b98df76e699 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1572,7 +1572,7 @@ extern pte_t modify_prot_start_ptes(struct vm_area_struct *vma,
 #define modify_prot_commit_ptes modify_prot_commit_ptes
 extern void modify_prot_commit_ptes(struct vm_area_struct *vma, unsigned long addr,
 				    pte_t *ptep, pte_t old_pte, pte_t pte,
-				    unsigned int nr);
+				    unsigned int nr, bool full_range);
 
 #ifdef CONFIG_ARM64_CONTPTE
 
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index e30c01edfc7f..e1a66cd7f124 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -2334,7 +2334,7 @@ pte_t ptep_modify_prot_start(struct vm_area_struct *vma, unsigned long addr, pte
 
 void modify_prot_commit_ptes(struct vm_area_struct *vma, unsigned long addr,
 			     pte_t *ptep, pte_t old_pte, pte_t pte,
-			     unsigned int nr)
+			     unsigned int nr, bool full_range)
 {
 #ifdef CONFIG_ARM64_CONTPTE
 	VM_WARN_ON(pte_cont(old_pte) != pte_cont(pte));
@@ -2348,7 +2348,7 @@ void modify_prot_commit_ptes(struct vm_area_struct *vma, unsigned long addr,
 		 * addresses which may be transitioning contpte -> !contpte
 		 * before installing their PTEs.
 		 */
-		if (!IS_ALIGNED(addr | end, CONT_PTE_SIZE) &&
+		if (!full_range && !IS_ALIGNED(addr | end, CONT_PTE_SIZE) &&
 		    !system_supports_bbml3()) {
 			unsigned long head_end = ALIGN(addr, CONT_PTE_SIZE);
 			unsigned long tail_start = ALIGN_DOWN(end, CONT_PTE_SIZE);
@@ -2376,7 +2376,7 @@ void modify_prot_commit_ptes(struct vm_area_struct *vma, unsigned long addr,
 void ptep_modify_prot_commit(struct vm_area_struct *vma, unsigned long addr, pte_t *ptep,
 			     pte_t old_pte, pte_t pte)
 {
-	modify_prot_commit_ptes(vma, addr, ptep, old_pte, pte, 1);
+	modify_prot_commit_ptes(vma, addr, ptep, old_pte, pte, 1, true);
 }
 
 /*
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 7193790f4362..23af89310498 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -1764,6 +1764,7 @@ static inline pte_t modify_prot_start_ptes(struct vm_area_struct *vma,
  * @old_pte: Old page table entry (for the first entry) which is now cleared.
  * @pte: New page table entry to be set.
  * @nr: Number of entries.
+ * @full_range: True if same range covered by matching modify_prot_start_ptes().
  *
  * May be overridden by the architecture; otherwise, implemented as a simple
  * loop over ptep_modify_prot_commit().
@@ -1776,7 +1777,7 @@ static inline pte_t modify_prot_start_ptes(struct vm_area_struct *vma,
  */
 #ifndef modify_prot_commit_ptes
 static inline void modify_prot_commit_ptes(struct vm_area_struct *vma, unsigned long addr,
-		pte_t *ptep, pte_t old_pte, pte_t pte, unsigned int nr)
+		pte_t *ptep, pte_t old_pte, pte_t pte, unsigned int nr, bool full_range)
 {
 	int i;
 
diff --git a/mm/mprotect.c b/mm/mprotect.c
index 0c25c15aabb3..aa3724f6cfc8 100644
--- a/mm/mprotect.c
+++ b/mm/mprotect.c
@@ -119,7 +119,8 @@ static int mprotect_folio_pte_batch(struct folio *folio, pte_t *ptep,
 /* Set nr_ptes number of ptes, starting from idx */
 static __always_inline void prot_commit_flush_ptes(struct vm_area_struct *vma,
 		unsigned long addr, pte_t *ptep, pte_t oldpte, pte_t ptent,
-		int nr_ptes, int idx, bool set_write, struct mmu_gather *tlb)
+		int nr_ptes, int idx, bool set_write, bool full_range,
+		struct mmu_gather *tlb)
 {
 	/*
 	 * Advance the position in the batch by idx; note that if idx > 0,
@@ -133,7 +134,7 @@ static __always_inline void prot_commit_flush_ptes(struct vm_area_struct *vma,
 	if (set_write)
 		ptent = pte_mkwrite(ptent, vma);
 
-	modify_prot_commit_ptes(vma, addr, ptep, oldpte, ptent, nr_ptes);
+	modify_prot_commit_ptes(vma, addr, ptep, oldpte, ptent, nr_ptes, full_range);
 	if (pte_needs_flush(oldpte, ptent))
 		tlb_flush_pte_range(tlb, addr, nr_ptes * PAGE_SIZE);
 }
@@ -173,7 +174,7 @@ static __always_inline void commit_anon_folio_batch(struct vm_area_struct *vma,
 		struct folio *folio, struct page *first_page, unsigned long addr, pte_t *ptep,
 		pte_t oldpte, pte_t ptent, int nr_ptes, struct mmu_gather *tlb)
 {
-	bool expected_anon_exclusive;
+	bool expected_anon_exclusive, full_range;
 	int batch_idx = 0;
 	int len;
 
@@ -181,8 +182,10 @@ static __always_inline void commit_anon_folio_batch(struct vm_area_struct *vma,
 		expected_anon_exclusive = PageAnonExclusive(first_page + batch_idx);
 		len = page_anon_exclusive_batch(batch_idx, nr_ptes,
 					first_page, expected_anon_exclusive);
+		full_range = !batch_idx && len == nr_ptes;
 		prot_commit_flush_ptes(vma, addr, ptep, oldpte, ptent, len,
-				       batch_idx, expected_anon_exclusive, tlb);
+				       batch_idx, expected_anon_exclusive,
+				       full_range, tlb);
 		batch_idx += len;
 		nr_ptes -= len;
 	}
@@ -197,7 +200,7 @@ static __always_inline void set_write_prot_commit_flush_ptes(struct vm_area_stru
 	if (vma_test(vma, VMA_SHARED_BIT)) {
 		set_write = can_change_shared_pte_writable(vma, ptent);
 		prot_commit_flush_ptes(vma, addr, ptep, oldpte, ptent, nr_ptes,
-				       /* idx = */ 0, set_write, tlb);
+				       /* idx = */ 0, set_write, true, tlb);
 		return;
 	}
 
@@ -205,7 +208,7 @@ static __always_inline void set_write_prot_commit_flush_ptes(struct vm_area_stru
 		    (folio && folio_test_anon(folio));
 	if (!set_write) {
 		prot_commit_flush_ptes(vma, addr, ptep, oldpte, ptent, nr_ptes,
-				       /* idx = */ 0, set_write, tlb);
+				       /* idx = */ 0, set_write, true, tlb);
 		return;
 	}
 	commit_anon_folio_batch(vma, folio, page, addr, ptep, oldpte, ptent, nr_ptes, tlb);
@@ -320,7 +323,8 @@ static __always_inline void change_present_ptes(struct mmu_gather *tlb,
 			addr, ptep, oldpte, ptent, nr_ptes, tlb);
 	else
 		prot_commit_flush_ptes(vma, addr, ptep, oldpte, ptent,
-			nr_ptes, /* idx = */ 0, /* set_write = */ false, tlb);
+				nr_ptes, /* idx = */ 0, /* set_write = */ false,
+				/* full_range = */ true, tlb);
 }
 
 static long change_pte_range(struct mmu_gather *tlb,
-- 
2.43.0


