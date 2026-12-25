Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3097606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 08:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rs95awyC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCU+Tb5T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cRNOLR1ptZmjCyM+uk25i6DhNv5FfE7XiOEmmzZ+BJ4=; b=rs95awyCPMZz5V/hLtFYeQZm0t
	RQr42+K4PUvWzpC0TeJj7Osl1gWcAcAsRSVdPOM5/C1kuEFqpKs68X7KBQ6RR7caR+mCjtYXWPCYV
	KD6KMx5xoWFG1M812SrGqYcKFxH9s4y1VB6dcebC8lLZAYNUDeFkVVlAD7f5+S9E5yLhyPQZtqkeZ
	DY5G9JNXCWaNOU2C/yWvBvXoZ4Eg7KJXRI2K4UukaFuN7LhIZJfebPEelR/R3UErSQ609vs9yN1Ew
	tM999tiRcLYNyy6a7dEfWknlBDMBa6dekkoQcZPv9krYE/MSdhbNCwlel5JyD9m6+QfJiuEI+Fm2q
	KjFEJC6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh17m-0000000G9kM-2bVP;
	Fri, 25 Dec 2026 08:58:06 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh17k-0000000G9jt-0OAu
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 08:58:05 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-ce3f051738eso2086737a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 00:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189083; x=1798793883; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cRNOLR1ptZmjCyM+uk25i6DhNv5FfE7XiOEmmzZ+BJ4=;
        b=UCU+Tb5T65xihislDHK8/f2h9pMW1Wn20DgNajs52tgzINbPHcFo+sIisMdU5G6oJM
         roftoxiumSjuyjPwiQ7scyi5cAX2nFsFGM/QgbN8rmgkFXYsJg+OxcHdu05DSV2b3Ibr
         Ujf2TpNAQaaJseBx7OHNjAZERVbMG4hIBVomGC5a7TtYW83X1os3t6rqKoBFWwAmUHOa
         5XIzDpJBYNIsmaw2VubhIi0rL5SbCBIcmZqRAH2RKCIlDLnHgLCSa/MEfulriEK3pQqP
         xUkIQzVyXYrfA/w+JXCrDxXEMeGUIA2KUm/iMTB2yYFv66RVpPD9KHXkwfOd1zEX2hLG
         8x2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189083; x=1798793883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cRNOLR1ptZmjCyM+uk25i6DhNv5FfE7XiOEmmzZ+BJ4=;
        b=o0AuXZqLVxl/nEnxawoWu7tVB8zESisqs0EItHoYGaDTFVp+xY21je+cRG+C9UsYYH
         3OpCAHUPHaeJjC0WwWYkPjXX0QFlscmlTybxnwY0CLbsHeRwNx773urXX2oE8kQC7LCI
         BNymtDyjQUtIyg4ANoeuw5Vdh3ZjQtcSfc1zfoWvrjA4UzVzvyNq/is1koR/qmsbnAdE
         jlkUHXECqmZcOXCtYUa/9r8wL1gie0tE9wWp7p0GFKm0X0B90qKumXO1szPP7AxWHFK6
         GgNz3+/REnEUZoLCyVA5QIfVUdar6Kot2kiOlfyviS0sm7vSf9TZN0DHyckS8zUkWWwA
         ixVw==
X-Forwarded-Encrypted: i=1; AL+hErGuAH1l7sedbQKYkhrsGLwE+zePAPYfgEZ1f2pOVHRrDNQXBe6SCShgSCqv72Ak3ItJMOP16rD0OjGaeKudGf9r@lists.infradead.org
X-Gm-Message-State: AB4q+uEUHozl1TLUDUzOFPtb2qS1wKLurIHYKHM/UySlgVVu7hEPtEeO
	hnSIfrg7KLdhdMdLt5t8JK5pzYMWIoheRgipt0PWwknPhkHZLiFBM21f
X-Gm-Gg: AZFdTZdew6JX//6NnFzDXPjzXQVu/ngxiOcezZ3Y3XfqPud9jSJ/a2VULL0cqe8/RCr
	29muhNpeUQ5Kps67Uq5Elmlym/hl8ZZu0N1t34ghg/XE2AXIBI25hjNBJK+LcY1Y5fdiOMbQNZ4
	otSR7TE+FqUG/cY3XHX7Qd35nYsA3uZXhAd/gtn3fn2mfl3ePaCdVlKbZ8yepj77l++yJGk386u
	AJlStxLZXdfoFasBQUlIOpfFlZwNiusO/8PZY9QkINeTBR3ZV8vPImppGwR4GtAFmWT2UCcOwUK
	6d9f7i7/+XkXTglVvAln3dmMNACxkezcfXgrmCIHmNMoMJ08D8xADRncFQPdjsO5Ft5+IDQTFEl
	zO1/OjJVZgEsvNw8Q9srsOe6gQf02maoBpjzI+4BjVFM/qzDCPepOjcAbCtL/zIeiySvkUjXQ8U
	YRsNe3j2Jojs+sdtOz/j7xNerVF/a7IZYPpW/ADkyVU+q4NBj6kidFSMGmLAA21wag2iov+NoAt
	vdIAQNrge5WNzViNI8MQEXvFVTha5SR90ag/g6s9/lUoZFGKN+5Diy/iS89mEgT6j5KD4zbELeb
	npJpMzN/0aWIbv3PvBTPhyYQGPgrVE5TbbseQlzl7NvSIrRjm2s=
X-Received: by 2002:a05:6a20:2586:b0:42d:2212:c957 with SMTP id adf61e73a8af0-430dd031ff7mr10499809637.35.1798189082832;
        Fri, 25 Dec 2026 00:58:02 -0800 (PST)
Received: from xa-004773.. ([187.54.48.131])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c12aed8sm9553215a12.27.2026.12.25.00.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:58:02 -0800 (PST)
From: Xingbang Liu <liu.airalert@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org
Cc: mark.rutland@arm.com,
	david@kernel.org,
	rppt@kernel.org,
	weilin.chang@arm.com,
	ljs@kernel.org,
	anshuman.khandual@arm.com,
	kas@kernel.org,
	akpm@linux-foundation.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Xingbang Liu <liu.airalert@gmail.com>
Subject: [PATCH] arm64: ptdump: make page table callbacks static
Date: Fri, 25 Dec 2026 16:57:52 +0800
Message-Id: <20261225085752.4125819-1-liu.airalert@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_005804_155578_85549C0C 
X-CRM114-Status: UNSURE (   9.12  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The note_page_{pte,pmd,pud,p4d,pgd} helpers are only used within
arch/arm64/mm/ptdump.c. Make them static and remove their unused
declarations and CONFIG_PTDUMP stubs from the arm64 ptdump header.

note_page() and note_page_flush() remain externally visible for the
KVM stage-2 ptdump path.

Signed-off-by: Xingbang Liu <liu.airalert@gmail.com>
---
 arch/arm64/include/asm/ptdump.h | 10 ----------
 arch/arm64/mm/ptdump.c          | 15 ++++++++++-----
 2 files changed, 10 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/include/asm/ptdump.h b/arch/arm64/include/asm/ptdump.h
index 3aa8fa2fcec7..be37c848a223 100644
--- a/arch/arm64/include/asm/ptdump.h
+++ b/arch/arm64/include/asm/ptdump.h
@@ -62,11 +62,6 @@ struct ptdump_pg_state {
 void ptdump_walk(struct seq_file *s, struct ptdump_info *info);
 void note_page(struct ptdump_state *pt_st, unsigned long addr, int level,
 	       pteval_t val);
-void note_page_pte(struct ptdump_state *st, unsigned long addr, pte_t pte);
-void note_page_pmd(struct ptdump_state *st, unsigned long addr, pmd_t pmd);
-void note_page_pud(struct ptdump_state *st, unsigned long addr, pud_t pud);
-void note_page_p4d(struct ptdump_state *st, unsigned long addr, p4d_t p4d);
-void note_page_pgd(struct ptdump_state *st, unsigned long addr, pgd_t pgd);
 void note_page_flush(struct ptdump_state *st);
 #ifdef CONFIG_PTDUMP_DEBUGFS
 #define EFI_RUNTIME_MAP_END	DEFAULT_MAP_WINDOW_64
@@ -78,11 +73,6 @@ static inline void ptdump_debugfs_register(struct ptdump_info *info,
 #else
 static inline void note_page(struct ptdump_state *pt_st, unsigned long addr,
 			     int level, pteval_t val) { }
-static inline void note_page_pte(struct ptdump_state *st, unsigned long addr, pte_t pte) { }
-static inline void note_page_pmd(struct ptdump_state *st, unsigned long addr, pmd_t pmd) { }
-static inline void note_page_pud(struct ptdump_state *st, unsigned long addr, pud_t pud) { }
-static inline void note_page_p4d(struct ptdump_state *st, unsigned long addr, p4d_t p4d) { }
-static inline void note_page_pgd(struct ptdump_state *st, unsigned long addr, pgd_t pgd) { }
 static inline void note_page_flush(struct ptdump_state *st) { }
 #endif /* CONFIG_PTDUMP */
 
diff --git a/arch/arm64/mm/ptdump.c b/arch/arm64/mm/ptdump.c
index 9d9bcb6738f4..a27acdaf96de 100644
--- a/arch/arm64/mm/ptdump.c
+++ b/arch/arm64/mm/ptdump.c
@@ -251,27 +251,32 @@ void note_page(struct ptdump_state *pt_st, unsigned long addr, int level,
 
 }
 
-void note_page_pte(struct ptdump_state *pt_st, unsigned long addr, pte_t pte)
+static void note_page_pte(struct ptdump_state *pt_st, unsigned long addr,
+			  pte_t pte)
 {
 	note_page(pt_st, addr, 4, pte_val(pte));
 }
 
-void note_page_pmd(struct ptdump_state *pt_st, unsigned long addr, pmd_t pmd)
+static void note_page_pmd(struct ptdump_state *pt_st, unsigned long addr,
+			  pmd_t pmd)
 {
 	note_page(pt_st, addr, 3, pmd_val(pmd));
 }
 
-void note_page_pud(struct ptdump_state *pt_st, unsigned long addr, pud_t pud)
+static void note_page_pud(struct ptdump_state *pt_st, unsigned long addr,
+			  pud_t pud)
 {
 	note_page(pt_st, addr, 2, pud_val(pud));
 }
 
-void note_page_p4d(struct ptdump_state *pt_st, unsigned long addr, p4d_t p4d)
+static void note_page_p4d(struct ptdump_state *pt_st, unsigned long addr,
+			  p4d_t p4d)
 {
 	note_page(pt_st, addr, 1, p4d_val(p4d));
 }
 
-void note_page_pgd(struct ptdump_state *pt_st, unsigned long addr, pgd_t pgd)
+static void note_page_pgd(struct ptdump_state *pt_st, unsigned long addr,
+			  pgd_t pgd)
 {
 	note_page(pt_st, addr, 0, pgd_val(pgd));
 }
-- 
2.34.1


