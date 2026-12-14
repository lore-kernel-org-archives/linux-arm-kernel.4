Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63739606A339
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a2SJRPPm;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KJMN1YGr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZVU/UgS/C4Gb8Vfy0hrS3kJOMIUq4X5iRETXRDmqelg=; b=a2SJRPPmQh76va
	xQA3qiGQgxW4z0eYwdYYOxWijfZvgU2rDIAruIn7qqJZoPJU+Hj6SjbPzNj1Jqq4ibmVi/NTWa0uB
	lpcxwaWF3J2RitkFTm7A+SBdjy3r9LjURyiddGCKsOOrLJCjnUQ2Ln8EobTQZ7ljOxfIp+BnnFMxr
	2Mr8Cy6SK2srcI11zOZkHdk+T3toxXONrNlUUUQPC+luLuTFf9gO3pv4dxDVJYkpMplFjYPxoi2OC
	bu4Po3pDJuAWl8NjtW+Rz0OqXrIIlEuYwEaUs5zKN0Xnj1oY+VQLSqfHe6qzeia+rSnWnyp02ghf5
	DwEaHq7oEfzmRty2rJeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98G-00000008Ea5-3ZOF;
	Mon, 14 Dec 2026 16:42:36 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd986-00000008ETN-3EzL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:42:28 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5237B1764;
	Mon, 14 Dec 2026 08:42:23 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 76CD23F8C6;
	Mon, 14 Dec 2026 08:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266546; bh=ErxayDhTiLMaYaNt/GWi6/gzgEV7/AdbDU/o/sphYnI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KJMN1YGr43eheQqMnoLBRCcIsk/isuSOfaVX6e82Iv/+wkk8Kcsdc67+34MiVIplB
	 H2wExlW+7zTArNrUj6OjiGKtGJSS6VlaTDQNWOEPvOtFieU+xXPNQeI/az9+D1NeRC
	 N5rdXLc+inWDJFimBuIPfF194vWs4jurwLSA+Spw=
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
Subject: [PATCH v1 05/14] mm/hugetlb: synchronize pending TLB flushes before filling huge PTEs
Date: Mon, 14 Dec 2026 16:41:45 +0000
Message-ID: <20261214164156.176202-6-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_084226_888778_A89CAFE5 
X-CRM114-Status: GOOD (  11.85  )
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

MADV_DONTNEED can clear a huge PTE and release its page-table lock
before mmu_gather flushes the old translation. For a private hugetlb
VMA, the lock that would serialize a fault against the unmap lives in
the reservation map. A private MAP_NORESERVE mapping can have no
reservation map, so a fault can acquire the page-table lock, find the
PTE empty and install a new mapping while the old translation is still
cached. A userfaultfd fill can do the same.

These races can violate arm64's BBM requirement (see R_WHZWS, Arm ARM
DDI 0487 M.c, D8.17.1). It is understood that other architectures are
immune.

Call sync_tlb_flush_for_bbm_range() in these paths. If the arch opts in,
flush the extent if the VMA has any pending tlb flushes.

Fixes: 3a47c54f09c4 ("hugetlbfs: revert use i_mmap_rwsem for more pmd sharing synchronization")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 mm/hugetlb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 1247da08a90f..8ace76d4b77c 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6239,6 +6239,8 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 	 */
 	if (unlikely(userfaultfd_wp(vma) && pte_is_uffd_wp_marker(vmf->orig_pte)))
 		new_pte = huge_pte_mkuffd(new_pte);
+
+	sync_tlb_flush_for_bbm_range(vma, vmf->address, huge_page_size(h));
 	set_huge_pte_at(mm, vmf->address, vmf->pte, new_pte, huge_page_size(h));
 
 	hugetlb_count_add(pages_per_huge_page(h), mm);
@@ -6790,11 +6792,11 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 	if (wp_enabled)
 		_dst_pte = huge_pte_mkuffd(_dst_pte);
 
+	sync_tlb_flush_for_bbm_range(dst_vma, dst_addr, size);
 	set_huge_pte_at(dst_mm, dst_addr, dst_pte, _dst_pte, size);
 
 	hugetlb_count_add(pages_per_huge_page(h), dst_mm);
 
-	/* No need to invalidate - it was non-present before */
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
 
 	if (!folio_in_pagecache)
-- 
2.43.0


