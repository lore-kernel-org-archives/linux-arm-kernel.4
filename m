Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D343606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Or9dyJz7;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EqONvxTO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t5Q0BYJIGi61instXsndvG0gAzNTkIedTxyYJI5pJ/g=; b=Or9dyJz7I7PcSD4biaSNjGknw0
	aWhHWL7B+a2FnQX+RHmXVSl2AdKe1VlkFPHnIm6jvxtndk4KEBqtAIzTBz/SO9W+j2UV5+b97jTgo
	laHcQF2LAnS8EfKQhTjb0V1mcL2dx/cQo26mjiluOszwRTYtHVjClrIrQH6gvNT7Ae5nX1uDok4BY
	xZ+34kqGyWM+6r0ZgHo5+wXNqXzrw/pPn3KuLc2P7XrfHP4dlzckgi/pxCXavBxZvpOHztbnFZnpZ
	YlKuYZbHiCHBcoB5QDcPclspzEuscPuD8sqF7afXAEK6q+QDXFOUdhgoMjOtcLWaYO5tEXjgf5IsU
	LngMMP3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUm1-0000000DlAh-17Fe;
	Thu, 10 Dec 2026 03:24:49 +0000
Received: from mail-pg1-x547.google.com ([2607:f8b0:4864:20::547])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUlv-0000000Dl5a-1L9e
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:24:44 +0000
Received: by mail-pg1-x547.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so1001838a12.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873082; x=1797477882; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t5Q0BYJIGi61instXsndvG0gAzNTkIedTxyYJI5pJ/g=;
        b=EqONvxTOpSB1hzm2LoP9TDeaN1LTE5zudEoVrrppJCxNa5hv+0wbJ9NnICwQvoxaKg
         NkAuLBc1YrU9AON3jBdDOAwjeWrq7ooaUGBHbXrgUp3nmHTckGC4Y805gizeCU36yJks
         A125mvY0TtITy2UEmr5eNd5+7zlcB9ZVr8Iypt5R7AXauDdRqn3hW1qRyjJgyM3AWkD7
         a/Hb4TeLbKDjBn7O6riThAI9Uk+DLZEkr2moLuFDp0z1Z9Nd3S9Znh8Zj0Cg7983ySnh
         6eq9XFTObRE0b836Rgp22quVlPkKsIGpzl033aux1HpxcZgO2kK5r6Tbm+O07lAjALPH
         8ImQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873082; x=1797477882;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t5Q0BYJIGi61instXsndvG0gAzNTkIedTxyYJI5pJ/g=;
        b=BE7+h1+p2XjyFX34M/bDcv5TbaRdFv8Zc79p/9INfzjnyQCoGMpzrfcYTNBUljzKIN
         xn+NPOWVkHpuPXX1o6lfFrfhZL9Af/ghEKhALT8K6JzA0O3uhhlK+SnbJj4na9QXktIG
         CssmlYuy6xDFfVPhdoIpC4VVzlRaVxrNCMjZluqV/xQOGucqGsc402wW3vyXCMTk2S/A
         799PSiIPVQP0jKpBBDvyYXbHHW1fqTE9lB5E9AOY+NQSZ2SIkb+m/kG8K3GkKwVevxnT
         c/Xw23GOs89QpvrDSjOWaylr3KstwV9ErtWnk1dTPZg0IaNkDic1ecZgtb9rocZd8s0p
         wC0g==
X-Forwarded-Encrypted: i=1; AL+hErH9zWqbfrWKJ7WfP6YyoKHk1HmlL/6CJpIvtm14i/A/KghIQCVv1IUdQEqk4TebgUWXotPQoa3wW4sggJzV/v43@lists.infradead.org
X-Gm-Message-State: APuU4Z9yWp5SiMFKoJ+RopT5IkMebYDHU8d6apUcUmoTlDi+TbkhelMm
	G6uv/dHPBEvwfkDce/0v//0srMVzQd0pfH0OpnGP4lVZ6GTJO6Xn7Mxr6rAibmiRA5C+3CFeSzP
	YiPPj6KrCAU+eUCtIjcC4gw==
X-Received: from pgbx13-n1.prod.google.com ([2002:a05:6a02:63cd:10b0:ce1:50cd:1de2])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:3d8c:b0:3e2:8f4:ce69 with SMTP id adf61e73a8af0-41c56ca502bmr4404234637.5.1796873081703;
 Wed, 09 Dec 2026 19:24:41 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:12 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-5-jthoughton@google.com>
Subject: [PATCH v5 04/18] hugetlb_vmemmap: Use vmemmap_update_pte to update
 in-use PTEs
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
X-CRM114-CacheID: sfid-20261209_192443_365773_5DA5BE0F 
X-CRM114-Status: GOOD (  23.25  )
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

set_pte_at() cannot be used to replace in-use vmemmap PTEs on arm64, so
replace it with a more specific routine, vmemmap_update_pte().

vmemmap_update_pte() is used for modifying page table entries such
that there is a guarantee that no fault will be taken.

The generic implementation still uses set_pte_at(). Architectures that
cannot safely update in-use vmemmap PTEs with it must override
vmemmap_update_pte().

Signed-off-by: James Houghton <jthoughton@google.com>
---
 include/linux/pgtable.h | 27 +++++++++++++++++++++++++++
 mm/hugetlb_vmemmap.c    | 32 +++++++++++++++++++++++++++-----
 2 files changed, 54 insertions(+), 5 deletions(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index bc1353f03b08..d785dcd06a89 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -458,6 +458,33 @@ static inline void set_ptes(struct mm_struct *mm, unsigned long addr,
 #endif
 #define set_pte_at(mm, addr, ptep, pte) set_ptes(mm, addr, ptep, pte, 1)
 
+#ifndef vmemmap_update_pte
+/*
+ * vmemmap_update_pte - Remap PTEs used by the vmemmap.
+ * @addr: Base address of the remapped PTE.
+ * @ptep: Page table pointer to be overwritten.
+ * @pte: Page table entry to write.
+ *
+ * This function is only to be used to update PTEs that map the vmemmap. The
+ * only valid transitions supported by this function are: leaf-level
+ * (PAGE_SIZE), valid-to-valid. The pfn and prot bits may be changed.
+ *
+ * Implementations of this function must ensure that, while the update is taking
+ * place, CPUs will not fault on the remapped virtual address. Architectures on
+ * which set_pte_at() does not guarantee this must override this function.
+ * Callers flush the TLB after the update.
+ *
+ * Return: 0 on success, or a negative error code if the PTE could not be
+ * updated, in which case it must be left unchanged.
+ */
+static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
+				     pte_t pte)
+{
+	set_pte_at(&init_mm, addr, ptep, pte);
+	return 0;
+}
+#endif
+
 #ifndef __HAVE_ARCH_PTEP_SET_ACCESS_FLAGS
 extern int ptep_set_access_flags(struct vm_area_struct *vma,
 				 unsigned long address, pte_t *ptep,
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index ca36602cf131..a4fe5e835333 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -221,15 +221,19 @@ static int alloc_vmemmap_page_list(struct list_head *head,
 	return -ENOMEM;
 }
 
+/*
+ * Copy @src into the first page on @vmemmap_pages and return it. The page is
+ * left on the list; the caller must remove it only once it has successfully
+ * been installed in the vmemmap.
+ */
 static struct page *vmemmap_dup_page_from_list(const struct page *src,
 		struct list_head *vmemmap_pages)
 {
 	struct page *dst = list_first_entry(vmemmap_pages, struct page, lru);
 
-	list_del(&dst->lru);
 	copy_page(page_address(dst), page_address(src));
 
-	/* Ensure updates to @dst page are visible before set_pte_at(). */
+	/* Ensure updates to @dst page are visible before vmemmap_update_pte(). */
 	smp_wmb();
 
 	return dst;
@@ -251,6 +255,8 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
 	const struct page *page = (const struct page *)addr;
 	const struct folio *folio = page_folio(page);
 	struct page *src = pte_page(ptep_get(pte)), *dst;
+	bool dup = false;
+	int ret;
 
 	if (likely(vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio)))) {
 		dst = folio_vmemmap_shared_tail_page(folio);
@@ -258,16 +264,27 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
 			return -ENOMEM;
 	} else {
 		dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
+		dup = true;
 	}
 
-	list_add(&src->lru, walk->vmemmap_pages);
 	/*
 	 * Map the shared tail page writable intentionally. A lockless get that
 	 * read a non-zero refcount before the remap can still do its cmpxchg
 	 * after it. The refcount is zero, so the cmpxchg fails and leaves the
 	 * page unchanged.
 	 */
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+	ret = vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
+	if (ret)
+		return ret;
+
+	/*
+	 * We successfully overwrote the vmemmap PTE, so the page that was just
+	 * unmapped can be freed, and if we mapped a duplicated page, remove it
+	 * from the list so that it doesn't get freed later.
+	 */
+	if (dup)
+		list_del(&dst->lru);
+	list_add(&src->lru, walk->vmemmap_pages);
 
 	return 0;
 }
@@ -278,6 +295,7 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 	const struct page *page = (const struct page *)addr;
 	const struct folio *folio = page_folio(page);
 	struct page *src = pte_page(ptep_get(pte)), *dst, *tail;
+	int ret;
 
 	if (unlikely(!vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio))))
 		return 0;
@@ -294,7 +312,11 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 		return 0;
 
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+	ret = vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
+	if (ret)
+		return ret;
+
+	list_del(&dst->lru);
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog


