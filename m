Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CAB606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HAGib3b0;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Lk5tcW8E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TsCdiyvaWsE1Do0jLbS3o82GrZX41DgpRUK27PuDM/U=; b=HAGib3b00TXNiz
	LYKaG9hzLzqwpPOME+vDNIZzBUtIq+/BHyctO++IJfnAuBrdN/O00eNhjVnvbr9L/k0yVVs1yQO1N
	Z/luSAO17zFORHCNXMUxMo+SjD9bxy0FFPvQqqLSZRzYtnFwY8ygpasqwb5LzuzYU/DtFMl928xXf
	yyb9jvAUlUK0twVrC4uU9n79tqdF86un9iBDBGxCsnUeMX6ZqRpG1lSgWOnzdgZ0wneYDSq4vReAK
	Q1o1CwiX1feW6+21kk+bHX3rLEGDuqkLvUHaYvg/yS+FkE5nK409sKY07LaCdv58oe85JcF+bUFb4
	Y1vKZD/vb6c/fupA3Oqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98H-00000008Eab-158g;
	Mon, 14 Dec 2026 16:42:37 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd989-00000008EUh-2Xar
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:42:30 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 29D0C1476;
	Mon, 14 Dec 2026 08:42:26 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4EA823F628;
	Mon, 14 Dec 2026 08:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266548; bh=aKMlRgAIeYOoSzTtRjpoblHnFgxqG+nulwLsNuEJpgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Lk5tcW8ExesP0fgLjR9kxxFVPYTmNXIFMn/y+DPnHD2yq3F19amKkpQbr+RBAtjJU
	 mI08xVXwbjlEas9Zl5/lwJyWF3AmV0Mf0AB8zaUIdhgAHiHSbkK0xf0sHjpOk6drPS
	 a4fkL7cQDjy8I89rZJpDMLRdsWzIzB5dGtvcFq5g=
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
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v1 06/14] mm/userfaultfd: synchronize pending TLB flushes at fill and move destinations
Date: Mon, 14 Dec 2026 16:41:46 +0000
Message-ID: <20261214164156.176202-7-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_084229_745577_FC9B40E4 
X-CRM114-Status: GOOD (  16.62  )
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

MADV_DONTNEED can clear a destination PTE/PMD and drop the PTL while its
mmu_gather still has a flush pending. Userfaultfd can race to install a
supplied page or the zero page in the empty PTE/PMD.

These races can violate arm64's BBM requirement (see R_WHZWS, Arm ARM
DDI 0487 M.c, D8.17.1). It is understood that other architectures are
immune.

Call sync_tlb_flush_for_bbm_range() in these paths. If the arch opts in,
flush the extent if the VMA has any pending tlb flushes.

Do this for a moved swap entry too: a later swap-in or swapoff can make
the destination present without flushing the translation that preceded
the move.

Fixes: ad465cae96b4 ("userfaultfd: UFFDIO_COPY and UFFDIO_ZEROPAGE")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 mm/huge_memory.c |  1 +
 mm/internal.h    |  5 +++--
 mm/rmap.c        |  6 ++++--
 mm/userfaultfd.c | 20 ++++++++++++++------
 4 files changed, 22 insertions(+), 10 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index a683a08c4357..e233ff3d4330 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3052,6 +3052,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 		_dst_pmd = pmd_mkuffd(_dst_pmd);
 	}
 
+	sync_tlb_flush_for_bbm_range(dst_vma, dst_addr, HPAGE_PMD_SIZE);
 	set_pmd_at(mm, dst_addr, dst_pmd, _dst_pmd);
 
 	src_pgtable = pgtable_trans_huge_withdraw(mm, src_pmd);
diff --git a/mm/internal.h b/mm/internal.h
index cb8bcac72f4f..fe1d51c631f8 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1242,7 +1242,7 @@ extern struct workqueue_struct *mm_percpu_wq;
 void try_to_unmap_flush(void);
 bool try_to_unmap_flush_pending(void);
 void try_to_unmap_flush_dirty(void);
-void flush_tlb_batched_pending(struct mm_struct *mm);
+bool flush_tlb_batched_pending(struct mm_struct *mm);
 #else
 static inline void try_to_unmap_flush(void)
 {
@@ -1254,8 +1254,9 @@ static inline bool try_to_unmap_flush_pending(void)
 static inline void try_to_unmap_flush_dirty(void)
 {
 }
-static inline void flush_tlb_batched_pending(struct mm_struct *mm)
+static inline bool flush_tlb_batched_pending(struct mm_struct *mm)
 {
+	return false;
 }
 #endif /* CONFIG_ARCH_WANT_BATCHED_UNMAP_TLB_FLUSH */
 
diff --git a/mm/rmap.c b/mm/rmap.c
index 93355f076854..7fb38703faa2 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -802,8 +802,9 @@ static bool should_defer_flush(struct mm_struct *mm, enum ttu_flags flags)
  * This must be called under the PTL so that an access to the batch counters
  * that is potentially a "reclaim vs mprotect/munmap/etc" race will synchronize
  * via the PTL.
+ * Returns true if this call flushed the entire mm.
  */
-void flush_tlb_batched_pending(struct mm_struct *mm)
+bool flush_tlb_batched_pending(struct mm_struct *mm)
 {
 	/*
 	 * Read flushed before pending. Pairs with atomic_set_release() in
@@ -813,7 +814,7 @@ void flush_tlb_batched_pending(struct mm_struct *mm)
 	const int pending = atomic_read(&mm->tlb_flush_batch_pending);
 
 	if (pending == flushed)
-		return;
+		return false;
 
 	flush_tlb_mm(mm);
 	/*
@@ -822,6 +823,7 @@ void flush_tlb_batched_pending(struct mm_struct *mm)
 	 * flush.
 	 */
 	atomic_set(&mm->tlb_flush_batch_flushed, pending);
+	return true;
 }
 #else
 static void set_tlb_ubc_flush_pending(struct mm_struct *mm, pte_t pteval,
diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index cad4af2e46eb..c2015ddcbe00 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -321,16 +321,21 @@ static bool mfill_file_over_size(struct vm_area_struct *dst_vma,
 	return offset >= max_off;
 }
 
-static void mfill_sync_tlb(struct vm_area_struct *vma, bool page_in_cache)
+static void mfill_sync_tlb(struct vm_area_struct *vma, unsigned long addr,
+			   bool page_in_cache)
 {
 	/*
 	 * Reclaim can unmap a shmem folio and defer its TLB flush. A private
 	 * UFFDIO_COPY or UFFDIO_ZEROPAGE bypasses that folio's lock. Flush
 	 * before mapping the anonymous copy or the zero page so CPUs cannot
-	 * still read the old folio through a cached translation.
+	 * still read the old folio through a cached translation. The full-mm
+	 * flush also covers any pending BBM invalidation at addr.
 	 */
-	if (!page_in_cache && vma->vm_file)
-		flush_tlb_batched_pending(vma->vm_mm);
+	if (!page_in_cache && vma->vm_file &&
+	    flush_tlb_batched_pending(vma->vm_mm))
+		return;
+
+	sync_tlb_flush_for_bbm_range(vma, addr, PAGE_SIZE);
 }
 
 /*
@@ -407,7 +412,7 @@ static int mfill_atomic_install_pte(pmd_t *dst_pmd,
 	 */
 	inc_mm_counter(dst_mm, mm_counter(folio));
 
-	mfill_sync_tlb(dst_vma, page_in_cache);
+	mfill_sync_tlb(dst_vma, dst_addr, page_in_cache);
 	set_pte_at(dst_mm, dst_addr, dst_pte, _dst_pte);
 
 	if (page_in_cache)
@@ -662,7 +667,7 @@ static int mfill_atomic_pte_zeropage(struct mfill_state *state)
 		goto out_unlock;
 	}
 
-	mfill_sync_tlb(dst_vma, false);
+	mfill_sync_tlb(dst_vma, dst_addr, false);
 	set_pte_at(dst_vma->vm_mm, dst_addr, dst_pte, _dst_pte);
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
 	ret = 0;
@@ -1345,6 +1350,7 @@ static long move_present_ptes(struct mm_struct *mm,
 			orig_dst_pte = pte_mkuffd(orig_dst_pte);
 		}
 
+		sync_tlb_flush_for_bbm_range(dst_vma, dst_addr, PAGE_SIZE);
 		set_pte_at(mm, dst_addr, dst_pte, orig_dst_pte);
 
 		src_addr += PAGE_SIZE;
@@ -1434,6 +1440,7 @@ static int move_swap_pte(struct mm_struct *mm, struct vm_area_struct *dst_vma,
 	/* Re-arm RWP on the moved swap entry if dst_vma is RWP-registered. */
 	if (userfaultfd_rwp(dst_vma))
 		orig_src_pte = pte_swp_mkuffd(orig_src_pte);
+	sync_tlb_flush_for_bbm_range(dst_vma, dst_addr, PAGE_SIZE);
 	set_pte_at(mm, dst_addr, dst_pte, orig_src_pte);
 	double_pt_unlock(dst_ptl, src_ptl);
 
@@ -1474,6 +1481,7 @@ static int move_zeropage_pte(struct mm_struct *mm,
 	}
 
 	ptep_clear_flush(src_vma, src_addr, src_pte);
+	sync_tlb_flush_for_bbm_range(dst_vma, dst_addr, PAGE_SIZE);
 	set_pte_at(mm, dst_addr, dst_pte, zero_pte);
 	double_pt_unlock(dst_ptl, src_ptl);
 
-- 
2.43.0


