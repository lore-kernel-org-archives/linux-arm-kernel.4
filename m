Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D9B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 03:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bm5TDT16
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NwI5LO6UO+852Qc7aiXhwfkuD7uPTlKFv7/N54BYRUE=; b=Bm5TDT16FT9RZs
	zOhT10a4cAGwZyH9pLxDBXXj+6d3rT4AgrdfVuScQ4PewzQ6H0ysDLFCLiJiSZNCmiTgpJJ8a2Q6C
	4Zj3gfGA6YHuTaTg06BcSVY+a4Gvm8AGwCp0LOAI4Jc1gd258j+4qqioRUZwfhTGHZfCYDvpxZRgi
	l68lUTseb7vMJWniQp+hAtfF3etl3xguowKvFeiN3c+U0Yf3whJBSw+xspujJF5DFEcFkelmrMd21
	+qgyd4O2qocXpQI0ldruA/F4kc+EEBR+9ViJ281wnRJAhIm4125FBFZSMKcdjz1neh2HY9ADpbySz
	70POqOISxYqbWk6rpnMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6xj-00000006q0M-3G73;
	Thu, 31 Dec 2026 03:36:23 +0000
Received: from out28-53.mail.aliyun.com ([115.124.28.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6xg-00000006pzz-0aJ7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 03:36:22 +0000
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.515245|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.105196-0.00291028-0.891894;FP=5328542659988373225|1|1|8|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=victor@allwinnertech.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.ka1GvEz_1798688170;
Received: from 192.168.220.176(mailfrom:victor@allwinnertech.com fp:SMTPD_---.ka1GvEz_1798688170 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 11:36:11 +0800
Message-ID: <7e46cd1b-242d-74c6-d9ec-435ccd677869@allwinnertech.com>
Date: Thu, 31 Dec 2026 11:36:10 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:91.0) Gecko/20100101
 Thunderbird/91.9.0
Subject: [PATCH v2] ARM: tlb: make pmd_free_tlb() a no-op for folded PMD
Content-Language: en-US
From: Victor Hassan <victor@allwinnertech.com>
To: Russell King <linux@armlinux.org.uk>
Cc: Will Deacon <will@kernel.org>, "Aneesh Kumar K.V"
 <aneesh.kumar@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Nick Piggin <npiggin@gmail.com>, Peter Zijlstra <peterz@infradead.org>,
 linux-arch@vger.kernel.org, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org,
 allwinner-opensource-support <allwinner-opensource-support@allwinnertech.com>
References: <9ce3a23c-6481-2b4b-afca-8502607ef1ea@allwinnertech.com>
In-Reply-To: <9ce3a23c-6481-2b4b-afca-8502607ef1ea@allwinnertech.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_193620_370877_01F4077C 
X-CRM114-Status: UNSURE (   9.65  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_ARM_LPAE=n, arch/arm uses the classic 2-level page tables:
the PMD level is folded into the PGD (pgtable-2level.h defines
__PAGETABLE_PMD_FOLDED), so there is no PMD page to free.

free_pmd_range() still calls pmd_free_tlb() once for every fully
covered 2 MiB range.  ARM defines its own pmd accessors and so cannot
include asm-generic/pgtable-nopmd.h, whose pmd_free_tlb() is a no-op;
instead the call resolves to the generic macro.  That macro marks a
cleared PUD, sets tlb->freed_tables, and calls __pmd_free_tlb(), which
is an empty function without LPAE.  As a result,
tlb_flush_mmu_tlbonly() does not take its early return and tlb_flush()
calls flush_tlb_range() across a range extended by every covered block,
although no page table page was freed or cleared.  On ARMv7 this calls
v7wbi_flush_user_tlb_range(), which issues one TLBIMVA per 4 KiB page.

This was measured on an ARMv7 system (Cortex-A55 in 32-bit mode) running
Linux 5.15 with CONFIG_ARM_LPAE=n, using a populate=0 mmap()/munmap()
microbenchmark: a 16 MiB anonymous mapping takes 79.6 us before the fix
and 3.5-4.4 us after, while a 32 MiB mapping takes 162 us before and
5.6 us after.  A 1 MiB mapping, which covers no complete 2 MiB range,
measures 4.8 us and is not affected.

The affected code path is unchanged in v7.4-rc7, on which this patch is
based: free_pmd_range() still calls pmd_free_tlb(), the generic macro
still sets freed_tables and extends the invalidation range, and ARMv7
still issues one TLBIMVA per page.

Make pmd_free_tlb() a no-op when !CONFIG_ARM_LPAE, matching
asm-generic/pgtable-nopmd.h.  The real page table freeing path still
uses pte_free_tlb(), and the LPAE path is unchanged.

Fixes: b78180b97dcf ("arm/tlb: Convert to generic mmu_gather")
Signed-off-by: Victor Hassan <victor@allwinnertech.com>

---
Changes in v2:
 - Add Fixes tag.

diff --git a/arch/arm/include/asm/tlb.h b/arch/arm/include/asm/tlb.h
index ea4fbe7b17f6..543952c51e5c 100644
--- a/arch/arm/include/asm/tlb.h
+++ b/arch/arm/include/asm/tlb.h
@@ -27,6 +27,20 @@
 #else /* !CONFIG_MMU */
 
 #include <asm/tlbflush.h>
+
+#ifndef CONFIG_ARM_LPAE
+/*
+ * With the classic 2-level page tables the PMD level is folded into the
+ * PGD (pgtable-2level.h sets __PAGETABLE_PMD_FOLDED).  We cannot include
+ * asm-generic/pgtable-nopmd.h because ARM defines its own pmd accessors,
+ * so provide the folded-level no-op here: free_pmd_range() calls
+ * pmd_free_tlb() for every fully covered range, and the generic macro
+ * would otherwise record freed_tables and widen the TLB invalidation
+ * range for a PMD page that was never allocated.
+ */
+#define pmd_free_tlb(tlb, pmdp, addr)	do { } while (0)
+#endif
+
 #include <asm-generic/tlb.h>
 
 static inline void
-- 
2.50.1



