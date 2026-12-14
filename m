Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB65606A681
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XbpzGWGi;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=amhIOjeB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rD8bJ5XbVEShz0G9ObtSBk1K10tQ+AHOxDWFDZA1jJc=; b=XbpzGWGi4eAd64
	WMfiULvlQkNcPpr9qlemWIQkQv4SXYXgtTAd2qXB87QuGzpdR8LusIYYoDW8ktSLfCJyTwBVtn/jZ
	MHO6LID4TOryfWwSMmfCfIwf3wHGCd43GNeB73d8ZRnJHTFYHd19pK3wgA4u7Fe//nLFHzkgR1MF1
	BLU8DrBV6jxiDkYM6vxIJELJ+fvlPMKN6vmLkLbTUkbE/7XdQQYJqFjur5TsglfqCCXulHOiWOcKQ
	dP5YW2XBF7KJgKQymD65TYWlmku9nC7lzXv1nymH2nRXZll1Fl3Mf8vXa2SKKmlLWfIxuAsQV08TN
	PA4FNaZ6iwbjEmu/woNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98G-00000008EZp-2bhI;
	Mon, 14 Dec 2026 16:42:36 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd984-00000008EQl-0keW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:42:26 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 76A401758;
	Mon, 14 Dec 2026 08:42:20 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9EE743F628;
	Mon, 14 Dec 2026 08:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266543; bh=w6LaWodhvj1C7UHYdOY4pJAiJsTDw/6pELN6fz1rc3A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=amhIOjeBP1v4nmVghI94DboO0lcIJ+DyiEtQkYUVveVsqJuws44kFW8QcpFT/qwNM
	 V7sCxVREjpMm7uoVPX7S2Lky/PANEP4JqsQumR4KKaYwe2GUs2r6F42RCwYlHxg93x
	 4QBP3R32HkYzKTVb5z6J1fiCx65a8UWDh+quToTE=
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
Subject: [PATCH v1 04/14] mm: synchronize pending TLB flushes before installing fault mappings
Date: Mon, 14 Dec 2026 16:41:44 +0000
Message-ID: <20261214164156.176202-5-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_084224_318370_A696B121 
X-CRM114-Status: GOOD (  20.54  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Page-cache invalidation can clear a file PTE and drop the PTL before its
mmu_gather flushes. If the old folio is removed from the cache, a read
fault can install a different folio at the same address. The
pending-flush check for private write faults does not cover that read.

MADV_DONTNEED can likewise leave an empty slot with its old translation
still cached. An anonymous fault can fill it with a new folio or the
zero page. File faults, including fault-around, can fill several PTEs,
and both file and anonymous faults can install a huge PMD. The page and
PFN insertion helpers also serve fault handlers, including device DAX,
that can refill a cleared PTE, PMD or PUD.

These races can violate arm64's BBM requirement (see R_WHZWS, Arm ARM
DDI 0487 M.c, D8.17.1). It is understood that other architectures are
immune.

Add sync_tlb_flush_for_bbm_range() for callers that have a VMA and know
the extent of the replacement. If the arch opts in, flush the extent if
the VMA has any pending tlb flushes.

Fixes: 58d0ba578bc3 ("arm64: TLB maintenance functionality")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 include/linux/mm_inline.h | 26 ++++++++++++++++++++++++++
 mm/huge_memory.c          |  4 ++++
 mm/memory.c               | 16 ++++++++++------
 3 files changed, 40 insertions(+), 6 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 7009d24f7e1b..89b54b880f20 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -834,6 +834,9 @@ static inline bool mm_tlb_flush_nested(const struct mm_struct *mm)
  * architectures requiring break-before-make, flush the whole mm before setting
  * replacement ptes if the mm has a pending invalidation.
  *
+ * Prefer sync_tlb_flush_for_bbm_range() if the caller has the vma and knows
+ * the range.
+ *
  * Context: The caller must hold the page-table lock protecting the entries
  * until the replacement is installed.
  */
@@ -845,6 +848,29 @@ static inline void sync_tlb_flush_for_bbm(struct mm_struct *mm)
 #endif
 }
 
+/**
+ * sync_tlb_flush_for_bbm_range() - Synchronize a range for break-before-make
+ * @vma: VMA containing the range.
+ * @start: First virtual address in the range.
+ * @size: Size of the range in bytes.
+ *
+ * A non-present page-table entry can still have a cached translation if the
+ * thread that cleared it dropped the page-table lock before flushing. On
+ * architectures requiring break-before-make, flush the range before setting
+ * replacement ptes if the vma has a pending invalidation.
+ *
+ * Context: The caller must hold the page-table lock protecting the entries
+ * until the replacement is installed.
+ */
+static inline void sync_tlb_flush_for_bbm_range(struct vm_area_struct *vma,
+						unsigned long start, unsigned long size)
+{
+#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
+	if (unlikely(mm_tlb_flush_pending(vma->vm_mm)))
+		flush_tlb_range(vma, start, start + size);
+#endif
+}
+
 #ifdef CONFIG_MMU
 /*
  * Computes the pte marker to copy from the given source entry into dst_vma.
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index ea700c7cfd06..a683a08c4357 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1458,6 +1458,7 @@ static vm_fault_t __do_huge_pmd_anonymous_page(struct vm_fault *vmf)
 			return ret;
 		}
 		pgtable_trans_huge_deposit(vma->vm_mm, vmf->pmd, pgtable);
+		sync_tlb_flush_for_bbm_range(vma, haddr, HPAGE_PMD_SIZE);
 		map_anon_folio_pmd_pf(folio, vmf->pmd, vma, haddr);
 		mm_inc_nr_ptes(vma->vm_mm);
 		spin_unlock(vmf->ptl);
@@ -1557,6 +1558,7 @@ static void set_huge_zero_folio(pgtable_t pgtable, struct mm_struct *mm,
 	entry = folio_mk_pmd(zero_folio, vma->vm_page_prot);
 	entry = pmd_mkspecial(entry);
 	pgtable_trans_huge_deposit(mm, pmd, pgtable);
+	sync_tlb_flush_for_bbm_range(vma, haddr, HPAGE_PMD_SIZE);
 	set_pmd_at(mm, haddr, pmd, entry);
 	mm_inc_nr_ptes(mm);
 }
@@ -1701,6 +1703,7 @@ static vm_fault_t insert_pmd(struct vm_area_struct *vma, unsigned long addr,
 		pgtable = NULL;
 	}
 
+	sync_tlb_flush_for_bbm_range(vma, addr, HPAGE_PMD_SIZE);
 	set_pmd_at(mm, addr, pmd, entry);
 	update_mmu_cache_pmd(vma, addr, pmd);
 
@@ -1835,6 +1838,7 @@ static vm_fault_t insert_pud(struct vm_area_struct *vma, unsigned long addr,
 		entry = pud_mkyoung(pud_mkdirty(entry));
 		entry = maybe_pud_mkwrite(entry, vma);
 	}
+	sync_tlb_flush_for_bbm_range(vma, addr, HPAGE_PUD_SIZE);
 	set_pud_at(mm, addr, pud, entry);
 	update_mmu_cache_pud(vma, addr, pud);
 out_unlock:
diff --git a/mm/memory.c b/mm/memory.c
index 20a4b10a374e..03bd72826301 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -2551,6 +2551,7 @@ static int insert_page_into_pte_locked(struct vm_area_struct *vma, pte_t *pte,
 		inc_mm_counter(vma->vm_mm, mm_counter_file(folio));
 		folio_add_file_rmap_pte(folio, page, vma);
 	}
+	sync_tlb_flush_for_bbm_range(vma, addr, PAGE_SIZE);
 	set_pte_at(vma->vm_mm, addr, pte, pteval);
 	return 0;
 }
@@ -2953,6 +2954,7 @@ static vm_fault_t insert_pfn(struct vm_area_struct *vma, unsigned long addr,
 	/* Ok, finally just insert the thing.. */
 	entry = pte_mkspecial(pfn_pte(pfn, prot));
 
+	sync_tlb_flush_for_bbm_range(vma, addr, PAGE_SIZE);
 	set_pte_at(mm, addr, pte, entry);
 	update_mmu_cache(vma, addr, pte); /* XXX: why not for insert_page? */
 
@@ -5617,9 +5619,9 @@ static vm_fault_t do_anonymous_page(struct vm_fault *vmf)
 		}
 		if (vmf_orig_pte_uffd_wp(vmf))
 			entry = pte_mkuffd(entry);
-		set_pte_at(vma->vm_mm, addr, vmf->pte, entry);
 
-		/* No need to invalidate - it was non-present before */
+		sync_tlb_flush_for_bbm_range(vma, addr, PAGE_SIZE);
+		set_pte_at(vma->vm_mm, addr, vmf->pte, entry);
 		update_mmu_cache(vma, addr, vmf->pte);
 		goto unlock;
 	}
@@ -5666,6 +5668,7 @@ static vm_fault_t do_anonymous_page(struct vm_fault *vmf)
 		folio_put(folio);
 		return handle_userfault(vmf, VM_UFFD_MISSING);
 	}
+	sync_tlb_flush_for_bbm_range(vma, addr, nr_pages * PAGE_SIZE);
 	map_anon_folio_pte_pf(folio, vmf->pte, vma, addr,
 			      vmf_orig_pte_uffd_wp(vmf));
 unlock:
@@ -5863,8 +5866,8 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct folio *folio, struct page *pa
 	if (arch_needs_pgtable_deposit())
 		deposit_prealloc_pte(vmf);
 
+	sync_tlb_flush_for_bbm_range(vma, haddr, HPAGE_PMD_SIZE);
 	set_pmd_at(vma->vm_mm, haddr, vmf->pmd, entry);
-
 	update_mmu_cache_pmd(vma, haddr, vmf->pmd);
 
 	/* fault is handled */
@@ -5924,7 +5927,8 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 		VM_BUG_ON_FOLIO(nr != 1, folio);
 		/*
 		 * Concurrent zapping might have dropped the PTL but not flushed
-		 * the TLB yet. Flush before installing a new folio.
+		 * the TLB yet. Flush before installing a new folio. This also
+		 * covers BBM so no need to call sync_tlb_flush_for_bbm_range().
 		 */
 		if (mm_tlb_flush_pending(vma->vm_mm))
 			flush_tlb_page(vma, addr);
@@ -5932,10 +5936,10 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 		folio_add_lru_vma(folio, vma);
 	} else {
 		folio_add_file_rmap_ptes(folio, page, nr, vma);
+		sync_tlb_flush_for_bbm_range(vma, addr, nr * PAGE_SIZE);
 	}
-	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);
 
-	/* no need to invalidate: a not-present page won't be cached */
+	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);
 	update_mmu_cache_range(vmf, vma, addr, vmf->pte, nr);
 }
 
-- 
2.43.0


