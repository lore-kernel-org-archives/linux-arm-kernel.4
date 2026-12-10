Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C903606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KTe1nhYS;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RQLNxDbD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/XFgX6MkbZoRAELA0WK03GKONdTWUyD+jjwf7Wr+djc=; b=KTe1nhYS95yqRRxiTnkF75nxCF
	clTte+yb/nam9UqjeE5CskFjdU8u7U8NH+bcgBbEKQkXI5IMV0O9zVQEWrNkg9+jRQVrSaqKI+PbA
	zaiXA2hPKxrqV/BcjJpTU1Msp/1NSeYfHJsQMovI92iTfKp3x0De2uNwv+WWMDqzCvtVLQ8qLhA2S
	1/3OxDB1OT56CcFHMt/PyrH6ygY8EoX01cK8iYdTt16PEfMvOtixIvRmd9hAIuq3Q2Z6cyf9hVA6z
	tal1oZ8liXWZiRa5ls+MRl5h6905YzcCCuwE23J7Fm2gKcJT4DXaWZbHTZ3CiS+90tmmosjolDFTK
	t/gV2tMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmb-0000000DluU-2qS5;
	Thu, 10 Dec 2026 03:25:25 +0000
Received: from mail-pj1-x1045.google.com ([2607:f8b0:4864:20::1045])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmD-0000000DlOU-2whl
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:25:04 +0000
Received: by mail-pj1-x1045.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso532410a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873100; x=1797477900; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/XFgX6MkbZoRAELA0WK03GKONdTWUyD+jjwf7Wr+djc=;
        b=RQLNxDbDsltEG7Rd7R5yfevXJQS9TuDOuThooYudJgXvgMT6H1ZwZfqtKk4/zYZUmB
         ac9pMedJiPgnnkD02BQiD1hXBqhuEGQE+EndDg7Dn2mFSh5nq0cVpBXZP1A3oHX+Ugd9
         sR6CHz5EwKPNw+f6tqrHDoTnzWYpMH1XqSr9r0P3UkGIVlFwW8py9rTI9YiW/xQR78mS
         uafsWf2NLATs8/XBwTEMBWzt+p+yoJjZFOG3S0gdzlHW9EieGck6y+nYqk0obG88Wie9
         1hTejZ5QrvXkTUdSbVS4c123sS94RvwLKKfeh7C5GDPPnBylY6CEgOqkLsFObGzp9qkc
         NVnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873100; x=1797477900;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/XFgX6MkbZoRAELA0WK03GKONdTWUyD+jjwf7Wr+djc=;
        b=C/6FZ4cQFyh5guhmJyeAnqzx3qX9j+VJblwWLwPFKkm2zqvG16wfWkN2i36mVOm/0h
         g0imq5TGkD01I2IWjumACdvHOQ8V0t6eAoVqEQWrSy18KtQRZUwoCECrEXmOyweZkGhu
         6z57/aHUKS23oTwbnxSbLpNfhLP6hvQPcoBkxupPBXC0kBHBiHGu6Jmva/VXdBy2sO45
         9+uLFSqW5WAu6jcbacjeVIaTW0xelZqF96H2KFUPFsXj5bgbFdTdNc4MMbTB6ZsDz9Pe
         8dvLKxHuHAVsTvjNCqpPzNDURDVXvXs/woZyau01tU/fAKmr+bzcHcoRTpyUGiggQ03Q
         DOXQ==
X-Forwarded-Encrypted: i=1; AL+hErEwiqCrhy/8iZKxst6GwlMwLrjHDEQoI9OIrUZZEj++67BIDnNVFO5WPDrHbj3hUV5WrnU3JrOjs4p0yheQy9pr@lists.infradead.org
X-Gm-Message-State: AB4q+uEntesq/ajAhtPucT5CkOT4iU8+EkgdzxUayieawEMjRjCRcqIb
	D1np8LcKsuoeFL0xGgCN7ZeE8P2c6VmW2UQhT0ItPszNzQxr135W+OxmVzbExBn72Jy5dQ2GVqn
	nkxVRBSBM3gWl2IXaTOllcQ==
X-Received: from pjbpm14.prod.google.com ([2002:a17:90b:3c4e:b0:3b4:2165:2e77])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4fca:b0:3b0:a1c6:95ae with SMTP id 98e67ed59e1d1-3b89cffaf09mr799522a91.31.1796873099985;
 Wed, 09 Dec 2026 19:24:59 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:22 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-15-jthoughton@google.com>
Subject: [RFC PATCH v5 14/18] hugetlb_vmemmap: Use vmemmap_update_pmd for
 replacing in-use PMDs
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
X-CRM114-CacheID: sfid-20261209_192501_819207_4DEB0CB9 
X-CRM114-Status: GOOD (  20.38  )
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

This routine is to be used for updating in-use, leaf-level PMDs in the
vmemmap without introducing a window where vmemmap accesses might fault.

Because vmemmap_update_pmd() can fail, the split_page() call needs
to be moved to after the PMD update. Because both split_page() and the
PMD update are done under the page table lock, this rearrangement is
safe.

Only leaf-level PMD to non-leaf PMD (mapping the same physical pages) is
the only transition that needs to be supported.

Collapsing a non-leaf PMD to a leaf-level PMD is not used by HVO, so
vmemmap_update_pmd() need not support it.

This patch allows arm64's implementation to replaced with one that does
not require BBML3.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/pgalloc.h |  9 +++++++++
 include/linux/pgalloc.h          | 27 +++++++++++++++++++++++++++
 mm/hugetlb_vmemmap.c             | 21 ++++++++++++++-------
 3 files changed, 50 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/include/asm/pgalloc.h b/arch/arm64/include/asm/pgalloc.h
index 1b4509d3382c..421e07545cfd 100644
--- a/arch/arm64/include/asm/pgalloc.h
+++ b/arch/arm64/include/asm/pgalloc.h
@@ -121,4 +121,13 @@ pmd_populate(struct mm_struct *mm, pmd_t *pmdp, pgtable_t ptep)
 		       PMD_TYPE_TABLE | PMD_TABLE_AF | PMD_TABLE_PXN);
 }
 
+#define vmemmap_update_pmd vmemmap_update_pmd
+static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
+				     pte_t *pgtable)
+{
+	/* BBLM3 is required. Its presence has been checked. */
+	pmd_populate_kernel(&init_mm, pmdp, pgtable);
+	return 0;
+}
+
 #endif
diff --git a/include/linux/pgalloc.h b/include/linux/pgalloc.h
index 9174fa59bbc5..eb71141af306 100644
--- a/include/linux/pgalloc.h
+++ b/include/linux/pgalloc.h
@@ -26,4 +26,31 @@
 			arch_sync_kernel_mappings(addr, addr);		\
 	} while (0)
 
+#if defined(CONFIG_MMU) && !defined(vmemmap_update_pmd)
+/*
+ * vmemmap_update_pmd - Populate a PMD that is in use by the vmemmap.
+ * @addr: Base address of the remapped PMD.
+ * @pmdp: Page table pointer to be overwritten.
+ * @pgtable: Pointer to the page table that the new PMD will point to.
+ *
+ * This function is only to be used to update PMDs that map the vmemmap to
+ * point to a page of already-populated PTEs that map the same pages.
+ *
+ * Implementations of this function must ensure that, while the update is taking
+ * place, CPUs will not fault on the remapped virtual address range.
+ * Architectures on which pmd_populate_kernel() does not guarantee this must
+ * override this function. It is called with init_mm.page_table_lock held,
+ * so it must not sleep.
+ *
+ * Return: 0 on success, or a negative error code if the PMD could not be
+ * updated, in which case it must be left unchanged.
+ */
+static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
+				     pte_t *pgtable)
+{
+	pmd_populate_kernel(&init_mm, pmdp, pgtable);
+	return 0;
+}
+#endif
+
 #endif /* _LINUX_PGALLOC_H */
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 5033dc23cada..9d91d1717a87 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -82,6 +82,7 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 			     struct vmemmap_remap_walk *walk)
 {
 	pmd_t __pmd;
+	int ret;
 	int i;
 	unsigned long addr = start;
 	pte_t *pgtable;
@@ -101,8 +102,15 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 		set_pte_at(&init_mm, addr, pte, entry);
 	}
 
+	ret = 0;
 	spin_lock(&init_mm.page_table_lock);
 	if (likely(pmd_leaf(*pmd))) {
+		/* Make pte visible before pmd. See comment in pmd_install(). */
+		smp_wmb();
+		ret = vmemmap_update_pmd(start, pmd, pgtable);
+		if (ret)
+			goto free;
+
 		/*
 		 * Higher order allocations from buddy allocator must be able to
 		 * be treated as independent small pages (as they can be freed
@@ -111,9 +119,6 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 		if (!PageReserved(head))
 			split_page(head, get_order(PMD_SIZE));
 
-		/* Make pte visible before pmd. See comment in pmd_install(). */
-		smp_wmb();
-		pmd_populate_kernel(&init_mm, pmd, pgtable);
 		/*
 		 * Modern MMUs allow overlapping TLB entries with different mapping
 		 * granularities only if they map the same physical address. So
@@ -121,12 +126,14 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 		 */
 		if (walk->remap_pte || !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
 			flush_tlb_kernel_range(start, start + PMD_SIZE);
-	} else {
-		pte_free_kernel(&init_mm, pgtable);
+		goto out;
 	}
-	spin_unlock(&init_mm.page_table_lock);
 
-	return 0;
+free:
+	pte_free_kernel(&init_mm, pgtable);
+out:
+	spin_unlock(&init_mm.page_table_lock);
+	return ret;
 }
 
 static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
-- 
2.56.1.987.g2ec0ab4260-goog


