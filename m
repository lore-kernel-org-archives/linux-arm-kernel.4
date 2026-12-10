Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E9F60A2612
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BJzmgFOv;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e2XkywID
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lDBygUADfUf60vWtd1+bFdPtdNUug2JjH8v+N+TNBgA=; b=BJzmgFOv6yMPWZSF8Ars671uwt
	708zChudI/Q3ADD1UeSh7oyyTEA0qvpkNaZzCwOTfgNsaN33BBbl1Qv6vp+OrlfB/n2NVrnRHXK4h
	EcxKwbZ8KBrMQxgyscgUzYee3BOwC+rMqm/7oZVUlDknL8VGQj1lCd59OMA1P0P5E5AWrH3gL6PxV
	lr2ejX+tLoYkXcTXWyvEItlUK2pdz1SMGPMaDUBIkUWWxXKPVnmc0YMuvDzO0JlDivd1heeNvmyzV
	cKpgS11hND0tMoqrBMC2/ECBalgSO/Py2g1IbIm5lE+kMe/rKA1IZThNF2Cg5KKTbsaMegn2dFSni
	/eBN7xZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUm1-0000000DlAL-0ZVm;
	Thu, 10 Dec 2026 03:24:49 +0000
Received: from mail-oi1-x246.google.com ([2607:f8b0:4864:20::246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUls-0000000Dl3N-1xQM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:24:41 +0000
Received: by mail-oi1-x246.google.com with SMTP id 5614622812f47-574ae6cc614so672690b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873079; x=1797477879; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lDBygUADfUf60vWtd1+bFdPtdNUug2JjH8v+N+TNBgA=;
        b=e2XkywID/eVJTU8UxEk+APryKMtklTEOsNxXZxw8vHy+OQRMGVy0jaMk3xoK689UCu
         hC16kZ/Hqv7LlMqmLQ/yGrKR9tK0FyEnAyErqDGeTqCyeG3Tn0TN+2NLougDEUlB7xNb
         wk+vFX7ULoqT4wNgtc8CUANRC9l3XUGFNzvI9/FwXKb0bNRXynOCH1PfeGeYor3Bx/8n
         mgJWQSoLByhcEigz+UUxFJfb0E6AI8isD5r4FNTB4AWjStFDoKFNfjujFeJcNJGUNOR/
         NoI2n4pBiWSdil+nqQrH+16UWPbxMM+Fvwm3aNBNAP8M5vLxRSEmZ5IxSaXDajgwUsmi
         9T3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873079; x=1797477879;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lDBygUADfUf60vWtd1+bFdPtdNUug2JjH8v+N+TNBgA=;
        b=TQqdZQ7Zl3zMMbbP7S3ewjVWYkUsTQVERDc5mENpN61B8ruGdVygM3XI+6ripiIl27
         z23o+HfjSRaVUF6bitZvmkJyGUaLB7M/jsFmjBEB4nvgXTT6gHg1VfNOop2VpQTqPICB
         dsUvRhSA/4IQ7z0IWSIvTeOl1V8PDuumPnWH9u5OpD5JJc1v677hAtKmwbCI1fXR3GSq
         FMPDOzoiFfrDryjwkuncmoNOcNuG5p8h1+Cdu/yJLkmS3UlfjDPDbRrFbsqgcDLPJi2Y
         dR45zFXclfcrzvNetZ0Csv3mM4ompAhBqkQzDiecHw/m2lobbvlNN8wWfQr/eqUiFtoW
         tnnQ==
X-Forwarded-Encrypted: i=1; AL+hErHp2aCbAe2KwWrGuE/NhWnpnrkguMODK4DmeGhWPfbnxNV+/4orr6IuB0CXajIozDhY5v7ezLbTJVOozJwLP8Te@lists.infradead.org
X-Gm-Message-State: APuU4Z8yKTpzn4j6Rpt7SI68DE7z1diVsEuiMct2mq8r4MxONZwQDFWG
	KLplxn26zKxc6xy16ct5Dj2AdnCcctd2YbZohakRrqtODOX3TM5I27BObVpCA/sv6jvjCEIrVue
	pN6F+iuzxanNHVY99FUhpUw==
X-Received: from jabjt8.prod.google.com ([2002:a05:6638:a088:b0:621:aeff:7855])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3187:b0:4fb:b543:dc3c with SMTP id 5614622812f47-57faabf896cmr1290219b6e.5.1796873078752;
 Wed, 09 Dec 2026 19:24:38 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:11 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-4-jthoughton@google.com>
Subject: [PATCH v5 03/18] hugetlb_vmemmap: Leave pages partially HVOed upon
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
X-CRM114-CacheID: sfid-20261209_192440_542870_21C474CF 
X-CRM114-Status: GOOD (  20.34  )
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
 mm/hugetlb_vmemmap.c | 46 ++++++++++++++++++++++++++++++++++++++------
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 15c87c001f40..ca36602cf131 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -95,6 +95,9 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 	return 0;
 }
 
+static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
+			       struct vmemmap_remap_walk *walk);
+
 static int vmemmap_pmd_entry(pmd_t *pmd, unsigned long addr,
 			     unsigned long next, struct mm_walk *walk)
 {
@@ -133,6 +136,15 @@ static int vmemmap_pmd_entry(pmd_t *pmd, unsigned long addr,
 	if (!head || ret)
 		return ret;
 
+	/*
+	 * A leaf PMD cannot map the shared tail page, so there is nothing to
+	 * restore. This happens if a folio is only partially optimized.
+	 */
+	if (vmemmap_walk->remap_pte == vmemmap_restore_pte) {
+		walk->action = ACTION_CONTINUE;
+		return 0;
+	}
+
 	return vmemmap_split_pmd(pmd, head, addr & PMD_MASK, vmemmap_walk);
 }
 
@@ -265,12 +277,22 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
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
 
@@ -316,6 +338,7 @@ static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
 	return vmemmap_remap_range(start, end, &walk);
 }
 
+#define VMEMMAP_REMAP_INCOMPLETE 1
 /**
  * vmemmap_optimize_folio - optimize the vmemmap backing of a folio
  * @folio:	folio whose vmemmap pages should be optimized.
@@ -331,7 +354,8 @@ static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
  * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
  * the lock must remain held until the final TLB flush.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, VMEMMAP_REMAP_INCOMPLETE if the folio is incompletely
+ *         optimized, negative error code otherwise.
  */
 static int vmemmap_optimize_folio(const struct folio *folio,
 		struct list_head *vmemmap_pages, unsigned long flags)
@@ -368,7 +392,8 @@ static int vmemmap_optimize_folio(const struct folio *folio,
 		return ret;
 
 	end = start + walk.nr_walked * PAGE_SIZE;
-	vmemmap_restore_range(start, end, vmemmap_pages, 0);
+	if (vmemmap_restore_range(start, end, vmemmap_pages, 0))
+		return VMEMMAP_REMAP_INCOMPLETE;
 
 	return ret;
 }
@@ -398,7 +423,12 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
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
@@ -498,7 +528,11 @@ static int __hugetlb_vmemmap_optimize_folio(struct folio *folio,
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
2.56.1.987.g2ec0ab4260-goog


