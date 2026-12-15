Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BF8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 06:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a26NR6q7;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MEpnqWwp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Dhv4mj5yjWWbwHcAehDUD5dmhgne9aT3CDPJX1fwOX0=; b=a26NR6q7JWQAry
	QYV31Q/NRpwCG0j/+d+nt1wzFdnIlBUhPE1ljS32XbidhdVBYBg2ybzE5iqMoUCTQ/KfsXDZlvSbq
	wkHhVJfxfcwkNxWyV2psStJhvz+Lh0UOqOOzhY/adwhADOH0HTLtOkP6I2DmMvlfQaXlvae4H+0Au
	MPMuol0EXLchmlewOodRjsGZB7UGpHW8z/Ovg4GAfLL3g2swssBsGYNHKDn3zYs0s0zjnapIOK97U
	K1xUIVxyQTL4udJQz/SI9DLHfQong8rlqiDjDvC0UMhm27SbnqACy8uTKXBiGN2W1m8k8f3i0s3oa
	0/746si8vPLWXUPYQlZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMTG-00000009kip-044y;
	Tue, 15 Dec 2026 06:57:10 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMT9-00000009kg8-4ADD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 06:57:06 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 48CC81692;
	Mon, 14 Dec 2026 22:57:00 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id EAAF43F86F;
	Mon, 14 Dec 2026 22:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797317822; bh=l5qpUA1+p5sa4cDwygo+rmByBLqcB2x5yE6BMP6N2fo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MEpnqWwprga3t2kekbtR4Gt31A9YspIt5U2txPxrEf3iq5yllpM0YCiJmWiXmkLiU
	 Gop+8kBX1tzc1AHCayvKhURM/G4sRTDYXJcuOHKtiq/kC8rVf6rO6JR4fnwJ8lDu68
	 OBQGah0sk46ZWGQbPVO9O7meYeJgs/FwkmwHBtPk=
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
	Linu Cherian <linu.cherian@arm.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64 CoW faults
Date: Tue, 15 Dec 2026 12:26:35 +0530
Message-ID: <20261215065636.3559103-2-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215065636.3559103-1-linu.cherian@arm.com>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_225704_126763_A64C3D67 
X-CRM114-Status: GOOD (  13.44  )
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

Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
flushes pending TLB invalidations before installing a CoW folio, but
uses flush_tlb_page. On arm64, that issues an invalidation with
a level 3 TTL hint. This can go wrong if the old entry was at the L2
level (block mapped).

Use flush_tlb_page_any_level for this fault path, which defaults to
flush_tlb_page for other architectures and flush_tlb_range for arm64.

Fixes: a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
Cc: stable@vger.kernel.org
Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 arch/arm64/include/asm/tlbflush.h | 3 +++
 include/linux/pgtable.h           | 4 ++++
 mm/memory.c                       | 2 +-
 3 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
index a05520d3a013..d318a1d4cf7b 100644
--- a/arch/arm64/include/asm/tlbflush.h
+++ b/arch/arm64/include/asm/tlbflush.h
@@ -66,6 +66,9 @@
 #define TLBI_TTL_TG_16K		2
 #define TLBI_TTL_TG_64K		3
 
+#define flush_tlb_page_any_level(vma, addr)			\
+	flush_tlb_range(vma, addr, addr + PAGE_SIZE)
+
 static inline unsigned long get_trans_granule(void)
 {
 	switch (PAGE_SIZE) {
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index b920984c4c4b..727967ce2613 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -1503,6 +1503,10 @@ static inline void arch_swap_restore(swp_entry_t entry, struct folio *folio)
 #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp) do { } while (0)
 #endif
 
+#ifndef flush_tlb_page_any_level
+#define flush_tlb_page_any_level(vma, address)		flush_tlb_page(vma, address)
+#endif
+
 /*
  * When walking page tables, get the address of the next boundary,
  * or the end address of the range if that comes earlier.  Although no
diff --git a/mm/memory.c b/mm/memory.c
index 7a0ed3a9ed2d..b0d84acd5e22 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5921,7 +5921,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 		 * the TLB yet. Flush before installing a new folio.
 		 */
 		if (mm_tlb_flush_pending(vma->vm_mm))
-			flush_tlb_page(vma, addr);
+			flush_tlb_page_any_level(vma, addr);
 		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
 		folio_add_lru_vma(folio, vma);
 	} else {
-- 
2.43.0


