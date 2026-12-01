Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D760F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=36Wc5rqc;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mbqBhbcD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gj+jozYrTzzF5qs/vUxwXgYeGkeqmEb0VemseM0j9zA=; b=36Wc5rqcZEOgLu0z+3ysV+t5Z1
	ZdBpHtUffKOSYZd7Y/VAejX19WX0AwMU5xpkRHvXXs3QFDqVMUq/c6hDqFD+wIDk32aMd4LXVOFbq
	gU1H3oJuUnWzxOSuu9pukL0DbiNy+UCsWP43ntU981jykySjiM6hiOBGs2chI95BHpx+Mb8DHr5WG
	huDr3Ce6PT5BuBjQA32JCI49fKFNbp7QpCsB+WGoYkgPakIx+VWvEjiCzQlCI0lJerIxUI3Jx3bkR
	yPv5YOnXBMOioYr+4KCa3EfQRE63lSCsG3mNzi7rL0i8KF8J7bKpnpm9gi9PW77YMgwuYsZAWnPkg
	gAvZTP1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPSr-00000008U7C-2Lj0;
	Tue, 01 Dec 2026 15:08:17 +0000
Received: from mail-pg1-x545.google.com ([2607:f8b0:4864:20::545])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPSn-00000008U1x-0fze
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:08:15 +0000
Received: by mail-pg1-x545.google.com with SMTP id 41be03b00d2f7-cd66551e02cso11139736a12.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137691; x=1796742491; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gj+jozYrTzzF5qs/vUxwXgYeGkeqmEb0VemseM0j9zA=;
        b=mbqBhbcDNtnsaXxeEdT8VJ/FHDiqQAWZg6LNwCNgbNqUO3oaJSpj999EwbAhI9nSrJ
         qP/m1oodtetPFWBU9ub/vWkz79QZ5s6n0DeprNlQeSpNgF+9x4m5zaqABBQ9/hN9l3jq
         5jZpE++hB5kUIZXM1XpTz9zhqQRRpIA7yeOgpyANeYwE26XF5JAhsZNhavDFdJylCgnJ
         qIAykX/cLh5VJpHGcZgL9/NGYSPaY6fdCCNR8o+PIATkLACAGF9ia4BJQL/lpyBhM+Gw
         S7tcvJgH8YR2ucVvemNLgV0s6JEfL2NhaI/Clp6MBjK28dgvfU/HDYIXLyu5mcgWtH0H
         iINg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137691; x=1796742491;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gj+jozYrTzzF5qs/vUxwXgYeGkeqmEb0VemseM0j9zA=;
        b=U4Gl5rvDYEC7Hue1q0eTEEDkFbysiWoxZvUhRJ7cMjIMs4vXXHEcTpSaumBbLuw2Es
         63gFaeU+y7ZdhWjwa/KfaowbAfQ1/7zYdpSCsJ5le9U6xrDTTSsf4GtKdOesBOe+6eKy
         Tdu0TYNVbMOO5m6jKXjvRQwgQUNjmd4c1if3/qH6Rr23KDkHuFsYLQSMC3KyeRuvKiGj
         kvxenGZQjA1OWGpfQfGvR23ZKSBqnoxu6DYd4HnFNxYkYhrruOtmuwksIIEQGe9SiHyK
         6JM3vRtwjqQoF5Ju0kxJZgOjfzw9qywVHdDze+Sl6Bu269KGoRBwvZL1UkhaJvKso3E1
         qbdQ==
X-Forwarded-Encrypted: i=1; AL+hErG0gMepf76G+SbMxJMl1EowLGs9bL+hhVFO/0aLOgY2uuT8JwkJ3VtgsvntvDmgRwXGCZzV24b284NvsBP/y4vl@lists.infradead.org
X-Gm-Message-State: APuU4Z8A4Tps6jp/6Kg1p5XrU007u/mWerJKC8BWAOxo7FF3jb+YtQv5
	1hS83x1YzrktKxd/+lh2dJ8MRKretu5xReOAQJpJnCu0It3kaTwbvcTd7H46NJRBKAxRzvT6R5n
	LaTYMKrDwPeWIiQLXv5I6pQ==
X-Received: from pgak15.prod.google.com ([2002:a05:6a02:674f:b0:cc7:9d5b:c2ac])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:8210:b0:3e2:6b5a:fea3 with SMTP id adf61e73a8af0-4014d456becmr42486957637.71.1796137690665;
 Tue, 01 Dec 2026 07:08:10 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:45 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-4-jthoughton@google.com>
Subject: [PATCH v4 03/18] hugetlb_vmemmap: Leave pages partially HVOed upon
 restore failure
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
X-CRM114-CacheID: sfid-20261201_070813_208715_F61D73F5 
X-CRM114-Status: GOOD (  19.88  )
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

When vmemmap_optimize_folio() fails partway through, it rolls back the
PTEs it has already remapped with vmemmap_restore_range(). Right now it
is assumed that this rollback will not fail; that is, if we fail to fully
optimize a folio, it is assumed that restoring the folio's vmemmap is
guaranteed to succeed.

Although vmemmap restoration may never fail in practice, properly handle
such failure cases now. This will leave folios in a partially HVOed
state. In a follow-up patch, failure certainly becomes possible.

In the event we end up with partially-HVOed folios, make sure to:
  1. Leave the HVO page flag in place. vmemmap_optimize_folio() now
     returns VMEMMAP_REMAP_INCOMPLETE in this case.
  2. Free any replacement vmemmap pages that vmemmap_restore_folio()
     did not consume.

Because a folio may now be only partially optimized, vmemmap_restore_pte()
only restores PTEs that still map the shared tail page (as returned by
folio_vmemmap_shared_tail_page()), instead of warning about PTEs that
map anything else.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/hugetlb_vmemmap.c | 34 ++++++++++++++++++++++++++++------
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index a4727558cc57..deafbe9b8141 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -276,12 +276,22 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 {
 	const struct page *page = (const struct page *)addr;
 	const struct folio *folio = page_folio(page);
-	struct page *src = pte_page(ptep_get(pte)), *dst;
+	struct page *src = pte_page(ptep_get(pte)), *dst, *tail;
 
 	if (unlikely(!vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio))))
 		return 0;
 
-	VM_WARN_ON_ONCE(folio_vmemmap_shared_tail_page(folio) != src);
+	tail = folio_vmemmap_shared_tail_page(folio);
+	if (WARN_ON_ONCE(!tail))
+		return -EINVAL;
+
+	/*
+	 * The folio may be only partially optimized, so restore only PTEs
+	 * currently pointing at the shared tail page.
+	 */
+	if (src != tail)
+		return 0;
+
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
 	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
 
@@ -327,6 +337,7 @@ static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
 	return vmemmap_remap_range(start, end, &walk);
 }
 
+#define VMEMMAP_REMAP_INCOMPLETE 1
 /**
  * vmemmap_optimize_folio - optimize the vmemmap backing of a folio
  * @folio:	folio whose vmemmap pages should be optimized.
@@ -342,7 +353,8 @@ static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
  * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
  * the lock must remain held until the final TLB flush.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, VMEMMAP_REMAP_INCOMPLETE if the folio is incompletely
+ *         optimized, negative error code otherwise.
  */
 static int vmemmap_optimize_folio(const struct folio *folio,
 		struct list_head *vmemmap_pages, unsigned long flags)
@@ -374,7 +386,8 @@ static int vmemmap_optimize_folio(const struct folio *folio,
 		return ret;
 
 	end = start + walk.nr_walked * PAGE_SIZE;
-	vmemmap_restore_range(start, end, vmemmap_pages, 0);
+	if (vmemmap_restore_range(start, end, vmemmap_pages, 0))
+		return VMEMMAP_REMAP_INCOMPLETE;
 
 	return ret;
 }
@@ -404,7 +417,12 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 		return ret;
 
 	guard(rwsem_read)(&vmemmap_remap_rwsem);
-	return vmemmap_restore_range(start, end, &vmemmap_pages, flags);
+	ret = vmemmap_restore_range(start, end, &vmemmap_pages, flags);
+
+	/* Not all pages may have been consumed */
+	free_vmemmap_page_list(&vmemmap_pages);
+
+	return ret;
 }
 
 static bool vmemmap_optimize_enabled = IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON);
@@ -528,7 +546,11 @@ static int __hugetlb_vmemmap_optimize_folio(const struct hstate *h,
 	 */
 	folio_set_hugetlb_vmemmap_optimized(folio);
 	ret = vmemmap_optimize_folio(folio, vmemmap_pages, flags);
-	if (ret)
+	/*
+	 * If ret == VMEMMAP_REMAP_INCOMPLETE, the folio might be partially
+	 * HVOed. Leave the HVO page folio flag in place.
+	 */
+	if (ret < 0)
 		folio_clear_hugetlb_vmemmap_optimized(folio);
 
 	return ret;
-- 
2.56.1.839.g22a8290db9-goog


