Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5E6606A6B0
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hzpGXCqd;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CY63Qf95
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4pw/wgZOfVdit0hUqc2lLFJFbVjTPg/Pt0y2utJS6Rs=; b=hzpGXCqdRD6KZFyN7j6Az85bFS
	2YI2ejb2oA1Rw9rfF9t4xPRf7I8viY7DROo/zzXbi0b52L8Ico2hWP53cUtR2mQ88GAw66nsd50gK
	1oqEPhNPwX+1v/kxe49t0IPtgeWqw9mUoOnH54VBKQfPF3Rz4L3r4W8vGv0Q6wykWmWyqMGkzp178
	7xP7c8ctdFku7gb1q0XWlLOlQEMKj+P/cFijsBygmAiBVnkemhAXDsrvpN59OEAwW/wX1JJC1R9bV
	EULbPUeoDbn3anmBZO7/4SdajuZ0zd8fEFK43hmnQTU6PjPTIOROZkppyamBBG6iVkQBfpOG3+JoA
	L3etELpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmA-0000000DlLE-3ug2;
	Thu, 10 Dec 2026 03:24:59 +0000
Received: from mail-pl1-x646.google.com ([2607:f8b0:4864:20::646])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUlz-0000000Dl8Z-1huU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:24:49 +0000
Received: by mail-pl1-x646.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso23789005ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873086; x=1797477886; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4pw/wgZOfVdit0hUqc2lLFJFbVjTPg/Pt0y2utJS6Rs=;
        b=CY63Qf95UUXYCaezcYZ1QJ9w0wEM2s58HUOtB4Z03xs/AkT+njFOF3qSL8LqdWL69S
         e0qtyJ2ErQ8bV3hMBtm2zqo8ea+tE3FpcRM1rssYFeUUVsqzKR7idZR71pfrlgeTZe4U
         RZNfa6A/LwnDkEa5FHXaeR9J/ySFfOisMfBXFHWDSCzWOM1NIDH+DWqCwkc3g961gMD/
         RVi4u1N35s1Jl7If8K9f61Mii5NH2qeQ2cDrzwNHfw/84YyqoFFy4duWnEoQP1snLz0I
         Tm0KP/zDSx7dFh6Aq/hW5/uP99DSpjaFysiIcxlgFEQRRsNCS+ZqnXhzjsRVc9O21qxm
         xVZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873086; x=1797477886;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4pw/wgZOfVdit0hUqc2lLFJFbVjTPg/Pt0y2utJS6Rs=;
        b=MwfYkV/Dgy0FNDc2xMIuiHgfimF7EMGMay1l00xYFLx+P8PizNlnmvK6gsWLIud0cy
         VMcn001zuMo0F4HBeFV03AX20lce9LEq81C2ap41qkrf7eXj3p1SBGF7h6T9hgZ5dgwf
         NYl9QmhIWBCfe9wiIAm8HxowQzDgplRcZypx+sxs0/EC9WG+Nl5A/ScCUQPhuV9GD8aX
         1bfyycGMeVPORinzoEtOKL3/WvRRSqFB7LV+Fkehf6kPHCdP02ZHX1te+9jJWrMevP/T
         r8LgnoT6mbPVGlbamI7U1o7gJ8lGOMdpV9B22dZapnzgaSxzUS2vkuYs5KxM78AYh9t9
         a4Zg==
X-Forwarded-Encrypted: i=1; AL+hErFm1+hINbAaxobVZ1NaJwOuXS1PTm8dv77SDJoSBOzOHWXZmj8ZH+l1G8FUk0YlNgOBAPqne4lJocyCPtg+V4CL@lists.infradead.org
X-Gm-Message-State: AB4q+uF3WIputTd3oBptK5tw+EpZDYc9IOcLn3m01FfZvlwFen/5DvnI
	lfALOdig40KKG/tw3GIejG+W2HDocVVPiph6IoX2enwVjLGMUskTLEwfHgJ2EWRklUewfETRjW6
	r9QPfbVw/VtR1LEQDNWynvA==
X-Received: from plma8.prod.google.com ([2002:a17:902:7d88:b0:2f0:bc7e:63f1])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:3245:b0:2f0:96e5:1850 with SMTP id d9443c01a7336-2f42c5838dcmr48873935ad.58.1796873085839;
 Wed, 09 Dec 2026 19:24:45 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:14 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-7-jthoughton@google.com>
Subject: [PATCH v5 06/18] hugetlb: Optimize bootmem folios that were not pre-HVOed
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
X-CRM114-CacheID: sfid-20261209_192447_451296_672ABE75 
X-CRM114-Status: GOOD (  19.17  )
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
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boot-time gigantic folios are expected to be pre-HVOed through the
section-based vmemmap optimization, so the bulk optimization pass for
bootmem folios was dropped.

However, arch_supports_vmemmap_remap() may not yet
return true when bootmem folios are allocated (e.g. on arm64, where
support depends on a system-wide CPU capability), while it does return
true by the time the bootmem folios are gathered. Such architectures
disable the section-based vmemmap optimization in their vmemmap
population path (see section_vmemmap_optimization_disable()), so the
folios are not pre-HVOed and would never be optimized.

Optimize such folios when gathering bootmem folios. Their tail struct
pages have all been initialized by memmap_init_compound_page(),
as they were not pre-HVOed.

hugetlb_vmemmap_optimize_folios() no longer checks whether a folio is
already optimized, as its callers used to pass only freshly allocated
folios. Pre-HVOed bootmem folios must not be optimized again, so skip
them in both passes. If no folio needs to be optimized (e.g. when all
bootmem folios were optimized through the section-based optimization),
return before flushing the TLB twice for nothing. Also check for an
empty list before calling hugetlb_vmemmap_optimizable(), as the hstate
is NULL for nodes without bootmem folios.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/hugetlb.c         |  7 +++++++
 mm/hugetlb_vmemmap.c | 24 +++++++++++++++++++++---
 2 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index a0f25fbb1a74..27e22a7fdde5 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -3442,6 +3442,13 @@ static void __init prep_and_add_bootmem_folios(struct hstate *h,
 	unsigned long flags;
 	struct folio *folio, *tmp_f;
 
+	/*
+	 * Some architectures do not support section-based vmemmap optimization,
+	 * so their bootmem folios should be optimized here with folio-based
+	 * optimization.
+	 */
+	hugetlb_vmemmap_optimize_folios(h, folio_list);
+
 	list_for_each_entry_safe(folio, tmp_f, folio_list, lru) {
 		/* Subdivide locks to achieve better parallel performance */
 		spin_lock_irqsave(&hugetlb_lock, flags);
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 440692f8cc3d..0119c530dcf9 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -587,21 +587,31 @@ void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
 {
 	struct folio *folio;
+	unsigned long nr_to_optimize = 0;
 	LIST_HEAD(vmemmap_pages);
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
 	if (!READ_ONCE(vmemmap_optimize_enabled))
 		return;
 
-	if (!hugetlb_vmemmap_optimizable(h))
+	/* @h is NULL if there are no bootmem folios on a node. */
+	if (list_empty(folio_list))
 		return;
 
-	if (list_empty(folio_list))
+	if (!hugetlb_vmemmap_optimizable(h))
 		return;
 
 	down_write(&vmemmap_remap_rwsem);
 	list_for_each_entry(folio, folio_list, lru) {
-		int ret = vmemmap_pteify_folio(folio, flags);
+		int ret;
+
+		/* Bootmem folios may already be optimized. */
+		if (folio_test_hugetlb_vmemmap_optimized(folio))
+			continue;
+
+		nr_to_optimize++;
+
+		ret = vmemmap_pteify_folio(folio, flags);
 
 		/*
 		 * Splitting the PMD requires allocating a page, thus let's fail
@@ -613,12 +623,20 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
 			break;
 	}
 
+	if (!nr_to_optimize) {
+		up_write(&vmemmap_remap_rwsem);
+		return;
+	}
+
 	flush_tlb_all();
 	downgrade_write(&vmemmap_remap_rwsem);
 
 	list_for_each_entry(folio, folio_list, lru) {
 		int ret;
 
+		if (folio_test_hugetlb_vmemmap_optimized(folio))
+			continue;
+
 		ret = __hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, flags);
 
 		/*
-- 
2.56.1.987.g2ec0ab4260-goog


