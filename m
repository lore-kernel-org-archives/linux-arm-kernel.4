Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38B7606A338
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 03:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O33EJxdi;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mh+kIUxC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Kp3lo1I3Qe22/QvhsftdSGU63mXkfARdVatVjFB5oXU=; b=O33EJxdizEDXYDdNuK6ZZqeZ3I
	rGQDe7QHTceETSIJuqJdm+OAiTDKJ1eti/L4/ttgECNo0STGpfqw/AXVvjZ8Ia2H6ljLoq98TA9T5
	zxAbV1pQToPo1lTpkBHcsxiYKsMIisOgE69E1bYNLluIvJSAf75jxJOau6OisgPwgntYZgGtRFaiE
	PHtApmjd3XqY9vI6FK3oGtOl0Vr1njaoUvmDmZ3CH+UQ0gL9H72i0R+SnAMZUk39NQal4KpahYUKH
	XFNvez6B/BTQuwiINPNZ8GATbJ8KEgGoT7/+KeU61A+5xQPWD1wUvwxc4mF3mz03WlOAGlfm63B9j
	nGzWzYew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUlt-0000000Dl4T-2JHR;
	Thu, 10 Dec 2026 03:24:41 +0000
Received: from mail-pl1-x647.google.com ([2607:f8b0:4864:20::647])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbUlq-0000000Dl2X-1DN7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 03:24:39 +0000
Received: by mail-pl1-x647.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso23787195ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 19:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873077; x=1797477877; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kp3lo1I3Qe22/QvhsftdSGU63mXkfARdVatVjFB5oXU=;
        b=mh+kIUxC4OJL9IFbbJ3y/oBwZgDPGXTVfWkDrvL1ooqBTLTwZtES3VEtrWlBz1Pubs
         oyl+5h0XSRIcsUqVfztcEyJ/Sf0OxkAUDubBscoD5jGaPfIUzoUGhS909otc5zHKDIVe
         e+5XRUPXt3WyF1FdNBp98H2sNjls02avweScqdBBHNitpTyHMZblyU3gWa2+/owyQ8kw
         IPigS8EMsXVNCm7l//LO9H1pdagacSiKfA7DTccejo1+WCFWY+/GYC976/253Eh9abP9
         6cMfclwsbLBrG3p2OvyASrylucYhnvcBdE21n4rsktvqEj3amKRRzgwJODdNINyVYK6K
         O5Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873077; x=1797477877;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kp3lo1I3Qe22/QvhsftdSGU63mXkfARdVatVjFB5oXU=;
        b=tAEcatPsIKvqPbKaNBf/HzywdTSnBqQZK/cnGajVoYx7Ng6Y1AMe/Wl6XQBc5cI8Yv
         IEPTz8Y5BP4na7dreqI+06N6LyPAnmGLnEPoGTc/kaUt0/2J53R1XCn4ExijL/DsGxNA
         CfkTmYItlURal4uGLXSD3Q6FI6Hvi9MXHZqExVUfCk2hEw0MHw4XiEixig4QF5qcZhzS
         dhPhELDoscqYYKwtsZDbUgZqmZqlC1bEjU9W4WI5rE6aVtxCObzmrIoEwk9XhSFy+Vux
         goPQXzAoKrKak+NaUouHhjvwnKVym5vw9IkAsJ20psxwRKIF2iVklhb3UJN5FxPuPFNU
         FySw==
X-Forwarded-Encrypted: i=1; AL+hErEDtZxvSWEYugUbEEWXe7bPd8zVPbjiuhy0Q+RJo7gP/1xrNDKvpPEF9RAUEmMTkfi32QIEzu11MpOaIPMhb79k@lists.infradead.org
X-Gm-Message-State: AB4q+uHuB6FxyFkndhnSGp9IUCPBiBfZut/7G0H27bL87A++QDqEVbod
	sNa1D7d603D6Ftdf7FtCByxVnL9nkqZYc+ah6BTtXqgEouQR1uqz0gbnot8rm9b+6nTzmGc+z3m
	8paYyn9WzsdkowTdl9JKzOg==
X-Received: from plnx13.prod.google.com ([2002:a17:902:820d:b0:2e1:2a71:d15b])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f551:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f42c34ab6bmr48414535ad.7.1796873076614;
 Wed, 09 Dec 2026 19:24:36 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:09 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-2-jthoughton@google.com>
Subject: [PATCH v5 01/18] arm64/pgtable: Clear AF with LDCLR on supported systems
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
X-CRM114-CacheID: sfid-20261209_192438_337564_C8DF219D 
X-CRM114-Status: GOOD (  12.23  )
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
2.56.1.987.g2ec0ab4260-goog


