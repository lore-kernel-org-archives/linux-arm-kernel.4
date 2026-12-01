Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57A9606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MzRwyBkq;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=attGjCgJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zXNWiu7J9qvqDJ7bsrbk/f63K3UVTo8lNpZHpT1R0YI=; b=MzRwyBkqeRMVAtd5/9w3ySQAbx
	jlAFMXlzWkUcBzJk3vzW6/ksCAm7voOL5z6b5oASMOLePb91QNt64Xx9VrKpddIEkZyeGhlPfSPMj
	4R/PDhyhxFM4ZwOgSD3CR2EMP3DTgb7bNKj2R1YP9nHHbxhezI3Uet3bkuSf6fQOeKmJKdyaqTLSp
	rd1L5Qn2GqEbuHkApRSm0MO/Z4pamINsDiSH1SVq52tejgNTWVNw2qLDjQ6p/R2GIR1H6aTGD9MYb
	jMuIgIHRBz9HAT6JmjOUPBoV2JY+bOzt8TKg6wd5bI2S05QXT8I/ppDANDDdlDcUB6kqDMz8shhvj
	L/vH4mUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPSo-00000008U3N-07Bl;
	Tue, 01 Dec 2026 15:08:14 +0000
Received: from mail-pg1-x547.google.com ([2607:f8b0:4864:20::547])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPSk-00000008U1L-478w
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:08:12 +0000
Received: by mail-pg1-x547.google.com with SMTP id 41be03b00d2f7-cde02b50dd6so8236018a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137689; x=1796742489; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zXNWiu7J9qvqDJ7bsrbk/f63K3UVTo8lNpZHpT1R0YI=;
        b=attGjCgJaK8a8bIiGix6qGmQGf5OUDe5U/aWva+oQlc2sGjV1SnTISuDRnRrsFg0gl
         NAifJ6gKuM2F9yI0YhEbh8AKO3k7CQs7A4Newd5uooeIJwSIYtWEreIOmW4cYjB7EvBG
         6FhyAzBt6YiH2SdzUDQYAWrRgtdoA+S0EUorFOhwmrVV5mW6W3oYR/0RwBk6Fr2zVMAu
         TTO5bzR+/V20/cnCj6dzchGnrUE50pnDrCoZUFuYSYLtr8y12wvjQGJLAl9I8r7b/sWo
         TiXrn/IrIxzH3OojZay+5TTBJQ4n2Uly8WDve0Z6plykkLkKBryAGjz1zpvlFX+J2lQ5
         jIVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137689; x=1796742489;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zXNWiu7J9qvqDJ7bsrbk/f63K3UVTo8lNpZHpT1R0YI=;
        b=Hq5AJ3UHeKmRI+b45TSHcEsCUgPxEtuVZAW46vTWMZyFRyTsifORhn23wC6RLJD+Z3
         BD1jgCLSO80BtP/Cir0zn1BFj+TIhHRo+oBeKjJLdbNF8OmIcoK3E2c0LCNIGSNxvtTK
         E6srkkf6aPlQHlyuXjf2xjbIQWeghvGCQ0B2ce6oaJLZo92dTZfoMx+I8mtFveq9uu+F
         GlpMrgyjkJ8LzolTqSoFqRpT9fEWJcm0Knkd83Yhxi4kAKzKbLgqXjWLQxRkg1TJWFTX
         +3AENADTjZh3PC51jPyIrFs65FRC7bzEn1esP5dbBnBT308dOEK4LXqhLiH6EqK0caE+
         zLRw==
X-Forwarded-Encrypted: i=1; AL+hErE8pMfPPZ83dNPm9oQa8Kcj0uozP8hUbpf4Dt80MSVU62MLExpUipBDR0SU+Xnk7ZkDDeGYgM3zBPaacGvjDdSx@lists.infradead.org
X-Gm-Message-State: APuU4Z86lkS94g/0UYWTn11pbodB9JOV7Ib334MkFF4MvcE9gVt+tEFZ
	BPHjSUHBPUbXlvU4sG7QP7hxVO70MB3yHB7+Prye344BCpAddoObnVzLIpFZaq060h38bHJ1cy3
	7NCY8KJ51+KSwuIr1WmgT4Q==
X-Received: from plht15.prod.google.com ([2002:a17:903:2f0f:b0:2e1:2a71:d15b])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d550:b0:2f0:1c03:be13 with SMTP id d9443c01a7336-2f031fc8f58mr316344925ad.29.1796137689034;
 Tue, 01 Dec 2026 07:08:09 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:43 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-2-jthoughton@google.com>
Subject: [PATCH v4 01/18] arm64/pgtable: Clear AF with LDCLR on supported systems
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
X-CRM114-CacheID: sfid-20261201_070811_020906_8BF1857B 
X-CRM114-Status: GOOD (  12.89  )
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

Replace the cmpxchg loop with atomic64_fetch_andnot_relaxed, which, on
systems with LSE atomics, should end up as LDCLR.

This is somewhat overdue. In recent versions of the architecture, if a
system supports FEAT_LSE, forward progress guarantees for exclusive
monitors and cmpxchg loops are relaxed.

Mechanically, I would love to write test_and_clear_bit_relaxed(), but no
such function exists (test_and_clear_bit() has full ordering, which is
also undesirable). Implementing test_and_clear_bit_relaxed() properly is
a pretty large change; use atomic64 instead, as pte_t contains a u64.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/pgtable.h | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index ce51c1b9be22..4285b7e7a6a7 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1252,17 +1252,11 @@ static inline void __pte_clear(struct mm_struct *mm,
 static inline bool __ptep_test_and_clear_young(struct vm_area_struct *vma,
 		unsigned long address, pte_t *ptep)
 {
-	pte_t old_pte, pte;
+	atomic64_t *pteval = (atomic64_t *)&pte_val(*ptep);
+	s64 af_mask = PTE_AF;
 
-	pte = __ptep_get(ptep);
-	do {
-		old_pte = pte;
-		pte = pte_mkold(pte);
-		pte_val(pte) = cmpxchg_relaxed(&pte_val(*ptep),
-					       pte_val(old_pte), pte_val(pte));
-	} while (pte_val(pte) != pte_val(old_pte));
-
-	return pte_young(pte);
+	/* Atomically clear PTE_AF, checking that it was set before. */
+	return af_mask & atomic64_fetch_andnot_relaxed(af_mask, pteval);
 }
 
 static inline bool __ptep_clear_flush_young(struct vm_area_struct *vma,
-- 
2.56.1.839.g22a8290db9-goog


