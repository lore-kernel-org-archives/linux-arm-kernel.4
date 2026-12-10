Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFE1606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ViG3rqx+;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cyU+ZOx8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CYhTLBaGQgKP71BAHoVWcAmHdOeYRKEwTzt6kFcbNsk=; b=ViG3rqx+7afpsTix05+vQx4FI6
	hxmS3kQqEbTdg2cdRRWKEwAdL+hYD9M8WRhGVnOByCC8SAUgQvTrSyp0gRZeRfE3YYqNBua9XhVKL
	5FEYvpe0MEFcYE+maxMwftroTjctSQYzsHy8IiMOpqkS2X6cKrMBDffnrQpRN2rNUwZH0EO2Qls4Y
	iqHmAyVabL7C5GKYRg00gW9QZuCPOf7hlBptAzSDqvFwgDZWeBrglisz+e/33JuyVe0MPe1Eyg5e8
	uiARQxuODmvtMVx1J7PTGkcWqprVdRkbInRWGZ/v9nZwXC2LOKm0P4NkDwwCN9o62VklEOez8XP9K
	k2fr63iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUm1-0000000DlB4-1mig;
	Thu, 10 Dec 2026 03:24:49 +0000
Received: from mail-oi1-x247.google.com ([2607:f8b0:4864:20::247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUlx-0000000Dl7d-1QZz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:24:46 +0000
Received: by mail-oi1-x247.google.com with SMTP id 5614622812f47-4a7de733fa9so1677846b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873083; x=1797477883; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CYhTLBaGQgKP71BAHoVWcAmHdOeYRKEwTzt6kFcbNsk=;
        b=cyU+ZOx82c0NDShbIhaNzafEKzxv0EQlMaFRC3uvM9TpP6S7iFjbRDpxtC5P11bwCJ
         xWcy7CQ1vK7foOtkJXd9WEfMVrn9sl3e9iN/hNThfMMPbTebVrEmCcsb+dmkDuP4dKwc
         1GhzI1cz1wfQiRgBWZF+pszplehjQNqzrQnBXRKndCTBaesoT6LmVBXGJ5AuTsTlDgJ5
         AcMPxfUauzgral1qXl3JfnpudgIKMOpq0k7Yk2qCAZ9DZJ6uyC57qTx4xYeFL6nx2HSw
         cdzdV9CShng2S/4iucvkZtNzomzks0S6MPj1zuWccRAYJ7hqgmzISr6q0Dc3r+TDJx3I
         eITg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873084; x=1797477884;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CYhTLBaGQgKP71BAHoVWcAmHdOeYRKEwTzt6kFcbNsk=;
        b=QqqK99nqj4ap22bcklUbidQOfcQA3bCC42yBrwCPDptwsfV9NxEk3T3jxcybqYUhvb
         0Gd9wzeaCx2JbstvrA4vudkV7SzQty5TjsPxfcQfRY4/VS666VUtgb1VvwKnETdMV3o7
         BbGOeW9X82Oi0rNl0NNulyT+v1KXzYlPpiPEFDc4LX/+EqSFzhRVZF5plJgC/fH8TC72
         IJJc/dJvpqrwtEdkyIJqo4EDm6/7+PqjbZipynvI0AW8msFU4fjZRQHuDaZF6LhU+Ex+
         iJGlTDUW/dCpWMfYE90HW/0YoxpkitFEAN+nGKgNspDWZBahaUWUOCV4/j4BmIvmE+pi
         AHOQ==
X-Forwarded-Encrypted: i=1; AL+hErEPAYcDxGC1kS0JjyaDtENeZTqxhubhT6z5xWt1BfILj9gok9G+DNZ6TZOa7MDuxEnz1SgzTgxARxClwYaRwNq2@lists.infradead.org
X-Gm-Message-State: AB4q+uEr4wEgseRAGtbBhIs7JqtzlkguPqheB7oIXwvxjVFNl4W3Ie3J
	U83Ym8wNQ0NCdi4lwWS0DYECFvjPh8B8kvIyEdW/cQdPvlE1ZTfWl647acxITjaTz2fRNUePwkC
	Ggv/ZKke29w90N+adSc1/Rw==
X-Received: from iock20.prod.google.com ([2002:a05:6602:8754:b0:9ea:45c1:e7a2])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1820:b0:500:5e36:3a9d with SMTP id 5614622812f47-57f93eb1f9cmr4285902b6e.30.1796873083445;
 Wed, 09 Dec 2026 19:24:43 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:13 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-6-jthoughton@google.com>
Subject: [PATCH v5 05/18] hugetlb_vmemmap: Allow architectures to dynamically
 disallow HVO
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
X-CRM114-CacheID: sfid-20261209_192445_392523_624A5833 
X-CRM114-Status: GOOD (  17.22  )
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

For arm64, only some platforms support HVO. Add an arch hook,
arch_supports_vmemmap_remap(), to prevent HVO from taking effect if the
architecture lacks support. The hook is not HugeTLB-specific, so it can
also be used by other users of in-place vmemmap remapping (e.g. FS-DAX).

Check it in hugetlb_vmemmap_optimizable(), so that hstates are not
treated as optimizable (e.g. by the HugeTLB allocation and freeing paths,
or when registering the HVO sysctl) when the architecture does not
support HVO. Also check it in hugetlb_vmemmap_optimize_folio(), which
does not check the hstate.

It may be the case that arch_supports_vmemmap_remap() returns false at
first but eventually returns true. This is the case on arm64, where
support depends on a system-wide CPU capability that is not yet known
when bootmem hugepages are allocated. Such architectures cannot pre-HVO
bootmem hugepages, so they must disable the section-based vmemmap
optimization in their vmemmap population path with
section_vmemmap_optimization_disable(). Their bootmem hugepages are then
optimized when they are gathered instead.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 include/linux/pgtable.h | 16 ++++++++++++++++
 mm/hugetlb_vmemmap.c    |  3 +++
 mm/hugetlb_vmemmap.h    |  3 +++
 3 files changed, 22 insertions(+)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index d785dcd06a89..4ecb3c358c98 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -485,6 +485,22 @@ static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
 }
 #endif
 
+#ifndef arch_supports_vmemmap_remap
+/*
+ * arch_supports_vmemmap_remap - Whether in-use vmemmap mappings may be remapped.
+ *
+ * Vmemmap optimizations, such as the HugeTLB vmemmap optimization (HVO),
+ * remap vmemmap page table entries while they are in use. Architectures that
+ * can only do this under certain runtime conditions may override
+ * this hook. It may return false early during boot and true later. Once
+ * it becomes true, it must not start returning false.
+ */
+static inline bool arch_supports_vmemmap_remap(void)
+{
+	return IS_ENABLED(CONFIG_VMEMMAP_OPTIMIZATION);
+}
+#endif
+
 #ifndef __HAVE_ARCH_PTEP_SET_ACCESS_FLAGS
 extern int ptep_set_access_flags(struct vm_area_struct *vma,
 				 unsigned long address, pte_t *ptep,
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index a4fe5e835333..440692f8cc3d 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -576,6 +576,9 @@ void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 	if (!READ_ONCE(vmemmap_optimize_enabled))
 		return;
 
+	if (!arch_supports_vmemmap_remap())
+		return;
+
 	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	__hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, 0);
 	free_vmemmap_page_list(&vmemmap_pages);
diff --git a/mm/hugetlb_vmemmap.h b/mm/hugetlb_vmemmap.h
index c75faf3e5510..09d69da7aba7 100644
--- a/mm/hugetlb_vmemmap.h
+++ b/mm/hugetlb_vmemmap.h
@@ -74,6 +74,9 @@ static inline bool hugetlb_vmemmap_optimizable(const struct hstate *h)
 	if (!IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP))
 		return false;
 
+	if (!arch_supports_vmemmap_remap())
+		return false;
+
 	return vmemmap_optimizable_order(huge_page_order(h));
 }
 #endif /* _LINUX_HUGETLB_VMEMMAP_H */
-- 
2.56.1.987.g2ec0ab4260-goog


