Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183E9606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hFJiwcPy;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JEPKIWS+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iSSOefpSbD8sVpjkpWw//cDN0aKgvGwKNBHFdIn6L2A=; b=hFJiwcPy+UjW8gAEGk5sTt/TdF
	sUskBBdPD7ACImJ//FACuXY1CtGNHHsr0Wchftj01O+ux4mKaRrO9+uXnn4Zxjyvok3ydPpSMvG4v
	FfSsRbeexiiQ93yRNQkPyFlGsh9giXaDfuEz9pU3ac1G4tRmNoClT+mGFx92SJid2yMRU5ogC1bpd
	C/6qm5Vq1mPO9q0DOFfqdBJGQcxtA+SBDUckN5vUFYUNZUPfd7gjntcWOtZ6lBPVTu0pgl5i8L7kE
	NymSD+gomG9XQBxFycsbQ28JiTi598v5sqctxuGHoiawd0W5FNyWKlTBgpm6CNqL4X3ug7QOvGGqW
	xGzcGVnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmD-0000000DlPe-0yEg;
	Thu, 10 Dec 2026 03:25:01 +0000
Received: from mail-pg1-x546.google.com ([2607:f8b0:4864:20::546])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUm6-0000000DlF5-2MCO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:24:56 +0000
Received: by mail-pg1-x546.google.com with SMTP id 41be03b00d2f7-ce138f05715so1478463a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873093; x=1797477893; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iSSOefpSbD8sVpjkpWw//cDN0aKgvGwKNBHFdIn6L2A=;
        b=JEPKIWS+KX306OWWLefu5zhzbrcBRcLe/0mkRWBEZnF2ML3/TMZJ2zHCq9C6VfwHuT
         i4aHNkOTCVQ8HqMJwJU20wxmNn+/7ThFopMOQqQuHQuKhXC8Qewq+wPOAXG+VibjrddS
         rM/nfmmfZUQqoUbajQ4xnXNZV3y0FOgufh/9yPOiUaI0EGnLCTN/g+8luELar1l55yIT
         jkC5mYcASMr9A5fIrIHJkp1Ink6Qt7tUdIC2ir1og0Dm0Sdt4KKZJphF/tJfu/DuE/GE
         HvoA4dIAxnXBU4i+tpeCP67uG3HFougo1k0vkngpYW6RnN6CwWMXLv9fboAakBOpIyuk
         9rlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873093; x=1797477893;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSSOefpSbD8sVpjkpWw//cDN0aKgvGwKNBHFdIn6L2A=;
        b=0WBupbgpC6pQitCtGokqxLl9yE4wd4Z2y9whQRgYJDTH91OFL0krAYEy8QUn+vVAoq
         UViO+qZIn6IQaAUNCNvcfYN/+s30sGGNjTVI3VdR5RWUSU454VZ3zC0kt9W35Zcc/WRF
         FJWhhWTmwV+94oMhPotZ76kmtW01T1sZzuqiUmt1b6SDvD5BshbeqmSWhyFBxwQaAe2d
         9KhTBp3kHK3lP6mD+BjCUI4a8I0tp8lVhZ0/h6yHsZwsgSzBUkWqZVDxc5y6npWuZBDE
         zrSkt8jqwN2ywFFJxIdIWPrebh183+7ynI3fbbplEgmiEfjJYshFWcd2cCkzcnY3tjH2
         ADAA==
X-Forwarded-Encrypted: i=1; AL+hErF7tRK/GTJxZarKb6NwijPhKT+HJA/FRXZ8c6KvYTk2Smk0Jr9uUb8I1WOh5O56MPLPYz//oAnGDuS4eC2M/8Bu@lists.infradead.org
X-Gm-Message-State: APuU4Z8RGh/GnTp/bxoF5MBUS0mOBh34NjHYuFIA46OqpDApt3Ki8jdM
	KmDtUvj5QfaVUttcXLGpQMfx5c3THuag7HAlONewMh/1oITqcGY7tWwA+I3IGNNaOnNi9TdGTZC
	0yAiy1e1jc/9cN/+HI0stpg==
X-Received: from pgbdp14.prod.google.com ([2002:a05:6a02:f0e:b0:ce1:7808:f30c])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:400f:b0:40d:5157:feeb with SMTP id adf61e73a8af0-41c565bd0femr5267891637.10.1796873092835;
 Wed, 09 Dec 2026 19:24:52 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:18 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-11-jthoughton@google.com>
Subject: [PATCH v5 10/18] arm64/mm: Align vmemmap to maximal folio size
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_192454_611371_DE370EA2 
X-CRM114-Status: GOOD (  14.84  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_VMEMMAP_OPTIMIZATION, compound_head() derives a tail page's
head by masking its address. This requires the head struct page of every
folio to be naturally aligned to the folio's vmemmap size, up to
MAX_FOLIO_VMEMMAP_ALIGN.

On arm64, the vmemmap is offset by memstart_addr, which is only aligned
to ARM64_MEMSTART_ALIGN: as little as 512M with 64K pages, where 16G
CONT_PMD hugetlb folios exist. VMEMMAP_START itself is sufficiently
aligned for all supported page sizes and VA sizes.

Raise ARM64_MEMSTART_ALIGN to cover MAX_FOLIO_VMEMMAP_ALIGN, and assert
at build time that VMEMMAP_START is suitably aligned. This is a no-op
until arm64 enables HVO, which selects CONFIG_VMEMMAP_OPTIMIZATION.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/mm/init.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/mm/init.c b/arch/arm64/mm/init.c
index 4e7682dfe366..c3e937b842aa 100644
--- a/arch/arm64/mm/init.c
+++ b/arch/arm64/mm/init.c
@@ -35,6 +35,7 @@
 #include <linux/kmemleak.h>
 #include <linux/execmem.h>
 #include <linux/arm-rsi-cmds.h>
+#include <linux/vmemmap-optimization.h>
 
 
 #include <asm/boot.h>
@@ -92,11 +93,22 @@ phys_addr_t __ro_after_init arm64_dma_phys_limit;
  * in the virtual address space.
  */
 #if ARM64_MEMSTART_SHIFT < SECTION_SIZE_BITS
-#define ARM64_MEMSTART_ALIGN	(1UL << SECTION_SIZE_BITS)
+#define ARM64_MEMSTART_BASE_ALIGN	(1UL << SECTION_SIZE_BITS)
 #else
-#define ARM64_MEMSTART_ALIGN	(1UL << ARM64_MEMSTART_SHIFT)
+#define ARM64_MEMSTART_BASE_ALIGN	(1UL << ARM64_MEMSTART_SHIFT)
 #endif
 
+/*
+ * With CONFIG_VMEMMAP_OPTIMIZATION, compound_head() masks the address of a
+ * tail page to find its head, so the head struct page of every folio must be
+ * naturally aligned to the folio's vmemmap size. The vmemmap is offset by
+ * memstart_addr, so memstart_addr must be aligned to the largest folio size.
+ */
+#define ARM64_VMEMMAP_OPT_ALIGN						\
+	PFN_PHYS(MAX_FOLIO_VMEMMAP_ALIGN / sizeof(struct page))
+#define ARM64_MEMSTART_ALIGN						\
+	max_t(phys_addr_t, ARM64_MEMSTART_BASE_ALIGN, ARM64_VMEMMAP_OPT_ALIGN)
+
 static void __init arch_reserve_crashkernel(void)
 {
 	unsigned long long crash_base, crash_size, cma_size = 0;
@@ -218,6 +230,8 @@ void __init arm64_memblock_init(void)
 	/*
 	 * Select a suitable value for the base of physical memory.
 	 */
+	BUILD_BUG_ON(compound_info_has_mask() &&
+		     !IS_ALIGNED(VMEMMAP_START, MAX_FOLIO_VMEMMAP_ALIGN));
 	memstart_addr = round_down(memblock_start_of_DRAM(),
 				   ARM64_MEMSTART_ALIGN);
 
-- 
2.56.1.987.g2ec0ab4260-goog


