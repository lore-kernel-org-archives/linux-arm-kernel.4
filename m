Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367E5606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VeAUnRuR;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GcJmrzsJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e6YV/4uyJhth/kaV168gXeOYv+nCUks1qHs2WojToZg=; b=VeAUnRuRpIn0r9y+PbG6cMCY6W
	qm1wUf54pk6XpUw+7Nom0r2F9JA1lrUGk1i5NeHIzUMi8Mc3CxUmJIhR7vcxhe75RnYuc2r9XjbU9
	eatSFj2QKoHx1oHvgwbxg1tncBI9LpmHkPSyImOEItm92IMBXkSLp7dFN3c0xHqu13HAEOV9yRV3t
	z1T72xWhR+qOvCZ/svfanLe2aOzK3MKA2u77rL8+ua7clZsEVmXjewA4d2N+MiFIN+lCKf3qdVwwI
	YzHMXUmPSCWZCaKSJJKiG89PmIeeFDRRuBTlRoJYE8WeS4Wmoy3kXUbzmb5JV7FExifxCIzBg95Xc
	SCcOYtOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPT6-00000008UNO-0m3r;
	Tue, 01 Dec 2026 15:08:32 +0000
Received: from mail-pl1-x647.google.com ([2607:f8b0:4864:20::647])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPSr-00000008U6v-49zm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:08:29 +0000
Received: by mail-pl1-x647.google.com with SMTP id d9443c01a7336-2f1426c0ee8so32306575ad.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137696; x=1796742496; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e6YV/4uyJhth/kaV168gXeOYv+nCUks1qHs2WojToZg=;
        b=GcJmrzsJ+g2dAo2kyX2SioZk+8PpNbCoGP3tO5JBJMvGeBs52sKqg35F2tsHO4HO/i
         kDvUDGR7/fjiU7Kno/Uu6WmGt6RyDCGou2FKTnoLIWeNktpnQfIQgvreRAVNEX7+j8hi
         xYueI0RYdhx7cri7pXc2YdeTJPj6Bti15QxdIapoIKFAiRH/aLFmkYji9gIjSx0d3StK
         Ukyi77FICoZSs6sPErs0M+wuEMgffTngZk3l19NWX/MUxVsVkU+N+6Cu/1gJiVnrorR2
         Tmo08tEU/6wh+C1nlw3j+gBd6+24H4o+H1z2DmRmX58WIilErPQVVnSw32/+JWc3C58a
         UDaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137696; x=1796742496;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e6YV/4uyJhth/kaV168gXeOYv+nCUks1qHs2WojToZg=;
        b=Ae/RZW484qbStmZ9BSpFrNxxEtq6Ad5kZ5enqJSSowO77I2Cw3Dcmco7WfKC/EY0gd
         YiNmROohINqH3RYrNgLz1DS8RKd5BEHQiFG4qt9IG5IEWgUZ+lqiavwZz+citio5gSrg
         ToWYIScp7spAPOp5lPc91knv+mn8xhtZMzTy4y3qqd+hZWEh+uzM0VX4NiwSr9ZcrEL0
         wUc49xMCVTzDt3wDppsbTyNHgZVdkLkOR9zYpKKSQ48pzrYBVbHWA0mjWMnHLUtPkjds
         kRR4Ny3ytFlYHrHHcHKT7x24dVwwRnKHtfajA3lGLwkGh2vxJQ8eOxJQ8oLsGsvXBGbS
         tlzA==
X-Forwarded-Encrypted: i=1; AL+hErFBor4II4f5Y91fbhuTE4T5Xx88aVanubsSqWYvMzjf13EGoB6C6A3axBdW9UPpcijqdU88cEH5Qv7RRqgRdqIq@lists.infradead.org
X-Gm-Message-State: APuU4Z+DGbwYecinz1kwX5PJNC/tMI1TsK2ZD+j3KsHvl00OXxxPvxMy
	2Yfr/P+stmNq2TkZ5H1hZVYWnCKO5tH2anc4LqZ5QImB5hIN8WdqovXlxZhhUVZGl929EVdHW6T
	OcfTQsylpZnXZZ6DKuE8c+A==
X-Received: from plge8.prod.google.com ([2002:a17:902:cf48:b0:2e9:5b68:4b7d])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f683:b0:2f1:1e93:9f23 with SMTP id d9443c01a7336-2f11e939fd7mr141170995ad.49.1796137696242;
 Tue, 01 Dec 2026 07:08:16 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:52 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-11-jthoughton@google.com>
Subject: [PATCH v4 10/18] arm64/mm: Align vmemmap to maximal folio size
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
X-CRM114-CacheID: sfid-20261201_070818_056805_7CE1556B 
X-CRM114-Status: GOOD (  15.50  )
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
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
2.56.1.839.g22a8290db9-goog


