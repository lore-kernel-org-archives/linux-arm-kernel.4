Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA06606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 20:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WZDg2Rt1;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kj1eQJl4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=77U5AxdIzeIRJhIdMqKTwWROHu180jhKLcf6UlUFvuM=; b=WZDg2Rt1o3Evv9qGJutpOFO1Hy
	k/htkSiK+Q7BKvZ+/WAPFOq+Dosqlf1jd5lXe5q1+i/l6Nl+VpP9jpw5rHNfwt7jJKyWd5Gx92xet
	6WUZMUDPFVuMyYufLWZog63szGSc4ImZu6JHZDHFH/yjWmIuf4RXPlzjJVzUHEFmNjH83gRPcuN1C
	AJaW/XjJ/1kLLeeR4+N2CiMQNTNzPeEAnd5nkaxvi+9pmQOhpHRBLYP2tAIfTGR2o6S5rdO4Z3tBy
	kYtYLOJVOHsYsO6C190t9tPX/5oPFtZl/EK9dTQ9wTug7t2c/jfxbQZlAC+GDt9svr73bPqDgfL0L
	tT1v5eXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7AB-00000001uzb-45qu;
	Fri, 11 Dec 2026 20:24:19 +0000
Received: from mail-ed1-x545.google.com ([2a00:1450:4864:20::545])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7A5-00000001uxr-3n9F
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 20:24:15 +0000
Received: by mail-ed1-x545.google.com with SMTP id 4fb4d7f45d1cf-6b6fb975053so1281557a12.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 12:24:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797020651; x=1797625451; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=77U5AxdIzeIRJhIdMqKTwWROHu180jhKLcf6UlUFvuM=;
        b=Kj1eQJl4xuoJF3b57c/YzngTAQ3m5s2XyekA3kjucNbyjDBo28i+o6u6oqK6MhY3Tt
         NESZHFYfnrhd2NW2IfuSytP4mJ0fuXxPLjsXXaZVhmU9S+4O+NO+3aK4vmC+U/h81Vqw
         9hCqNWPLrHJmbpBcN6lVBB0VKL69817lumr0wIIbDkOEjqAH5qunoxJHMKwUybK4/4xM
         D3VTCygOOuUP/9FAk7cudT5CgYH1GsrFUf63DDaFITiBbErZvT9D3Apclv01+neHip3j
         5bM/Q7UEYwih3XGbSb+1reEeSmnHRM0SDt24QuPt6TYc2qYxOTdRxDDaS5UKi09on4O1
         BSsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020651; x=1797625451;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77U5AxdIzeIRJhIdMqKTwWROHu180jhKLcf6UlUFvuM=;
        b=1qtGa2BaPeLa66eVInTtaTvciJZvJ7gWaKqECjN5Hl448+C36fKWMP5wv6W8hq0o76
         3KH4bs9LafjgRO6UCcIUnIql29xdS83aR7dpofgcQVy9xe0dSb9N5Kw63uGIupCwLy0i
         PTplBVGFfZy730e4gccm6vykTwR7/N7O+qBCVwTsOQWPvsdjsTUJasQZRM93kloNarQi
         xI8p9nHG9Qf1p4579H63PmsSANZ4pki6WGsjLtpFq+Mmva7EOkCWGOqun5drKlnR/bNJ
         ujyX2eZXplCAV/oYPKzUN5213Wk3GwKwMQEVzxuG/cRA1DtrPJ0qA4yXHnxDDy88xCWG
         OnXA==
X-Forwarded-Encrypted: i=1; AL+hErFpIXSWEYPAq8WCRYtrROve0Ya6WFwlnZdI7hhL7ochNfy7CD0B+lqZyQH3i/BlU2ypQ3Imol03Oy4RDpnieDOt@lists.infradead.org
X-Gm-Message-State: AB4q+uFL0jW5Ae3BoGGvciT5i/09OJdsIn0I084T4b8kut3yaHpszYIH
	SHQm04EGas6KTkUfHnZ1t2rZugsUlJj+YSTB3FV+kAy6+ah7AKKsAWHC5oQ0vXdUwgnViEkbO4Q
	E1A==
X-Received: from edvf4.prod.google.com ([2002:a05:6402:1604:b0:6bb:1f33:f068])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:c891:20b0:6bc:6c6b:350e
 with SMTP id 4fb4d7f45d1cf-6c16d26a54dmr1829675a12.19.1797020650467; Fri, 11
 Dec 2026 12:24:10 -0800 (PST)
Date: Fri, 11 Dec 2026 21:20:46 +0100
In-Reply-To: <20261211-mte-batch-thp-alloc-v1-0-96b812f08912@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-mte-batch-thp-alloc-v1-0-96b812f08912@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mte-batch-thp-alloc-v1-1-96b812f08912@google.com>
Subject: [PATCH 1/2] arm64: Add helper for batch-unlocking of MTE pages
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>
Cc: Mark Rutland <mark.rutland@arm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Steven Price <steven.price@arm.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Dev Jain <dev.jain@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_122413_969221_79D9BC55 
X-CRM114-Status: GOOD (  15.25  )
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

Prepare for a change which will batch tag initialization, moving from
per-page lock-tag-unlock to full-range (or subrange batched) lock-all,
tag-all, unlock-all. The last step will be handled by the helper this
change introduces, mte_finalize_pages().

For now, use it to implement the existing set_page_mte_tagged().

Note that the new name favors a terminology based on the action/process
(initialization =3D lock+tag+finalize) instead of using the overloaded
term "tagged", which can be confusing since all pages are already
"tagged" (i.e. mapped as Normal Tagged Memory) but also haven't yet been
"tagged" (i.e. poisoned by KASAN or colored by userspace).

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte.h | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index c63a077f50ca..e970e1e77699 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -36,16 +36,22 @@ void mte_free_tag_storage(char *storage);
 /* simple lock to avoid multiple threads tagging the same page */
 #define PG_mte_lock	PG_arch_3
=20
-static inline void set_page_mte_tagged(struct page *page)
+static inline void mte_finalize_page_nosync(struct page *page)
 {
 	VM_WARN_ON_ONCE(folio_test_hugetlb(page_folio(page)));
+	set_bit(PG_mte_tagged, &page->flags.f);
+}
=20
+static inline void mte_finalize_pages(struct page *page, unsigned long npa=
ges)
+{
 	/*
 	 * Ensure that the tags written prior to this function are visible
 	 * before the page flags update.
 	 */
 	smp_wmb();
-	set_bit(PG_mte_tagged, &page->flags.f);
+
+	for (unsigned long i =3D 0; i < npages; i++)
+		mte_finalize_page_nosync(page + i);
 }
=20
 static inline bool page_mte_tagged(struct page *page)
@@ -110,7 +116,7 @@ size_t mte_probe_user_range(const char __user *uaddr, s=
ize_t size);
 /* unused if !CONFIG_ARM64_MTE, silence the compiler */
 #define PG_mte_tagged	0
=20
-static inline void set_page_mte_tagged(struct page *page)
+static inline void mte_finalize_pages(struct page *page, unsigned long npa=
ges)
 {
 }
 static inline bool page_mte_tagged(struct page *page)
@@ -156,6 +162,11 @@ static inline int mte_ptrace_copy_tags(struct task_str=
uct *child,
=20
 #endif /* CONFIG_ARM64_MTE */
=20
+static inline void set_page_mte_tagged(struct page *page)
+{
+	mte_finalize_pages(page, 1);
+}
+
 #if defined(CONFIG_HUGETLB_PAGE) && defined(CONFIG_ARM64_MTE)
 static inline void folio_set_hugetlb_mte_tagged(struct folio *folio)
 {

--=20
2.56.1.987.g2ec0ab4260-goog


