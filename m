Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABC5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 03:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V0WxeNyT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:From:Cc:To:MIME-Version:Date:Message-ID:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=30D+9OObaI9OP5MaQAGNLQzkMEocyEwYR0j6O9w3QgY=; b=V0WxeNyToZOovFvdqfWuVIKI6F
	YiHjkWMc7BHqzDZHdwG97WaBDP8O0vm/w4k4VJhoI+QvjMeq7ECGbRYu3dU2VfOcdsqLqiI14mQ8I
	cL8sTD1LYGv3+mKLHo5DrFNLNNxVMniKIS8QzFbyWyc3FGe44G1Q5NmpF7coSWUrLnrT3zOYO9Zji
	qo2UYZT0Ye1oaZrNfrQO1oAPy1gtNTTUpYWI+BnjqNY3Fj929UCNlK23H97k+gt1JagoJCyVjojZx
	T43mV3bmYzdD9rvVA/FrFKbueSRyibQjvwHq12fUDzDXBjrINdCsQVKxqUQQuraaXBw4ASB0qUMup
	dGfxgfbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijvY-00000004yZN-47hZ;
	Wed, 30 Dec 2026 03:00:36 +0000
Received: from out28-170.mail.aliyun.com ([115.124.28.170])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijvV-00000004yYw-15HG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 03:00:35 +0000
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.4471879|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0236826-0.00250181-0.973816;FP=5292513861895666409|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=victor@allwinnertech.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kZEV8vD_1798599623;
Received: from 192.168.220.176(mailfrom:victor@allwinnertech.com fp:SMTPD_---.kZEV8vD_1798599623 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 11:00:25 +0800
Message-ID: <9ce3a23c-6481-2b4b-afca-8502607ef1ea@allwinnertech.com>
Date: Wed, 30 Dec 2026 11:00:23 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:91.0) Gecko/20100101
 Thunderbird/91.9.0
Content-Language: en-US
To: Russell King <linux@armlinux.org.uk>
Cc: Will Deacon <will@kernel.org>, "Aneesh Kumar K.V"
 <aneesh.kumar@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Nick Piggin <npiggin@gmail.com>, Peter Zijlstra <peterz@infradead.org>,
 linux-arch@vger.kernel.org, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org,
 allwinner-opensource-support <allwinner-opensource-support@allwinnertech.com>
From: Victor Hassan <victor@allwinnertech.com>
Subject: [PATCH] ARM: tlb: make pmd_free_tlb() a no-op for folded PMD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_190033_487075_5BE04EE6 
X-CRM114-Status: UNSURE (   8.55  )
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Signed-off-by: Victor Hassan <victor@allwinnertech.com>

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



