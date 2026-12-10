Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30547606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m3aROiJI;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DzLRCYU0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3FRZKsIpjQH+llFupzbY5fOXT+WuGwiTN9SfhxPcXmw=; b=m3aROiJI0b0C8Kebu9YToa6vQC
	TT4TSayzmj7a+rjVuo0paMIFHQOoV+5d4tsrd+3ZXq5yFgA/B3rfbKfdrjkTOKe2nwbkWaIVvQeh6
	lqHafFUikZbOtjz+h9Pl1OCcQAAuntomwrOlyD5d5Ka9EloZp068IWoyB45fmD4HHOD0CYhOxGM5w
	tWT23LZHGgriGQqF8TlmdduqAPr8d+4xnS9B4Zt43CpZeq1NctBfgQmu1Q5qx9b9UpsF4xebC5hJl
	8+J0wg/i7fPHnhAc2unyrbGZ9IiiQBCPoeyH9jZPC6pwLmJ9cbGtW13LNlpZNaEMc3Q2P6546ZeK6
	tWpLxekQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmD-0000000DlQB-2iRp;
	Thu, 10 Dec 2026 03:25:01 +0000
Received: from mail-pf1-x446.google.com ([2607:f8b0:4864:20::446])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUm8-0000000DlHz-1rc1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:24:57 +0000
Received: by mail-pf1-x446.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso1257880b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873095; x=1797477895; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3FRZKsIpjQH+llFupzbY5fOXT+WuGwiTN9SfhxPcXmw=;
        b=DzLRCYU00oVgKeQdiCSYEnKtJsMAeR5bCosGVlWlUViE/gazde03D5nCRIi0Z/U6RN
         xZRbCJSGdzlhWgWYLPckXHAyBiTOmAhNTkddXsArilWZ7+hZiX3pBBSIpLRSHr8XaRIz
         jPwwPnpL+jOO0omHuNo3BAaqSxH6ERMJ1x7dBPJUsfEjTrdiLhEoXE+U7QS6i9QW9Jz+
         v9dEk/TY4fTKP90gCE2DZ/6bkFwhaHHurXpoOzBm9PvIa/t/nQYXZVLPMN9NTISofzoP
         InC9diC0MJ5oL0y6wmaE9Xh+MXL2W2GijtAbLqhxOUTH1ncDiuSx/cdY57l4nRHfwNXM
         Yx0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873095; x=1797477895;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3FRZKsIpjQH+llFupzbY5fOXT+WuGwiTN9SfhxPcXmw=;
        b=lOHYiEvxwQofHLwZNfEAbxIhK1JjWXe2HjkdsagyIkebPgKki5LJD8NpAq3CHpBvgx
         9hAYB/QHgfHFX5tisgr73fq9UoYxpFx0ZFbBEZItLKmroY6nfH90aT35w61wjGCm/BuK
         0dtTtX4jQFdyGL3VvFBWe5IBmgJ44UidCwYumcjC7ltRYvlLa2vPYz4HXZjsNlbNU5Ms
         meHbWu7RtVCD04t0BRIVFD3JwOEMLLQkXIgE4jNM5izEx9/f6h0VUMz4kcXbrsGTtZVZ
         FPJMZmux5MYUaH8tisp2QApcNlu1yAAnJO3NlYjEY9UdvH44lsS9p05wTIgAOsKWQWBH
         gVJg==
X-Forwarded-Encrypted: i=1; AL+hErFqs+kCmqPT7ofCvZY128eYZj8oVX0AKOh21qvz+bhFaDJYnFr88StHoHCy/vjDQP8A5h7SgBH5NR6IHOjt/kgl@lists.infradead.org
X-Gm-Message-State: AB4q+uHCVO7bja9lcHyWldJDFs8CVX3aCWWbMS4Q/9TX5ylQbNRLsPEY
	E7af6YxKVtSHxMe9+u+Z9PgxCu2EGTu4TuOM7RZqSldu49CkIfyyXD8isk9+LvylN68KOiYscTZ
	k1buS5vh26yrEXWuepZ4uYw==
X-Received: from pjbpv2.prod.google.com ([2002:a17:90b:3c82:b0:3b3:e838:829d])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2644:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3b86f7084d2mr4513714a91.41.1796873094747;
 Wed, 09 Dec 2026 19:24:54 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:19 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-12-jthoughton@google.com>
Subject: [PATCH v5 11/18] arm64: Support hugetlb vmemmap optimization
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
X-CRM114-CacheID: sfid-20261209_192456_492846_F1A40539 
X-CRM114-Status: GOOD (  16.40  )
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

Support HVO if HW AF and BBML3 are supported. These are the required
features for the vmemmap to be modified in place: HW AF is needed to
remap in-use vmemmap PTEs with the AF trick in vmemmap_update_pte(), and
BBML3 is needed because HVO shatters in-use vmemmap PMD block mappings
into PTE tables (see vmemmap_split_pmd()). BBML3 allows this block ->
table transition without break-before-make.

On arm64 systems that do not have the required hardware features to
support HVO, the HVO sysctl will not appear, and any attempts to enable
HVO (either via the command line or via
CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON=y) will have no effect.
As HVO cannot be enabled after boot on arm64, the sysctl also does not
appear if HVO was not enabled at boot.

Because HVO support is only known after the vmemmap has been populated,
disable the section-based vmemmap optimization in vmemmap_populate(), as
LoongArch and powerpc do. Boot-time HugeTLB folios are then optimized
when they are gathered.

Don't support HVO with 36-bit VAs: VMEMMAP_OPTIMIZATION raises
ARM64_MEMSTART_ALIGN to the maximal folio size (16G), which is half of
the 32G linear region in that configuration.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/Kconfig               | 1 +
 arch/arm64/include/asm/pgtable.h | 6 ++++++
 arch/arm64/mm/mmu.c              | 9 +++++++++
 3 files changed, 16 insertions(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 4cce60c2de66..4ec36379d705 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -95,6 +95,7 @@ config ARM64
 	select ARCH_WANT_FRAME_POINTERS
 	select ARCH_WANT_HUGE_PMD_SHARE if ARM64_4K_PAGES || (ARM64_16K_PAGES && !ARM64_VA_BITS_36)
 	select ARCH_WANT_LD_ORPHAN_WARN
+	select ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP if ARM64_HW_AFDBM && !ARM64_VA_BITS_36
 	select ARCH_WANTS_EXECMEM_LATE
 	select ARCH_WANTS_NO_INSTR
 	select ARCH_WANTS_THP_SWAP if ARM64_4K_PAGES
diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 199ca086b430..b7bf3d5c0855 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1931,6 +1931,12 @@ static inline void clear_young_dirty_ptes(struct vm_area_struct *vma,
 
 #endif /* CONFIG_ARM64_CONTPTE */
 
+#define arch_supports_vmemmap_remap arch_supports_vmemmap_remap
+static inline bool arch_supports_vmemmap_remap(void)
+{
+	return system_supports_bbm_through_af();
+}
+
 #define vmemmap_update_pte vmemmap_update_pte
 static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
 				     const pte_t pte)
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index a61464cf7367..ac89c8438df7 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -30,6 +30,7 @@
 #include <linux/mm_inline.h>
 #include <linux/pagewalk.h>
 #include <linux/stop_machine.h>
+#include <linux/vmemmap-optimization.h>
 
 #include <asm/barrier.h>
 #include <asm/cputype.h>
@@ -1843,6 +1844,14 @@ int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
 	/* [start, end] should be within one section */
 	WARN_ON_ONCE(end - start > PAGES_PER_SECTION * sizeof(struct page));
 
+	/*
+	 * Whether HVO is supported is only known once the system-wide CPU
+	 * features have been finalized, which is after the vmemmap has been
+	 * populated, so the section-based vmemmap optimization is not
+	 * supported. Boot-time HugeTLB folios are optimized later instead.
+	 */
+	section_vmemmap_optimization_disable(start, end);
+
 	if (!IS_ENABLED(CONFIG_ARM64_4K_PAGES) ||
 	    (end - start < PAGES_PER_SECTION * sizeof(struct page)))
 		return vmemmap_populate_basepages(start, end, node, altmap);
-- 
2.56.1.987.g2ec0ab4260-goog


