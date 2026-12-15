Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0559606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 06:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wjQQSrkG;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Gip5/maO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b3NSr+cQQVG4wk2g43in8T1NEWlKrCrWI5pUOqh14gM=; b=wjQQSrkGWAaHvx
	5sCxoIsFTwOVgFwmVkE9Luh/K6ADvLZ7/SVUerJrTQuXRM/MKNe9RUGuhnAHGu2l8mHLIOFxKGH83
	4sJRttKOuyDRnNjQPjTtQ6oKI1hzSBrbyX+c+djWFVV1uIjVaVsG5cklSaIBj5UAuwqQXAZ/4R0SV
	10Lo+ZYnxSzurrkrmHBaDvXTOtz1zEJ9dOjkMwyVSGJQyPT9YhPruv+8KGSkYJBllv2u0OIJmcwB7
	vPPvhbBV1M+/+aUIX0mBGnqXylgJhFhW/3YmXCjEvqe/zKQEFxaJy9Zqq6em8RsSQ+NlBSpm4Kr+h
	QTbktIcwxy4F5UQf9YYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMTO-00000009kmD-00V2;
	Tue, 15 Dec 2026 06:57:18 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMTF-00000009kiI-0Ta7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 06:57:11 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 93A061692;
	Mon, 14 Dec 2026 22:57:05 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 7F3B63F86F;
	Mon, 14 Dec 2026 22:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797317828; bh=fgryoeXxMQIqy0EA6G2N2ZK6jwwPj4nroC6kRMD3iXc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Gip5/maOPCUWxWiWjLBHlS/SvEs2uzMculYBFQIDZmMFjB+lwBe/17a6u/eaY1Ipf
	 VvE0M5k+qu2nSt2yYx4DEaIghczNbg5YpnrIbATwfogmrmCP7T8udPweeM6BAaF4q3
	 cF508cWj9FLcTh/wdHxWa8Rv1g3eCfDC0x05SCLw=
From: Linu Cherian <linu.cherian@arm.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Zi Yan <ziy@nvidia.com>,
	=?UTF-8?q?Cenk=20Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
	linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 2/2] mm/memory: Flush stale TLB entries before installing file folios
Date: Tue, 15 Dec 2026 12:26:36 +0530
Message-ID: <20261215065636.3559103-3-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215065636.3559103-1-linu.cherian@arm.com>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_225709_240574_599E31BE 
X-CRM114-Status: GOOD (  11.72  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A file fault racing with an invalidate would normally find the
folio in page cache. But then, an overlapping invalidate could
remove the now-unmapped folio from the page cache while the
first invalidation's TLB flush is still pending. A fault can then
install a new folio before the pending TLB flush gets completed.

Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
takes care of CoW paths. Extend the pending-flush checks to
non CoW file-backed PTE and PMD installation.

Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 mm/memory.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index b0d84acd5e22..94db0d0681a1 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5857,6 +5857,13 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct folio *folio, struct page *pa
 	if (arch_needs_pgtable_deposit())
 		deposit_prealloc_pte(vmf);
 
+	/*
+	 * Concurrent zapping might have dropped the PTL but not flushed
+	 * the TLB yet. Flush before installing a new folio.
+	 */
+	if (mm_tlb_flush_pending(vma->vm_mm))
+		flush_tlb_range(vma, haddr, haddr + PMD_SIZE);
+
 	set_pmd_at(vma->vm_mm, haddr, vmf->pmd, entry);
 
 	update_mmu_cache_pmd(vma, haddr, vmf->pmd);
@@ -5925,6 +5932,8 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
 		folio_add_lru_vma(folio, vma);
 	} else {
+		if (mm_tlb_flush_pending(vma->vm_mm))
+			flush_tlb_range(vma, addr, addr + PAGE_SIZE * nr);
 		folio_add_file_rmap_ptes(folio, page, nr, vma);
 	}
 	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);
-- 
2.43.0


