Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BA3606A681
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y1aeZm9T;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SyKcrdtO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fIchP7ZfsTnddJN9uux837PmSW4eY6d+IhnIntbXRX8=; b=y1aeZm9Tffp+/+s2ZKVv+Eg4lC
	Y2P888WTr+fGYwb+LdncTCckEkDDDYpD4cr57AUtltS/ze7l5UCNiUkRsIntLoXm17iYZxwMM/H5N
	4EXRy1BpZPX4QioWsdfR9UBDN1hdb5P/2sQmgo9ETGydBK5TLwK/Ybkxmbh1u8wy8JOmgreDHRJvE
	NWc06h6rm0Kq30QwOCb2r2u4YMGA98wxJAhOayPQQ5BhXOf/3MMfg8qjpawlV+537FQJJKNVqloIB
	0w/ARIFDV9j9kcsYBEL7a3OGkJINJ9mC4KsgLCiXPbVDvM6hADzUHgGn1ku8yk2Xl2m5MeLXA4U2t
	6pA2X1Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmC-0000000DlO3-1vRD;
	Thu, 10 Dec 2026 03:25:00 +0000
Received: from mail-pj1-x1046.google.com ([2607:f8b0:4864:20::1046])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUm4-0000000DlD8-1la7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:24:54 +0000
Received: by mail-pj1-x1046.google.com with SMTP id 98e67ed59e1d1-3b63224f15cso2249623a91.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873091; x=1797477891; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fIchP7ZfsTnddJN9uux837PmSW4eY6d+IhnIntbXRX8=;
        b=SyKcrdtOuUH9AhrOTDSUV8MYUbAL6iwYe4HWGVaIZMra0YR0UAK5yFUXO9XBvfHc9q
         s5dXwj3wjkI7zkjdEabaBIciTZlqWZo5kWDIMijV9Y9BuQbsiavyDolei1IBSytFLyAN
         mbQqNYUcr5tkbHJ/61zfjFmucpYME1paCQmzlZdgm5YduvhD7Re4XI9xLbgzT0t4nimZ
         Lw/ZUigHtaD9468tx36Wg2MSV0McVwpwzTeGtNU9Ejdovs4W8x9CAViaUhNb4Db0O+70
         q7GIM9RS7zI4+o3wsIXySGG+5dhDBApK5PPc4JnnrTTVMRqrm7UShpf94buEKxJXoprd
         19Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873091; x=1797477891;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fIchP7ZfsTnddJN9uux837PmSW4eY6d+IhnIntbXRX8=;
        b=f8bq6wCOeH+WqZ2CdyXP5aeQM6t9CjAiYjJ3iQJzLYEyhZJgJjfS2fSP0YEiSjTvGr
         j7Z8O8rkX4j677vGvSMU5qlcH1AHTr9okfN1KAtFTeK66IhbHk7F+IYwSJ3b5n9RRreL
         kw8cLbNm1vBxo3l4RCuRKR3Pi4xsLXW1JAnos/FGtVd0flGSWB/6QTC+Btao5O798dys
         HqFEFI2EW5dkjEDfBeEp6viaqAD3fB8KvB5DTGOT4ucDuDCAn2MhPPHfJvYgxbj/ohD3
         cdSsN5pgqWVqjuChy0P0Pn5xzUYNC+weqSo8QRrYgCbBXT0qTtgHV2dLdX2M+3YEhPRh
         cNUA==
X-Forwarded-Encrypted: i=1; AL+hErGetfOLOS5uTr90HkKITMPk40aBrganI5yK/I5i0W0f2t7omCYp1jVI01B1sCZzbQ5xzuYAIE38B8dzQIpWioMx@lists.infradead.org
X-Gm-Message-State: AB4q+uHEcMRyKgks4s/i+FZTAW1Fila9Ous3xOrZjxqK76FOFoO9p05a
	9Jotf7rXAliKFpg3IqeRzAUDw1cwaKQhbMcQmOPMHlotdtrd9gNOfR3uPnGo5TwwdW0afHF99rt
	ZzpxU8g/HFLL/4iQAv8CT6Q==
X-Received: from pjua7.prod.google.com ([2002:a17:90a:cb87:b0:3b4:51c7:396f])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1d43:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b86f57a0a3mr4794572a91.62.1796873090686;
 Wed, 09 Dec 2026 19:24:50 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:17 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-10-jthoughton@google.com>
Subject: [PATCH v5 09/18] arm64: Implement vmemmap_update_pte using the AF trick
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
X-CRM114-CacheID: sfid-20261209_192452_462437_79D1AFBD 
X-CRM114-Status: GOOD (  19.00  )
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

vmemmap_update_pte() must modify vmemmap PTEs without introducing a
time window where other CPUs on the system might fault.

Normally a break-before-make sequence is required to avoid conflicts
with cached translations. However, if we can guarantee that the existing
translation cannot be cached, a BBM sequence is not needed.

Translations with the AF unset may not be cached (see Arm ARM Rule
DWZCQ); the implementation of vmemmap_update_pte() on arm64 takes
advantage of this fact to replace a PTE without BBM and therefore
without leaving a window open where PE might fault on this translation.

Of course, if some CPUs on the system do not support HW AF management,
clearing the AF will introduce potential faults.
system_supports_bbm_through_af() will return false if any CPUs on the
system do not support HW AF.

Note that issuing a TLB invalidation per PTE in this loop defeats the
deferred TLB flushing in HVO (VMEMMAP_DEFER_TLB_FLUSH) and can issue a
large number of TLBIs. This has not been an issue in practice; if it
becomes one, it can be further optimized later (e.g. by batching the AF
clears).

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/pgtable.h | 60 +++++++++++++++++++++++++++++---
 1 file changed, 56 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 4285b7e7a6a7..199ca086b430 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1249,14 +1249,24 @@ static inline void __pte_clear(struct mm_struct *mm,
 	__set_pte(ptep, __pte(0));
 }
 
-static inline bool __ptep_test_and_clear_young(struct vm_area_struct *vma,
-		unsigned long address, pte_t *ptep)
+/*
+ * Atomically clear the Accessed flag. Return the old value of the PTE.
+ */
+static inline pte_t __ptep_clear_young(pte_t *ptep)
 {
 	atomic64_t *pteval = (atomic64_t *)&pte_val(*ptep);
 	s64 af_mask = PTE_AF;
 
-	/* Atomically clear PTE_AF, checking that it was set before. */
-	return af_mask & atomic64_fetch_andnot_relaxed(af_mask, pteval);
+	/* Atomically clear PTE_AF. */
+	u64 oldval = atomic64_fetch_andnot_relaxed(af_mask, pteval);
+
+	return __pte(oldval);
+}
+
+static inline bool __ptep_test_and_clear_young(struct vm_area_struct *vma,
+		unsigned long address, pte_t *ptep)
+{
+	return pte_young(__ptep_clear_young(ptep));
 }
 
 static inline bool __ptep_clear_flush_young(struct vm_area_struct *vma,
@@ -1921,6 +1931,48 @@ static inline void clear_young_dirty_ptes(struct vm_area_struct *vma,
 
 #endif /* CONFIG_ARM64_CONTPTE */
 
+#define vmemmap_update_pte vmemmap_update_pte
+static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
+				     const pte_t pte)
+{
+	const int max_attempts = 16;
+	int attempts = 0;
+	pte_t old_pte;
+
+	if (!system_supports_bbm_through_af())
+		return -EOPNOTSUPP;
+
+	/* This routine is only to be used for valid-to-valid transitions. */
+	if (WARN_ON_ONCE(!pte_valid(pte)))
+		return -EINVAL;
+
+	old_pte = __ptep_get(ptep);
+
+	do {
+		if (WARN_ON_ONCE(!pte_valid(old_pte)))
+			return -EINVAL;
+
+		/* We should never get a contiguous PTE here. */
+		if (WARN_ON_ONCE(pte_valid_cont(old_pte)))
+			return -EINVAL;
+
+		if (pte_young(old_pte)) {
+			/* __ptep_clear_young() returns the overwritten PTE */
+			old_pte = pte_mkold(__ptep_clear_young(ptep));
+
+			flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
+		}
+	/*
+	 * Translations without AF cannot be cached, so we can replace
+	 * them without BBM.
+	 */
+	} while (!try_cmpxchg_relaxed(&pte_val(*ptep), &pte_val(old_pte),
+				      pte_val(pte)) &&
+		 ++attempts < max_attempts);
+
+	return attempts == max_attempts ? -EAGAIN : 0;
+}
+
 #define __HAVE_ARCH_VMAP_PTE_SET_HUGE
 void vmap_pte_set_huge(pte_t *ptep, unsigned long addr, phys_addr_t phys,
 		       pgprot_t prot, unsigned long size);
-- 
2.56.1.987.g2ec0ab4260-goog


