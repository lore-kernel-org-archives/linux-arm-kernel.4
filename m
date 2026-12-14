Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686A8606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dhWVMIrU;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Sg5MLhL0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZLsdT7FnRASmWRiu+PFF3kCA4LSa3A5RIoPWEqnx794=; b=dhWVMIrUtooGZ3
	qx2u+bEil18h17zmb7YpkKu/fZZeygueVHsdN3HMJeoGfvFoZz6nZLTkr8LgT9EX7vSGKyy6dOrZw
	jOCRdli/DRm0apJWJsFicwpWQkCeR/HlaErVd8qR+dR09Ovl5rlUkEetzteF07YwHd8Ud+Gtpmj1z
	sppG3KBd2oguAX+yK02vOmmEKv7x+AbWQkE3S/L0A4aD2IhKjdSmUJq9wjCTKxGp1bXGOMpTls01u
	3zR+gm0Nxr9AbJspz3qhj2Ljm4nA7hibFWPtGM3OJkXgDzsEOQGcw994y1ByFDih5XQluMc7v+hDb
	mjHUZE1fJAMZ5SHgvQ2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98l-00000008F4q-34Sk;
	Mon, 14 Dec 2026 16:43:07 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd98N-00000008Ej3-3MGQ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:42:47 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 39B591758;
	Mon, 14 Dec 2026 08:42:40 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5F7693F628;
	Mon, 14 Dec 2026 08:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266562; bh=sim9CiESVIFodaa5VauJYk/eVngkZfnozSZF+G8NNuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Sg5MLhL0+pud7jsEbpJS+L/dVAwZHGQca/6hhJ6OdNW8IlgQ23bL7cbrkMHkDeE9b
	 TVgVruK6a69Nk02cM9OjllVjJ5AuCgaz5HfFqqJb0DfBijU7BXyK0caZoV1q+KU8aZ
	 IeyTOE7LXVjGcSXVD/tgGjHhXMx6N7Xa4DlIlW60=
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
Subject: [PATCH v1 11/14] arm64/mm: Preserve contiguous PTE layout on reclaim rollback
Date: Mon, 14 Dec 2026 16:41:51 +0000
Message-ID: <20261214164156.176202-12-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_084243_970934_4570A94C 
X-CRM114-Status: GOOD (  14.74  )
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

Reclaim can reinstall an aligned batch of ordinary PTEs as contiguous
PTEs without invalidating the old translations.

For example, on a system with 4K pages and without BBML3, a task caches
a 4K translation for one page of an aligned 64K lazyfree folio mapped
with ordinary PTEs. The system enters reclaim (either via vmscan or
MADV_PAGEOUT). try_to_unmap_one() clears all 16 PTEs, then rolls back
because the folio has an extra reference. set_ptes() reinstalls the
mapping as a contiguous block while the old 4K translation is still
cached. When the task resumes, a TLB miss on another page in the block
can fill a 64K translation that overlaps the cached 4K translation.

Preserve the old layout on rollback. After unfolding any partial edge
blocks, have the clear sample PTE_CONT from the first whole block, if
one exists. Restore whole contiguous blocks and write ordinary PTEs
directly for a batch with no contiguous blocks left. The restore can
then reuse any cached translations without an extra TLB invalidation.

Fixes: 354dffd29575c ("mm: support batched unmap for lazyfree large folios during reclamation")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/arm64/include/asm/pgtable.h | 10 ++++++++++
 arch/arm64/mm/contpte.c          | 18 +++++++++++++++++-
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 8bd036b379f1..a7bced9b9b8f 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1713,6 +1713,16 @@ static __always_inline void set_ptes(struct mm_struct *mm, unsigned long addr,
 	}
 }
 
+#define restore_ptes restore_ptes
+static __always_inline void restore_ptes(struct mm_struct *mm, unsigned long addr,
+				pte_t *ptep, pte_t pte, unsigned int nr)
+{
+	if (pte_valid_cont(pte))
+		contpte_set_ptes(mm, addr, ptep, pte, nr);
+	else
+		__set_ptes(mm, addr, ptep, pte, nr);
+}
+
 static inline void pte_clear(struct mm_struct *mm,
 				unsigned long addr, pte_t *ptep)
 {
diff --git a/arch/arm64/mm/contpte.c b/arch/arm64/mm/contpte.c
index be78d8602e51..a00a724c63a0 100644
--- a/arch/arm64/mm/contpte.c
+++ b/arch/arm64/mm/contpte.c
@@ -501,8 +501,24 @@ pte_t contpte_get_and_clear_full_ptes(struct mm_struct *mm,
 				unsigned long addr, pte_t *ptep,
 				unsigned int nr, int full)
 {
+	unsigned long first = ALIGN(addr, CONT_PTE_SIZE);
+	unsigned long end = addr + nr * PAGE_SIZE;
+	bool cont = false;
+	pte_t pte;
+
 	contpte_try_unfold_partial(mm, addr, ptep, nr);
-	return __get_and_clear_full_ptes(mm, addr, ptep, nr, full);
+
+	/*
+	 * Whole blocks in a restorable batch have the same PTE_CONT value.
+	 * Sample the first whole block to record the layout left by unfolding.
+	 */
+	if (first < ALIGN_DOWN(end, CONT_PTE_SIZE)) {
+		pte = __ptep_get(ptep + PFN_DOWN(first - addr));
+		cont = pte_valid_cont(pte);
+	}
+
+	pte = __get_and_clear_full_ptes(mm, addr, ptep, nr, full);
+	return cont ? pte_mkcont(pte) : pte_mknoncont(pte);
 }
 EXPORT_SYMBOL_GPL(contpte_get_and_clear_full_ptes);
 
-- 
2.43.0


