Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871D2606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=06RF3RiB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nye+CS+c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=f3mY9GgZjKxkvlzB5e8f7lIRPhZTFsv32BGLfPMifPU=; b=06RF3RiBlKcXHa
	niVBpIyNqmDikvDF+pyR3Vg0IHU5mNd9PEx3iH4xZXiPqzrHBIZj243LvmQfi9qjDwmSRc4/bRxmv
	u9Da7oy6TbIo4b1desUH8+ql2S2EvHJ4sFM/WI2S607nWTLKYo5t3olHHrxFcMkFSjS+SeLU8nMLO
	Hkqj0o+U1BA5Ex0tycIOCQlus4l0cgYkWABpT9x0W5SlAHPtcq1X+IG2AdLKxPqd3wEIr936OWppA
	iCCNSyhwKTH0XyN+HOGrSIi7O6Er8UmDD0UPiTQ47BjcW9ME0VutuJNtWgEyI2ZMh52Ma7mWkDrMg
	1SwAhIZ7zh6ceHfTc4Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4I-00000006EMy-01Oa;
	Tue, 01 Dec 2026 01:54:06 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3h-00000006DnH-0Y0d
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:35 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so118106975e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090007; x=1796694807; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3mY9GgZjKxkvlzB5e8f7lIRPhZTFsv32BGLfPMifPU=;
        b=nye+CS+cFR0v6FD24goDbCG7niS6MPBjr9LSs/yaT8jFdEHT8pj96DmCkT83aRB/1k
         ipMsb6tJW5LHJCqwKuVvRgaSvtf9DEYNKRd1+5pa7jJnEhwCs5VEqLbNDNUau6EbX1Xp
         FdRf0pAUJOphoOV5HQt8ETRmgR7vxeBg6OvkmYs7jre/miRsIvWHo+WtvQj7jNeDf1pD
         Ji6qCTfts2pPjoOE+iint8hUhIY2sxoLLDynwKSUa1a9hKiinICGdXfqOqE68NO50mLr
         syuxULqeeNjd6NdRIr3H7s/xO0hIeLSg6hMcYeyrC+kBFxhTJ2YEzHbA+HYhEShIFiQo
         Y1RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090007; x=1796694807;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f3mY9GgZjKxkvlzB5e8f7lIRPhZTFsv32BGLfPMifPU=;
        b=lYmZ4niK5WVh4+P/mySsf1c/jpFewDG1fUkD7qdhJLipcdJ0Og2REssJHpg0M4Rwy8
         kD/qaKxcavke0vbFXXQrzfTbwvXZqYlvyIXtED55s2HglUAAplK2xDjt1JDEYqq0eHbh
         ErVYzwn+7OrtMGAayyh/s3OA888y3wX7TdCKj6Papmkd/7B54sBGUyqMX4bkWgbXs9q9
         /qUh+RO708xls7Ra6Cvt2VutKkjOptp/dP4F998yxHiK69XAPLr5p9R2PRmfAG5mgPsk
         fJmyJo0ffjud3qbZjJxKWRY6I+BzK4s8XHPj7OjegbW0+LZoNHNPmK/10CSBZ1JfcfOY
         g+9Q==
X-Gm-Message-State: APuU4Z81MQBx+iC3Sp+JiCh7FcOcY63Iaxo4iWAEW0YQ+q+U6LkgEybi
	hDyXd82ryFTxJEm342WcnGgZb/PSVWevAQ3ySemDYhqiJjS3fmVz2gShKh6Y9wBdwqTZt0Fg
X-Gm-Gg: AZFdTZc6vJqoXq89AZ4KOo6xHf/bB2/5tZlK16dZNXQJ/1Y/R14lN0w7l+3/cmNiF+t
	KVMuVzlaIG+H/Og7/PR+lJxe8DxsUO9aVg3/1bcTaCOgQ1CIkBf1fzYtJK+wGUhe3NIKjne/Nq3
	zzITKdcvbuUMypL7xuLAvPVoES5f1OSvu+am1XxvWJAUPctthfbx55TIEAhXGTGE0WWgWPigCMi
	rcw0+DI1yOFKY1eV7vO4XuhQBgiKJKP60wyzngdWyVW3JXMU5gXT6Up/fkTGajyftH60NlIQlVU
	SzgpeMC0jXuc1USkntoe4aNjUZ9i0YCKl0bO4SENDsMljwpPV5aSvizxtYLsqzy7ra//gYqTTEo
	R5IWZxu37JY8ufZQdYWYI6Fhq6XCg57pyEXyu19CpNdc7BZ7kbvh+0aXrKmPOG+wiCDZgJN3+lF
	0t+7aIKfWSUTsVumv5dR6pVj0787cABdn19ZvDUmcEevaf1SAJfL5Orb/HiVTU00+pO6Vf6ctfS
	Sx5uucORQSZ651QMKbWFNtdq/zPzqtIRy0kx7IXC1T27em28RCHWbIyMNBfhKXp2+PVGJGrhuTL
	ItOywD9PdCjb0L7vM7xFMCInCpAAHJu/VxAzFfT75WHU34z7HPOi/HeiDKg=
X-Received: by 2002:a05:600c:800e:b0:4bb:7757:fe58 with SMTP id 5b1f17b1804b1-4bb8881b9d7mr729122355e9.19.1796090006649;
        Mon, 30 Nov 2026 17:53:26 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:26 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Subject: [RFC PATCH v2 24/43] arm64: fixmap: Size slots and page tables for PAGE_SIZE_MIN
Date: Tue,  1 Dec 2026 01:51:56 +0000
Message-ID: <20261201015240.1017259-25-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175329_205244_748A0086 
X-CRM114-Status: GOOD (  17.12  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

The fixmap slots are enumerators, so their number must be a compile-time
constant, but some of them were computed from PAGE_SIZE. With a
boot-time page size the number of slots needed is largest when PAGE_SIZE
is PAGE_SIZE_MIN, so use that for FIX_FDT and NR_FIX_BTMAPS.

The statically allocated fixmap page tables are sized in the same way.
bm_pte becomes a flat array of FIXMAP_PTE_SIZE_MAX bytes worth of
entries, where FIXMAP_PTE_SIZE_MAX is the maximum of the PTE table space
needed for each supported page size, and fixmap_pte() and
early_fixmap_init_pte() index into it. bm_pmd and bm_pud use
MAX_PTRS_PER_PMD and MAX_PTRS_PER_PUD. The check that the fixmap does
not grow into the PCI I/O region is made with PAGE_SHIFT_MAX, and a
static assertion verifies that a single PMD table covers the fixmap for
each page size.

For a compile-time page size the resulting sizes are unchanged.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit c6b26dd9b60ee6a5813d78688a4704e849d90048)
---
 arch/arm64/include/asm/fixmap.h | 12 ++++++++----
 arch/arm64/mm/fixmap.c          | 34 ++++++++++++++++++++++-----------
 2 files changed, 31 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/include/asm/fixmap.h b/arch/arm64/include/asm/fixmap.h
index 5ec75d6daf36..fd3597e920bc 100644
--- a/arch/arm64/include/asm/fixmap.h
+++ b/arch/arm64/include/asm/fixmap.h
@@ -43,7 +43,7 @@ enum fixed_addresses {
 	 * whether it crosses any page boundary.
 	 */
 	FIX_FDT_END,
-	FIX_FDT = FIX_FDT_END + DIV_ROUND_UP(MAX_FDT_SIZE, PAGE_SIZE) + 1,
+	FIX_FDT = FIX_FDT_END + DIV_ROUND_UP(MAX_FDT_SIZE, PAGE_SIZE_MIN) + 1,
 
 	FIX_EARLYCON_MEM_BASE,
 	FIX_TEXT_POKE0,
@@ -89,7 +89,7 @@ enum fixed_addresses {
 	 * offset within a page. early_ioremap() maps the page-aligned
 	 * physical range, so the initial offset can consume an extra page.
 	 */
-#define NR_FIX_BTMAPS		((SZ_256K / PAGE_SIZE) + 1)
+#define NR_FIX_BTMAPS		((SZ_256K / PAGE_SIZE_MIN) + 1)
 #define FIX_BTMAPS_SLOTS	7
 #define TOTAL_FIX_BTMAPS	(NR_FIX_BTMAPS * FIX_BTMAPS_SLOTS)
 
@@ -111,8 +111,12 @@ enum fixed_addresses {
 
 #define FIXADDR_SIZE		(__end_of_permanent_fixed_addresses << PAGE_SHIFT)
 #define FIXADDR_START		(FIXADDR_TOP - FIXADDR_SIZE)
-#define FIXADDR_TOT_SIZE	(__end_of_fixed_addresses << PAGE_SHIFT)
-#define FIXADDR_TOT_START	(FIXADDR_TOP - FIXADDR_TOT_SIZE)
+#define __FIXADDR_TOT_SIZE(page_shift)					\
+	(__end_of_fixed_addresses << (page_shift))
+#define __FIXADDR_TOT_START(page_shift)					\
+	(FIXADDR_TOP - __FIXADDR_TOT_SIZE(page_shift))
+#define FIXADDR_TOT_SIZE	__FIXADDR_TOT_SIZE(PAGE_SHIFT)
+#define FIXADDR_TOT_START	__FIXADDR_TOT_START(PAGE_SHIFT)
 
 #define FIXMAP_PAGE_IO     __pgprot(PROT_DEVICE_nGnRE)
 
diff --git a/arch/arm64/mm/fixmap.c b/arch/arm64/mm/fixmap.c
index bd48a21a98f9..46e08631d08e 100644
--- a/arch/arm64/mm/fixmap.c
+++ b/arch/arm64/mm/fixmap.c
@@ -17,27 +17,39 @@
 #include <asm/tlbflush.h>
 
 /* ensure that the fixmap region does not grow down into the PCI I/O region */
-static_assert(FIXADDR_TOT_START > PCI_IO_END);
+static_assert(__FIXADDR_TOT_START(PAGE_SHIFT_MAX) > PCI_IO_END);
 
-#define NR_BM_PTE_TABLES \
-	SPAN_NR_ENTRIES(FIXADDR_TOT_START, FIXADDR_TOP, PMD_SHIFT)
-#define NR_BM_PMD_TABLES \
-	SPAN_NR_ENTRIES(FIXADDR_TOT_START, FIXADDR_TOP, PUD_SHIFT)
+#define FIXMAP_LEVEL(page_shift, lvl, vstart, vend)			\
+	SPAN_NR_ENTRIES(vstart, vend, PGTABLE_LEVEL_SHIFT(page_shift, lvl))
 
-static_assert(NR_BM_PMD_TABLES == 1);
+#define FIXMAP_PAGES(page_shift, level)					\
+	FIXMAP_LEVEL(page_shift, level,					\
+		     __FIXADDR_TOT_START(page_shift), FIXADDR_TOP)
+
+#define FIXMAP_SIZE(page_shift, level)					\
+	(FIXMAP_PAGES(page_shift, level) * (UL(1) << (page_shift)))
+
+#define FIXMAP_PTE_SIZE_MAX						\
+	MAX_IF_HAVE_PGSZ(FIXMAP_SIZE(ARM64_PAGE_SHIFT_4K, 2),		\
+			 FIXMAP_SIZE(ARM64_PAGE_SHIFT_16K, 2),		\
+			 FIXMAP_SIZE(ARM64_PAGE_SHIFT_64K, 2))
+
+static_assert(FIXMAP_PAGES(ARM64_PAGE_SHIFT_4K, 1) == 1);
+static_assert(FIXMAP_PAGES(ARM64_PAGE_SHIFT_16K, 1) == 1);
+static_assert(FIXMAP_PAGES(ARM64_PAGE_SHIFT_64K, 1) == 1);
 
 #define __BM_TABLE_IDX(addr, shift) \
 	(((addr) >> (shift)) - (FIXADDR_TOT_START >> (shift)))
 
 #define BM_PTE_TABLE_IDX(addr)	__BM_TABLE_IDX(addr, PMD_SHIFT)
 
-static pte_t bm_pte[NR_BM_PTE_TABLES][PTRS_PER_PTE] __bss_pgtbl;
-static pmd_t bm_pmd[PTRS_PER_PMD] __bss_pgtbl __maybe_unused;
-static pud_t bm_pud[PTRS_PER_PUD] __bss_pgtbl __maybe_unused;
+static pte_t bm_pte[FIXMAP_PTE_SIZE_MAX / sizeof(pte_t)] __bss_pgtbl;
+static pmd_t bm_pmd[MAX_PTRS_PER_PMD] __bss_pgtbl __maybe_unused;
+static pud_t bm_pud[MAX_PTRS_PER_PUD] __bss_pgtbl __maybe_unused;
 
 static inline pte_t *fixmap_pte(unsigned long addr)
 {
-	return &bm_pte[BM_PTE_TABLE_IDX(addr)][pte_index(addr)];
+	return &bm_pte[BM_PTE_TABLE_IDX(addr) * PTRS_PER_PTE + pte_index(addr)];
 }
 
 static void __init early_fixmap_init_pte(pmd_t *pmdp, unsigned long addr)
@@ -46,7 +58,7 @@ static void __init early_fixmap_init_pte(pmd_t *pmdp, unsigned long addr)
 	pte_t *ptep;
 
 	if (pmd_none(pmd)) {
-		ptep = bm_pte[BM_PTE_TABLE_IDX(addr)];
+		ptep = &bm_pte[BM_PTE_TABLE_IDX(addr) * PTRS_PER_PTE];
 		__pmd_populate(pmdp, __pa_symbol(ptep),
 			       PMD_TYPE_TABLE | PMD_TABLE_AF);
 	}

