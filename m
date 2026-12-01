Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A545C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C988js8s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ko5gJQWr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O0ut3ywuOJs4ICCu627QA3+35r4ab5UoNATGBKMbpPU=; b=C988js8sRgrbjr
	oIrdnQ8lyJNj3LrgNklBA4wToDquxzCEVzbsx18I1euJD3T/wtvxzbGEXzuoMLbaLyieJXBlSy5O+
	FiPuO2PcdlslOqkFucPVLFAAwMrz3Cv0cecoBksl8hZFyhK8IrzvSREts614SsB0i10XD4IJH8s8M
	Nnkn+YKCVLn0BnxLz2B3308RApQskovzahPD/sOjsuIqoZQTkMmw2PFwNRy0lRTOpHQa8awa1Kmol
	txTm3xic7Dpfjjx5LCneRMlOYwf8F5Jd+kIZVBQmMa/SZsnkQRk8cWlC1X6A6eLfdJRzek9HeDW7i
	PnEMiQzvc2+Zn4Y4I+Bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4P-00000006Edv-36GC;
	Tue, 01 Dec 2026 01:54:13 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3r-00000006DvT-1Oca
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:47 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so115014745e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090017; x=1796694817; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O0ut3ywuOJs4ICCu627QA3+35r4ab5UoNATGBKMbpPU=;
        b=Ko5gJQWrSFDTT16vZLUkwyB4mDN7ZU7/EHH5a11VQJO6hrts7NLRaqBZNsBiXrsSFd
         qQBy0k79ZIyyBAsTG/KUlzZhfN2rbdm1O0MeNTg+g6iGXAcxE86UeY/TG7yJXGWeQhr+
         +f4nu6T0DI2xUjd2tPqgnbuqdxpSrXzDmbB4B1g8xy+k4s81YP4IOrFhJLfcCOgSMkdE
         x8GevhYHhnskLa9JF/O1YBKIJQShJ6tT2WPKXdSmz7JTSWPBYDQHvmdUH/T8D9/oS6N6
         jq4+4DCliesiGsvIVWoBMo/CIOgpVbBjQksrcmoULgrulaeEokqz5zWu+cq/rjiS3PHk
         kp7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090017; x=1796694817;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O0ut3ywuOJs4ICCu627QA3+35r4ab5UoNATGBKMbpPU=;
        b=GA3OqMTNbklMBWXDNqXT1+K82I2M+Zrop0R1Nld0SZ9Z0XViFjTn8+Jfy/XXeMm0Af
         HYjkIcaZyQzP8CufVYNopAIFHS4/82ZufdwkVw7XWtKuKm2ws8O1AwYJpDqURpdUH2YZ
         515UWIlK05VofuRnDMHLRBbdFcRyt3U6YtzcIX+BgMzELeAwrNMrodDNgmgO/4WB5ba1
         NeFBoZsu8rM6phOzBV36dTmlA33QpAGTacC3f5mEppugiyWv7a39NUVDw5/6IBq4OLIy
         L+UveEcVybKkRbGKZyLAnVaRBGMLPiWnEaNt4l12grZriM0a5i29nL+LSRd4uwo9/Zbz
         OcSA==
X-Gm-Message-State: APuU4Z+G997FP+EyZ0pa8sIRxI73S1eVbMwo0jNGcstuSrOlkH8DL59l
	BopJujSks2gFDuTAKSlbusZ0q76L/n12xKcuotd2bLJk6NnJB1koQrWbTwVB5Z9FwUacnIXI
X-Gm-Gg: AZFdTZc7Gatlj+3Go9IYMpKmmxWL7vR8pj676HmlteyC8uonEq6Yx4qsuv/ScdftSzQ
	rvLfdouDw+Gz8WFP3OrqVERgoZ8k0cRLZCJSNTt8gDMs3RbvC2oN90+q2r26epjefvS3LTOCH5/
	+RPprG1vYx6kVK5CL6rf1NaU2NpORjcAVBbxGJvD9dXAb6HulsA9L2+R7StwdBPhVgdvSjvjv3V
	Gc0+/VazMrzR+4mpUJ+JAPxrmdwzNQHsOSpQcHHUKAaW2kCpFRmuNIadgdeaJOm/ixjmu4h9Vny
	6t2jXQ6P2cLqOOmHqhTOvjVsFCF6EmhRR0ubapUgNWGrdwADysPUdY3QaGlPpuqPUyem7gb5+jh
	fX5Qq3OfJwWLfXQGmeNbgB4LYHb4tK9I+X46gEBmQLiaLG4bXUp4BBOmSNC43ZXJOd/IDVVHTMT
	VGRc4Wd0tywJ4+jA6FZulPVHUBVaEarti+I34Sgy/EaybhAXIU1FcqOHFrQp+M/3Rk8Qxn6P8X3
	cpMNUbO6pHDxgF4z/QgNpyDCLKK5bt+9Gx9zYSUxvcmqSXUKGNuaBgMf45otyhjB4RiH/8NEU2P
	g2xiyPmmX03RGoziV5P8UN0FLA63Ds8aXtzL7Q==
X-Received: by 2002:a05:600c:a0d:b0:4a1:825a:56fd with SMTP id 5b1f17b1804b1-4bb88826c1fmr683117745e9.32.1796090016510;
        Mon, 30 Nov 2026 17:53:36 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:35 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	linux-arch@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev
Subject: [RFC PATCH v2 30/43] arm64: Support runtime folding of the pmd level
Date: Tue,  1 Dec 2026 01:52:02 +0000
Message-ID: <20261201015240.1017259-31-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175339_957925_528F37E0 
X-CRM114-Status: GOOD (  23.77  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

For a given VA size the number of translation levels depends on the
page size, so with boot-time page size selection it is not known until
boot how many levels are needed. 16K pages with 36-bit VAs and 64K pages
with 42-bit VAs, for example, need only two levels. The p4d and pud
levels can already be folded at runtime for the LPA2 fallback paths, and
the pmd level now needs the same treatment.

Add pgtable_l3_enabled() and use it, as the p4d and pud equivalents are
used, to make the pud_* helpers, set_pmd(), pmd_offset() and friends,
pmd_set_fixmap(), pmd_free(), __pmd_free_tlb() and mm_pmd_folded()
behave as folded when the pmd level is absent. The same check replaces
__PAGETABLE_PMD_FOLDED and CONFIG_PGTABLE_LEVELS tests in the KVM
stage-2 VMA size code, the hugetlb size helpers, the fixmap, the KPTI
level count, free_empty_pmd_table() and the ptdump level fixup. The
levels check in arch_mm_preinit() uses ptg_pgtable_levels.

pgtable_l3_enabled() is only the compile-time answer for now, so there
is no functional change.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 203ac9561f66a4947887e902541b403935c4fa1f)
---
 arch/arm64/include/asm/pgalloc.h |  15 +++-
 arch/arm64/include/asm/pgtable.h | 115 +++++++++++++++++++++++--------
 arch/arm64/include/asm/tlb.h     |   3 +
 arch/arm64/kvm/mmu.c             |   6 +-
 arch/arm64/mm/fixmap.c           |   2 +-
 arch/arm64/mm/hugetlbpage.c      |   9 +--
 arch/arm64/mm/init.c             |   5 +-
 arch/arm64/mm/mmu.c              |   6 +-
 arch/arm64/mm/ptdump.c           |   6 +-
 9 files changed, 120 insertions(+), 47 deletions(-)

diff --git a/arch/arm64/include/asm/pgalloc.h b/arch/arm64/include/asm/pgalloc.h
index 1b4509d3382c..c79c7f43234b 100644
--- a/arch/arm64/include/asm/pgalloc.h
+++ b/arch/arm64/include/asm/pgalloc.h
@@ -15,6 +15,7 @@
 
 #define __HAVE_ARCH_PGD_FREE
 #define __HAVE_ARCH_PUD_FREE
+#define __HAVE_ARCH_PMD_FREE
 #include <asm-generic/pgalloc.h>
 
 #define PGD_SIZE	(PTRS_PER_PGD * sizeof(pgd_t))
@@ -23,7 +24,8 @@
 
 static inline void __pud_populate(pud_t *pudp, phys_addr_t pmdp, pudval_t prot)
 {
-	set_pud(pudp, __pud(__phys_to_pud_val(pmdp) | prot));
+	if (pgtable_l3_enabled())
+		set_pud(pudp, __pud(__phys_to_pud_val(pmdp) | prot));
 }
 
 static inline void pud_populate(struct mm_struct *mm, pud_t *pudp, pmd_t *pmdp)
@@ -33,6 +35,17 @@ static inline void pud_populate(struct mm_struct *mm, pud_t *pudp, pmd_t *pmdp)
 	pudval |= (mm == &init_mm) ? PUD_TABLE_UXN : PUD_TABLE_PXN;
 	__pud_populate(pudp, __pa(pmdp), pudval);
 }
+
+static inline void pmd_free(struct mm_struct *mm, pmd_t *pmd)
+{
+	struct ptdesc *ptdesc = virt_to_ptdesc(pmd);
+
+	if (!pgtable_l3_enabled())
+		return;
+
+	BUG_ON((unsigned long)pmd & (PAGE_SIZE-1));
+	pagetable_dtor_free(ptdesc);
+}
 #else
 static inline void __pud_populate(pud_t *pudp, phys_addr_t pmdp, pudval_t prot)
 {
diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index a474c9fb485a..c625fe7f8452 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -760,12 +760,14 @@ static inline int pmd_trans_huge(pmd_t pmd)
 }
 #endif /* CONFIG_TRANSPARENT_HUGEPAGE */
 
-#if defined(CONFIG_ARM64_64K_PAGES) || CONFIG_PGTABLE_LEVELS < 3
-static inline bool pud_table(pud_t pud) { return true; }
-#else
-#define pud_table(pud)		((pud_val(pud) & PUD_TYPE_MASK) == \
-				 PUD_TYPE_TABLE)
-#endif
+static inline bool pgtable_l3_enabled(void);
+
+static inline bool pud_table(pud_t pud)
+{
+	if (PAGE_SIZE == SZ_64K || !pgtable_l3_enabled())
+		return true;
+	return (pud_val(pud) & PUD_TYPE_MASK) == PUD_TYPE_TABLE;
+}
 
 extern pgd_t swapper_pg_dir[];
 extern pgd_t idmap_pg_dir[];
@@ -782,12 +784,10 @@ static inline bool in_swapper_pgdir(void *addr)
 
 static inline void set_pmd(pmd_t *pmdp, pmd_t pmd)
 {
-#ifdef __PAGETABLE_PMD_FOLDED
-	if (in_swapper_pgdir(pmdp)) {
+	if (!pgtable_l3_enabled() && in_swapper_pgdir(pmdp)) {
 		set_swapper_pgd((pgd_t *)pmdp, __pgd(pmd_val(pmd)));
 		return;
 	}
-#endif /* __PAGETABLE_PMD_FOLDED */
 
 	WRITE_ONCE(*pmdp, pmd);
 
@@ -824,22 +824,29 @@ static inline unsigned long pmd_page_vaddr(pmd_t pmd)
 
 #if CONFIG_PGTABLE_LEVELS > 2
 
-#define pud_none(pud)		(!pud_val(pud))
-#define pud_bad(pud)		((pud_val(pud) & PUD_TYPE_MASK) != \
-				 PUD_TYPE_TABLE)
-#define pud_present(pud)	pte_present(pud_pte(pud))
-#ifndef __PAGETABLE_PMD_FOLDED
+static __always_inline bool pgtable_l3_enabled(void)
+{
+	return true;
+}
+
+static inline bool mm_pmd_folded(const struct mm_struct *mm)
+{
+	return !pgtable_l3_enabled();
+}
+#define mm_pmd_folded  mm_pmd_folded
+
+#define pud_none(pud)		(pgtable_l3_enabled() && !pud_val(pud))
+#define pud_bad(pud)		(pgtable_l3_enabled() && !pud_table(pud))
+#define pud_present(pud)	(!pgtable_l3_enabled() || pte_present(pud_pte(pud)))
 #define pud_leaf pud_leaf
 static inline bool pud_leaf(pud_t pud)
 {
-	return pud_present(pud) && !pud_table(pud);
+	return pgtable_l3_enabled() && pte_present(pud_pte(pud)) &&
+	       !pud_table(pud);
 }
-#else
-#define pud_leaf(pud)		false
-#endif
-#define pud_valid(pud)		pte_valid(pud_pte(pud))
-#define pud_user(pud)		pte_user(pud_pte(pud))
-#define pud_user_exec(pud)	pte_user_exec(pud_pte(pud))
+#define pud_valid(pud)		(pgtable_l3_enabled() && pte_valid(pud_pte(pud)))
+#define pud_user(pud)		(pgtable_l3_enabled() && pte_user(pud_pte(pud)))
+#define pud_user_exec(pud)	(pgtable_l3_enabled() && pte_user_exec(pud_pte(pud)))
 
 static inline bool pgtable_l4_enabled(void);
 
@@ -858,7 +865,8 @@ static inline void set_pud(pud_t *pudp, pud_t pud)
 
 static inline void pud_clear(pud_t *pudp)
 {
-	set_pud(pudp, __pud(0));
+	if (pgtable_l3_enabled())
+		set_pud(pudp, __pud(0));
 }
 
 static inline phys_addr_t pud_page_paddr(pud_t pud)
@@ -866,25 +874,74 @@ static inline phys_addr_t pud_page_paddr(pud_t pud)
 	return __pud_to_phys(pud);
 }
 
+#define pmd_index(addr)		(((addr) >> PMD_SHIFT) & (PTRS_PER_PMD - 1))
+
+static inline pmd_t *pud_to_folded_pmd(pud_t *pudp, unsigned long addr)
+{
+	return (pmd_t *)pudp;
+}
+
 static inline pmd_t *pud_pgtable(pud_t pud)
 {
 	return (pmd_t *)__va(pud_page_paddr(pud));
 }
 
-/* Find an entry in the second-level page table. */
-#define pmd_offset_phys(dir, addr)	(pud_page_paddr(READ_ONCE(*(dir))) + pmd_index(addr) * sizeof(pmd_t))
+static inline phys_addr_t pmd_offset_phys(pud_t *pudp, unsigned long addr)
+{
+	BUG_ON(!pgtable_l3_enabled());
 
-#define pmd_set_fixmap(addr)		((pmd_t *)set_fixmap_offset(FIX_PMD, addr))
-#define pmd_set_fixmap_offset(pud, addr)	pmd_set_fixmap(pmd_offset_phys(pud, addr))
-#define pmd_clear_fixmap()		clear_fixmap(FIX_PMD)
+	return pud_page_paddr(READ_ONCE(*pudp)) + pmd_index(addr) * sizeof(pmd_t);
+}
 
-#define pud_page(pud)			phys_to_page(__pud_to_phys(pud))
+static inline pmd_t *pmd_offset_lockless(pud_t *pudp, pud_t pud,
+					 unsigned long addr)
+{
+	if (!pgtable_l3_enabled())
+		return pud_to_folded_pmd(pudp, addr);
+	return (pmd_t *)__va(pud_page_paddr(pud)) + pmd_index(addr);
+}
+#define pmd_offset_lockless pmd_offset_lockless
+
+static inline pmd_t *pmd_offset(pud_t *pudp, unsigned long addr)
+{
+	return pmd_offset_lockless(pudp, READ_ONCE(*pudp), addr);
+}
+#define pmd_offset pmd_offset
+
+static inline pmd_t *pmd_set_fixmap(unsigned long addr)
+{
+	if (!pgtable_l3_enabled())
+		return NULL;
+	return (pmd_t *)set_fixmap_offset(FIX_PMD, addr);
+}
+
+static inline pmd_t *pmd_set_fixmap_offset(pud_t *pudp, unsigned long addr)
+{
+	if (!pgtable_l3_enabled())
+		return pud_to_folded_pmd(pudp, addr);
+	return pmd_set_fixmap(pmd_offset_phys(pudp, addr));
+}
+
+static inline void pmd_clear_fixmap(void)
+{
+	if (pgtable_l3_enabled())
+		clear_fixmap(FIX_PMD);
+}
 
 /* use ONLY for statically allocated translation tables */
-#define pmd_offset_kimg(dir,addr)	((pmd_t *)__phys_to_kimg(pmd_offset_phys((dir), (addr))))
+static inline pmd_t *pmd_offset_kimg(pud_t *pudp, u64 addr)
+{
+	if (!pgtable_l3_enabled())
+		return pud_to_folded_pmd(pudp, addr);
+	return (pmd_t *)__phys_to_kimg(pmd_offset_phys(pudp, addr));
+}
+
+#define pud_page(pud)			phys_to_page(__pud_to_phys(pud))
 
 #else
 
+static inline bool pgtable_l3_enabled(void) { return false; }
+
 #define pud_valid(pud)		false
 #define pud_page_paddr(pud)	({ BUILD_BUG(); 0; })
 #define pud_user_exec(pud)	pud_user(pud) /* Always 0 with folding */
diff --git a/arch/arm64/include/asm/tlb.h b/arch/arm64/include/asm/tlb.h
index 751bd57bc3ba..3197ed0702b4 100644
--- a/arch/arm64/include/asm/tlb.h
+++ b/arch/arm64/include/asm/tlb.h
@@ -87,6 +87,9 @@ static inline void __pmd_free_tlb(struct mmu_gather *tlb, pmd_t *pmdp,
 {
 	struct ptdesc *ptdesc = virt_to_ptdesc(pmdp);
 
+	if (!pgtable_l3_enabled())
+		return;
+
 	tlb_remove_ptdesc(tlb, ptdesc);
 }
 #endif
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index c3a5ee486ae8..b15d59ec0bee 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1929,13 +1929,11 @@ static short kvm_s2_resolve_vma_size(const struct kvm_s2_fault_desc *s2fd,
 		vma_shift = get_vma_page_shift(vma);
 	}
 
-#ifndef __PAGETABLE_PMD_FOLDED
-	if (vma_shift == PUD_SHIFT) {
+	if (pgtable_l3_enabled() && vma_shift == PUD_SHIFT) {
 		if (!fault_supports_stage2_huge_mapping(s2fd, PUD_SIZE))
 			vma_shift = PMD_SHIFT;
 	}
-#endif
-	if (vma_shift == CONT_PMD_SHIFT) {
+	if (vma_shift == CONT_PMD_SHIFT)
 		vma_shift = PMD_SHIFT;
 	if ((vma_shift == PMD_SHIFT &&
 	     !fault_supports_stage2_huge_mapping(s2fd, PMD_SIZE)) ||
diff --git a/arch/arm64/mm/fixmap.c b/arch/arm64/mm/fixmap.c
index 46e08631d08e..0d1c1798e52c 100644
--- a/arch/arm64/mm/fixmap.c
+++ b/arch/arm64/mm/fixmap.c
@@ -89,7 +89,7 @@ static void __init early_fixmap_init_pud(p4d_t *p4dp, unsigned long addr,
 	p4d_t p4d = READ_ONCE(*p4dp);
 	pud_t *pudp;
 
-	if (CONFIG_PGTABLE_LEVELS > 3 && !p4d_none(p4d) &&
+	if (ptg_pgtable_levels > 3 && !p4d_none(p4d) &&
 	    p4d_page_paddr(p4d) != __pa_symbol(bm_pud)) {
 		/*
 		 * We only end up here if the kernel mapping and the fixmap
diff --git a/arch/arm64/mm/hugetlbpage.c b/arch/arm64/mm/hugetlbpage.c
index 447e832ad512..efe0f90e041e 100644
--- a/arch/arm64/mm/hugetlbpage.c
+++ b/arch/arm64/mm/hugetlbpage.c
@@ -47,10 +47,9 @@ unsigned int arch_hugetlb_cma_order(void)
 
 static bool __hugetlb_valid_size(unsigned long size)
 {
-#ifndef __PAGETABLE_PMD_FOLDED
-	if (size == PUD_SIZE)
+	if (pgtable_l3_enabled() && size == PUD_SIZE)
 		return pud_sect_supported();
-#endif
+
 	if (size == CONT_PMD_SIZE || size == PMD_SIZE || size == CONT_PTE_SIZE)
 		return true;
 
@@ -314,10 +313,8 @@ unsigned long hugetlb_mask_last_page(struct hstate *h)
 {
 	unsigned long hp_size = huge_page_size(h);
 
-#ifndef __PAGETABLE_PMD_FOLDED
-	if (hp_size == PUD_SIZE && pud_sect_supported())
+	if (pgtable_l3_enabled() && hp_size == PUD_SIZE && pud_sect_supported())
 		return PGDIR_SIZE - PUD_SIZE;
-#endif
 	if (hp_size == CONT_PMD_SIZE)
 		return PUD_SIZE - CONT_PMD_SIZE;
 	if (hp_size == PMD_SIZE)
diff --git a/arch/arm64/mm/init.c b/arch/arm64/mm/init.c
index f3229c921d9c..e6c15b06dc46 100644
--- a/arch/arm64/mm/init.c
+++ b/arch/arm64/mm/init.c
@@ -362,8 +362,9 @@ void __init arch_mm_preinit(void)
 	 * Selected page table levels should match when derived from
 	 * scratch using the virtual address range and page size.
 	 */
-	VM_BUG_ON(ARM64_HW_PGTABLE_LEVELS(CONFIG_ARM64_VA_BITS) !=
-		  CONFIG_PGTABLE_LEVELS);
+	BUILD_BUG_ON_FIXED_PAGE_SIZE(
+		ARM64_HW_PGTABLE_LEVELS(CONFIG_ARM64_VA_BITS) !=
+		ptg_pgtable_levels);
 
 	if (PAGE_SIZE >= 16384 && get_num_physpages() <= 128) {
 		extern int sysctl_overcommit_memory;
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index 9bc4c0b4b4d5..731633c64557 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -1322,8 +1322,10 @@ static int __init __kpti_install_ng_mappings(void *__unused)
 
 	if (levels == 5 && !pgtable_l5_enabled())
 		levels = 4;
-	else if (levels == 4 && !pgtable_l4_enabled())
+	if (levels == 4 && !pgtable_l4_enabled())
 		levels = 3;
+	if (levels == 3 && !pgtable_l3_enabled())
+		levels = 2;
 
 	remap_fn = (void *)__pa_symbol(idmap_kpti_install_ng_mappings);
 
@@ -1726,7 +1728,7 @@ static void free_empty_pmd_table(pud_t *pudp, unsigned long addr,
 		free_empty_pte_table(pmdp, addr, next, floor, ceiling);
 	} while (addr = next, addr < end);
 
-	if (CONFIG_PGTABLE_LEVELS <= 2)
+	if (!pgtable_l3_enabled())
 		return;
 
 	if (!pgtable_range_aligned(start, end, floor, ceiling, PUD_MASK))
diff --git a/arch/arm64/mm/ptdump.c b/arch/arm64/mm/ptdump.c
index 9d9bcb6738f4..6f9ddaa5da7b 100644
--- a/arch/arm64/mm/ptdump.c
+++ b/arch/arm64/mm/ptdump.c
@@ -197,8 +197,10 @@ void note_page(struct ptdump_state *pt_st, unsigned long addr, int level,
 	ptval_t prot = 0;
 
 	/* check if the current level has been folded dynamically */
-	if (st->mm && ((level == 1 && mm_p4d_folded(st->mm)) ||
-	    (level == 2 && mm_pud_folded(st->mm))))
+	if (st->mm &&
+	    ((level == 1 && mm_p4d_folded(st->mm)) ||
+	     (level == 2 && mm_pud_folded(st->mm)) ||
+	     (level == 3 && mm_pmd_folded(st->mm))))
 		level = 0;
 
 	if (level >= 0)

