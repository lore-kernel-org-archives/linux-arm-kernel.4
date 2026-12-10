Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466BD606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xoHxmM9D;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UrgDasZa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FGj2VgRB9JA+7rqRImjJNlHxDgkeJRrYgUpYHaLmi+A=; b=xoHxmM9DphL0uM/JCpAdtHQhiZ
	PgnzOex/Bgj3M1tOftgA6QGK3g8KZ6R66HpEiG9Yul99Rx285Me4Gyi5s1iRqcFjgdazud1m3N2AO
	77/C9gEL/8G1+ESHSupPtzk+5H8XntMypKol7fFyIPMJMdOugKTbmhJdljngyAxuYwzIX9f+rN2Aw
	RyhL9gmBZK3eMNy6egR4XO15UDTOHIoU3Qj3AgmspukpnIGTScfJaQ5BTTj+Jo1voxTr8hHaGita0
	4ByU1LNbik8xL//33redlokKeQO2HrH3/V7sT/DI6iUIi2LIpXsVN8bipcXbH2EcgNNCeLxIb582h
	IBXWFbSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmm-0000000Dm9k-2LUw;
	Thu, 10 Dec 2026 03:25:36 +0000
Received: from mail-oa1-x47.google.com ([2001:4860:4864:20::47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUmF-0000000DlR8-1qlr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:25:06 +0000
Received: by mail-oa1-x47.google.com with SMTP id 586e51a60fabf-466d41a1d9aso1465217fac.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873101; x=1797477901; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FGj2VgRB9JA+7rqRImjJNlHxDgkeJRrYgUpYHaLmi+A=;
        b=UrgDasZa7r+rCpb6+xZ2+u3nRIjm1LEcIcKzaooIZJDxRfyIgpgpTQOp8AeexkhcdO
         NooGPmM7UCBziF0bVm9mX4OxW3VqQkaMWoFp9/YyJT9FI1zWOctQzOStddaLBE8Wxzh+
         K2NUIzctu+3mIpsW0pLkD31INXhdHZ7DZdizXFH/7TOLtqyzPRLDD+LmJyGSLrrgYdQd
         9TCzvP2R7YdbOnK9Q4Ui1cDD2pebXtvyhwSP3LHBvZzBRZfwRh99RgZm65w/76iRaKRE
         HmEAr12FB0LQAbatvnkKhBmlUabuYK+tYVb438JHtgxbhModQFiSyXa2I3VzSK+1lCTJ
         NeZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873101; x=1797477901;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FGj2VgRB9JA+7rqRImjJNlHxDgkeJRrYgUpYHaLmi+A=;
        b=NjKEZo4/6H6k+KuPzsRgzbyFXj3CthwVuEUNGbinm+7obdtM4F8KhaAmWm0ZKGgPiR
         BxJmHclu6yhwAwK2D+ZERI1Iz9KfqPY4VdHKYuWLvLUyTlJWTCu9YPsLY4sKHCNMqsxi
         uMryF46iIGF4dwTVRNhJRDbLE3kj1Qhe0WPUruZ2qysLKLq8W3/zG2FPEQMB82jgVy4w
         HKD3YMMjYqmxjXY8NCF+OnqiVQuC0bdIzI0MtKIkw3m10DlTfcmdFz8BbV+dR3Ew4Iam
         Ttvh1PO9ahmHZMgBtRMOjeuC2FQNrKOf9FefyRuJ/0K+5ct9CuTk/D8vIbJG6iGmJA5c
         nO3w==
X-Forwarded-Encrypted: i=1; AL+hErEF4t+s1gmHTjqopofD9KQkBJZt3moADLYB0nkGoAVJfcBY+TlP24byOG++CjcMXY6NmLSN6PMBgGpnb5QB01kg@lists.infradead.org
X-Gm-Message-State: AB4q+uEoPizlXXF1B7+9455Gfctbn4eYlrC0kI5JCXSgfBs6+mzbCuXv
	GhopWqzCGzq9Anm5c0A6Edi8ZjqrHtHjXv2s4tYCx7huYK9tp6Ys5hV3Nf0U65AScwGSAC3DS4O
	JFEHnqO1W1nvNFYSQmNOs2g==
X-Received: from oaclc20-n2.prod.google.com ([2002:a05:687c:3394:20b0:495:bb4d:1619])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:3233:b0:4ad:62ef:a6b9 with SMTP id 586e51a60fabf-4f50efe1fe0mr3295144fac.6.1796873101287;
 Wed, 09 Dec 2026 19:25:01 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:23 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-16-jthoughton@google.com>
Subject: [RFC PATCH v5 15/18] arm64: Implement vmemmap_update_pmd using AF trick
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
X-CRM114-CacheID: sfid-20261209_192503_875015_7F4FE41B 
X-CRM114-Status: GOOD (  17.44  )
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

Implementing this on arm64 requires some care: use the same access flag
trick that is used for vmemmap PTE updates. HAFT is not needed and the
TLB flushing routine remains identical, as we are not overwriting a
non-leaf PMD.

For systems that support BBML3, there is no need to use the AF
trick.

As with vmemmap_update_pte(), the TLBI loop defeats deferred TLB
flushing in HVO and issues TLBIs per update. This has not been an issue
in practice (and each vmemmap PMD is only split once); it can be further
optimized later if needed.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/pgalloc.h | 58 ++++++++++++++++++++++++++++++--
 1 file changed, 55 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/pgalloc.h b/arch/arm64/include/asm/pgalloc.h
index 421e07545cfd..54a68f7bdb53 100644
--- a/arch/arm64/include/asm/pgalloc.h
+++ b/arch/arm64/include/asm/pgalloc.h
@@ -125,9 +125,61 @@ pmd_populate(struct mm_struct *mm, pmd_t *pmdp, pgtable_t ptep)
 static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
 				     pte_t *pgtable)
 {
-	/* BBLM3 is required. Its presence has been checked. */
-	pmd_populate_kernel(&init_mm, pmdp, pgtable);
-	return 0;
+	const int max_attempts = 16;
+	int attempts = 0;
+	pmd_t old_pmd, new_pmd;
+
+	if (!system_supports_bbm_through_af())
+		return -EOPNOTSUPP;
+
+	if (system_supports_bbml3()) {
+		/*
+		 * BBML3 allows block->table transitions if the PTEs underneath
+		 * do not conflict with existing, potentially cached
+		 * translations.
+		 */
+		pmd_populate_kernel(&init_mm, pmdp, pgtable);
+		return 0;
+	}
+
+	new_pmd = __pmd(__phys_to_pmd_val(__pa(pgtable)) |
+			PMD_TYPE_TABLE | PMD_TABLE_AF | PMD_TABLE_UXN);
+
+	old_pmd = pmdp_get(pmdp);
+
+	do {
+		if (WARN_ON_ONCE(!pmd_valid(old_pmd)))
+			return -EINVAL;
+
+		if (WARN_ON_ONCE(!pmd_leaf(old_pmd)))
+			return -EINVAL;
+
+		/* We should never get a contiguous PMD here. */
+		if (WARN_ON_ONCE(pmd_cont(old_pmd)))
+			return -EINVAL;
+
+		if (pmd_young(old_pmd)) {
+			/* __ptep_clear_young() returns the overwritten PTE */
+			old_pmd = pte_pmd(pte_mkold(__ptep_clear_young((pte_t *)pmdp)));
+
+			/*
+			 * A non-contiguous block entry is cached as a single
+			 * TLB entry, and invalidating any address it maps
+			 * removes it (see unmap_hotplug_pmd_range()). Flushing
+			 * the whole PMD_SIZE range is unnecessary and may
+			 * escalate to flush_tlb_all().
+			 */
+			flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
+		}
+	/*
+	 * Translations without AF cannot be cached, so we can replace
+	 * them without BBM.
+	 */
+	} while (!try_cmpxchg_relaxed(&pmd_val(*pmdp), &pmd_val(old_pmd),
+				      pmd_val(new_pmd)) &&
+		 ++attempts < max_attempts);
+
+	return attempts == max_attempts ? -EAGAIN : 0;
 }
 
 #endif
-- 
2.56.1.987.g2ec0ab4260-goog


