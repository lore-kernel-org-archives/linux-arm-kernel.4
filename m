Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E770606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xTKJfLog;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Jx7zVRIr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6NVYQtF2zG833fR5dEhJmtxf/QvxutUyUgTgGvyZ5u4=; b=xTKJfLogctwCQ5
	wrFWGbtmI9BncUgzmbcS8Owpfr/7b4mkC3xOSBohB74tJwJevEnIKf0ss3Xp5c2bXg3YeT63pBZiB
	TC6zVAkjJ06mbtf41fTg3Rclwn6CcaiTyFwXA0tRFmOR62DQcL0vLpfDU6YwOCGgGiX43Jq0k5dWg
	5Rc4lSPmrssyW2c2Za3R3xAvAkbfkQrSG//67L6r0zQCNtn9QJWejCnpyv/ZtBBTx539YYUJ7cy/0
	yBpU080vqH0x8UTcuYuDm0UCXRHL7SOtdQ01m6IwkJ2vM+bBgGQtBhVmaqfjx1kcbV3aCNfGDFtOG
	rHQFsHcMm/A3audCBLzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDb2-00000002NaI-3X50;
	Sat, 12 Dec 2026 03:16:28 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDas-00000002NXE-1WJp
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:16:26 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D9C3B15A1;
	Fri, 11 Dec 2026 19:16:14 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B50883F7B4;
	Fri, 11 Dec 2026 19:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797045377; bh=6P2DeEEZ6hp9K8QWpaxPqftUsVuXi5Zv98CMyOfnQbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Jx7zVRIrH+Uu2FpNY2kYCSEKPG4i0AxTWj0UIKDwoDZDLSu7XcAiAj+IiBf9rNOFc
	 UqMdmggASXla6EQ86ra0n0tY2fVWmbUQLenh+YW6DoFcfzSqXrEfT+EbmYuA431FYB
	 SnTLNHiVGKMYt+bhLMT6GWm8zGrx4PzW99Ew6kg8=
From: Linu Cherian <linu.cherian@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 2/2] arm64: mm: Batch TLB invalidations for PTE fixmap mappings
Date: Sat, 12 Dec 2026 08:45:51 +0530
Message-ID: <20261212031551.3120295-3-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212031551.3120295-1-linu.cherian@arm.com>
References: <20261212031551.3120295-1-linu.cherian@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_191620_296981_5465B7D4 
X-CRM114-Status: GOOD (  15.11  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reserve 64 fixmap slots for PTE-table mappings. Select successive
slots when mapping table pages and clear them after use. TLB flush is
deferred until all the slots are used.

Also drain any pending flushes at the end of the mapping operation.

This patch is based on Ryan Roberts' earlier fixmap batching patch and
incorporates his feedback to integrate batching into the existing
fixmap helpers.
Link: https://lore.kernel.org/all/20240404143308.2224141-5-ryan.roberts@arm.com/
Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 arch/arm64/include/asm/fixmap.h  |  6 +++++-
 arch/arm64/include/asm/pgtable.h |  3 ---
 arch/arm64/mm/fixmap.c           | 11 ++++++++++
 arch/arm64/mm/mmu.c              | 37 ++++++++++++++++++++++++++++++--
 4 files changed, 51 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/include/asm/fixmap.h b/arch/arm64/include/asm/fixmap.h
index 170c3502d723..ad48ff44e161 100644
--- a/arch/arm64/include/asm/fixmap.h
+++ b/arch/arm64/include/asm/fixmap.h
@@ -94,7 +94,10 @@ enum fixed_addresses {
 	 * Used for kernel page table creation, so unmapped memory may be used
 	 * for tables.
 	 */
-	FIX_PTE,
+#define NR_PTE_SLOTS		64
+	FIX_PTE_END,
+	FIX_PTE = FIX_PTE_END,
+	FIX_PTE_BEGIN = FIX_PTE_END + NR_PTE_SLOTS - 1,
 	FIX_PMD,
 	FIX_PUD,
 	FIX_P4D,
@@ -115,6 +118,7 @@ void __init early_fixmap_init(void);
 #define __early_set_fixmap __set_fixmap
 
 extern void __set_fixmap(enum fixed_addresses idx, phys_addr_t phys, pgprot_t prot);
+void clear_fixmap_nosync(enum fixed_addresses idx);
 
 #include <asm-generic/fixmap.h>
 
diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 6000905a2e86..2e0954abb277 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -855,9 +855,6 @@ static inline unsigned long pmd_page_vaddr(pmd_t pmd)
 /* Find an entry in the third-level page table. */
 #define pte_offset_phys(dir,addr)	(pmd_page_paddr(READ_ONCE(*(dir))) + pte_index(addr) * sizeof(pte_t))
 
-#define pte_set_fixmap(addr)		((pte_t *)set_fixmap_offset(FIX_PTE, addr))
-#define pte_set_fixmap_offset(pmd, addr)	pte_set_fixmap(pte_offset_phys(pmd, addr))
-#define pte_clear_fixmap()		clear_fixmap(FIX_PTE)
 
 #define pmd_page(pmd)			phys_to_page(__pmd_to_phys(pmd))
 
diff --git a/arch/arm64/mm/fixmap.c b/arch/arm64/mm/fixmap.c
index f66a0016dd02..f89b609f1c58 100644
--- a/arch/arm64/mm/fixmap.c
+++ b/arch/arm64/mm/fixmap.c
@@ -134,6 +134,17 @@ void __set_fixmap(enum fixed_addresses idx,
 	}
 }
 
+void clear_fixmap_nosync(enum fixed_addresses idx)
+{
+	unsigned long addr = __fix_to_virt(idx);
+	pte_t *ptep;
+
+	BUG_ON(idx <= FIX_HOLE || idx >= __end_of_fixed_addresses);
+
+	ptep = fixmap_pte(addr);
+	__pte_clear(&init_mm, addr, ptep);
+}
+
 void *__init fixmap_remap_fdt(phys_addr_t dt_phys, int *size, pgprot_t prot)
 {
 	const u64 dt_virt_base = __fix_to_virt(FIX_FDT);
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index d4384131e10d..7b57822641ee 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -66,6 +66,36 @@ long __section(".mmuoff.data.write") __early_cpu_boot_status;
 static DEFINE_SPINLOCK(swapper_pgdir_lock);
 static DEFINE_MUTEX(fixmap_lock);
 
+static int pte_slot_next = FIX_PTE_BEGIN;
+
+static void flush_pte_fixmap_slots(void)
+{
+	unsigned long start = __fix_to_virt(FIX_PTE_BEGIN);
+	unsigned long end = __fix_to_virt(pte_slot_next);
+
+	if (pte_slot_next == FIX_PTE_BEGIN)
+		return;
+
+	flush_tlb_kernel_range(start, end);
+	pte_slot_next = FIX_PTE_BEGIN;
+}
+
+static inline pte_t *pte_set_fixmap(unsigned long addr)
+{
+	return (pte_t *)set_fixmap_offset(pte_slot_next, addr);
+}
+
+#define pte_set_fixmap_offset(pmd, addr)	pte_set_fixmap(pte_offset_phys(pmd, addr))
+
+static inline void pte_clear_fixmap(void)
+{
+	clear_fixmap_nosync(pte_slot_next);
+	if (--pte_slot_next < FIX_PTE_END)
+		flush_pte_fixmap_slots();
+	else
+		dsb(ishst);
+}
+
 void noinstr set_swapper_pgd(pgd_t *pgdp, pgd_t pgd)
 {
 	pgd_t *fixmap_pgdp;
@@ -504,11 +534,14 @@ static int __create_pgd_mapping_locked(pgd_t *pgdir, phys_addr_t phys,
 		ret = alloc_init_p4d(pgdp, addr, next, phys, prot, pgtable_alloc,
 				     flags);
 		if (ret)
-			return ret;
+			goto out;
 		phys += next - addr;
 	} while (pgdp++, addr = next, addr != end);
 
-	return 0;
+out:
+	/* Drain stale mappings before releasing fixmap_lock, also on error. */
+	flush_pte_fixmap_slots();
+	return ret;
 }
 
 static int __create_pgd_mapping(pgd_t *pgdir, phys_addr_t phys,
-- 
2.43.0


