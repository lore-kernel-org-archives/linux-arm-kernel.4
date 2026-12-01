Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6E6606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CTa6oRQP;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cyc2NX9F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8cSWHcdUADXeUUij9RkS9ab9O2pyBLSkm4cFLHUu77E=; b=CTa6oRQPMvx2Q4ZFoJALdiI8JI
	xRY68p6w4yh33OcdqI1vTpH4feIP1e1oclV1QwG3LZNBUbscc3ehOizgLvldOlPsOv0cGQ4QQRWMc
	T7TQ5vqputqmYyQ2J+392Q5zQtdyCK5JF/ZvrpXs1SoE3H2uBxiEXpvE/HxewD+B757hQHuMTle6a
	4PacNoh6AGzn7g9cAZeGYizRI/+b/bdjhMF1kq1koMwlWOpT1fQL1MMmFuDsW8ztq7edkDcOPLorR
	XEq0A1TaEF5v7wVcBFyk96m9dILGJi5/q6jUAWLM2H01U6CcOWjGHBT6Sqf8jK2NAhDW+JXShgvz6
	5ZdjSb/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPHf-00000008S4n-05Ti;
	Tue, 01 Dec 2026 14:56:43 +0000
Received: from mail-ej1-x647.google.com ([2a00:1450:4864:20::647])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPHb-00000008S1f-15xm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:56:41 +0000
Received: by mail-ej1-x647.google.com with SMTP id a640c23a62f3a-c42888c50c4so1083658166b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 06:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136997; x=1796741797; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8cSWHcdUADXeUUij9RkS9ab9O2pyBLSkm4cFLHUu77E=;
        b=cyc2NX9FNsM5hMT/uryZk4fGMI+fyXhOdsXsaYEwANIua8D3XAF7O6XLCCzw6HDjDJ
         XNsUX31hV9Xq3HCxmiUnz7f2/jA7LJTqPOW8GxSoWALzPPj/5Z00HTC1eg4OJLWyxbqL
         t3Y9TucMBb3UK6FOAb71oTaG5CgM0M2ZDjaAt33boew4r6g1SBN3WEX37o1UaMHjbQIM
         SJj1NxogefBrBEy3kVhMBdooQMOHjmn+bY2ITjIFaI2lnTiUFtAg5Xc82N2Wl+492yud
         onrP8zyVKTYjprRAIpw7rV4KL9UnL45zHiTlz6se9v8uKm3l4sAQ2RPAprBJBh6lbpQJ
         H/VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136997; x=1796741797;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8cSWHcdUADXeUUij9RkS9ab9O2pyBLSkm4cFLHUu77E=;
        b=o9wStXzkLao8MD+/rAaU8MTMJQZd7amuua2lpvP+Jtp+h9M2d/sAh+F0L7TEnmzErg
         VOIP6KFOBGtWKw4qUBmqz3xSmHY9gcJQQzfUim76UDDRJihAMVlbH+GUqrybyROQ0ZcF
         RGKUl/9OExzHlOIW1TWQ4raIwqqSbd6Lxfg94Uzl/JR4fv8CljuJLTFgDKjHGMYJLo16
         M0KZXcVa0g6Nnm4RqyALE030RUFbYPKh0lsBtsC8grPONRNh2k+rx23+/j+Z4eCu7psF
         DARL493uWjm+cZhBDx84PijfNMw9xLepN2gp3NyDTik2g1hVkSn5bet6NuJkKXtA1ZH/
         dtsg==
X-Forwarded-Encrypted: i=1; AL+hErE2ysltdB0VULeBuSyi/hQlYFDf0nJHb40w3vUnVoPhOg2D6IIE55qHO5hE7590S/aq+PxLHffS3iyyL8YAsD/h@lists.infradead.org
X-Gm-Message-State: APuU4Z8rVTII9mvUEVMeFt8PUtDT3Um4ha2/dnGF2lraz6QD3rt7T3Ga
	yOpl9AZMMTifbxaO4U3/ivXizKF1nEGp+wuiWcO3lo0oSczIHnuYJUHbA/S8FHbOe/ikC9EFk57
	v7A==
X-Received: from ejl10-n1.prod.google.com ([2002:a17:906:514a:10b0:c40:695:b1d])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:608c:b0:c2e:6a4f:a88b
 with SMTP id a640c23a62f3a-c513a1f5c8cmr2988312066b.0.1796136996282; Tue, 01
 Dec 2026 06:56:36 -0800 (PST)
Date: Tue, 01 Dec 2026 15:56:23 +0100
In-Reply-To: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-helpers-v1-1-5aab4a7a7ebc@google.com>
Subject: [PATCH 1/3] arm64: Introduce mte_tag_[clear_]highpage[s]()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Will Deacon <will@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	Marc Zyngier <maz@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, kvmarm@lists.linux.dev, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_065640_257209_04207792 
X-CRM114-Status: GOOD (  13.19  )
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
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add mte_tag_[clear_]page[s]() wrappers for struct page *, named after
the linux/highmem.h APIs.

Use this API in place of the legacy (void *)-based API where beneficial.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 36 ++++++++++++++++++++++++++++++++=
+++-
 arch/arm64/kernel/mte.c              |  7 ++-----
 arch/arm64/kvm/mmu.c                 |  2 +-
 arch/arm64/mm/fault.c                |  4 ++--
 4 files changed, 40 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index f491682ba418..112ee5f3fe86 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -8,6 +8,8 @@
 #ifndef __ASM_MTE_TAGGING_H
 #define __ASM_MTE_TAGGING_H
=20
+#include <linux/mm.h>
+
 #include <asm/mte.h>
=20
 #ifdef CONFIG_ARM64_MTE
@@ -47,6 +49,24 @@ static __always_inline void mte_clear_pages(void *addr, =
unsigned long npages)
 	mte_tag_clear_pages(addr, npages, 0);
 }
=20
+static __always_inline void mte_tag_highpages(struct page *page,
+					      unsigned int npages, u8 tag)
+{
+	mte_tag_pages(page_address(page), npages, tag);
+}
+
+static __always_inline void mte_tag_clear_highpages(struct page *page,
+						    unsigned int npages, u8 tag)
+{
+	mte_tag_clear_pages(page_address(page), npages, tag);
+}
+
+static __always_inline void mte_clear_highpages(struct page *page,
+						unsigned int npages)
+{
+	mte_clear_pages(page_address(page), npages);
+}
+
 #define mte_clear_page_tags(p)		mte_tag_page(p, 0)
 static __always_inline void mte_tag_page(void *addr, u8 tag)
 {
@@ -58,10 +78,24 @@ static __always_inline void mte_tag_clear_page(void *ad=
dr, u8 tag)
 	mte_tag_clear_pages(addr, 1, tag);
 }
=20
-#define mte_zero_clear_page_tags(p)	mte_clear_page(p)
 static __always_inline void mte_clear_page(void *addr)
 {
 	mte_clear_pages(addr, 1);
 }
=20
+static __always_inline void mte_tag_highpage(struct page *page, u8 tag)
+{
+	mte_tag_highpages(page, 1, tag);
+}
+
+static __always_inline void mte_tag_clear_highpage(struct page *page, u8 t=
ag)
+{
+	mte_tag_clear_highpages(page, 1, tag);
+}
+
+static __always_inline void mte_clear_highpage(struct page *page)
+{
+	mte_clear_highpages(page, 1);
+}
+
 #endif /* __ASM_MTE_TAGGING_H */
diff --git a/arch/arm64/kernel/mte.c b/arch/arm64/kernel/mte.c
index 0aadaabbe31e..f39f1025a5e9 100644
--- a/arch/arm64/kernel/mte.c
+++ b/arch/arm64/kernel/mte.c
@@ -39,10 +39,7 @@ EXPORT_SYMBOL_GPL(mte_async_or_asymm_mode);
=20
 void mte_clear_folio_tags(struct folio *folio)
 {
-	unsigned long i;
-
-	for (i =3D 0; i < folio_nr_pages(folio); i++)
-		mte_clear_page_tags(page_address(folio_page(folio, i)));
+	mte_tag_highpages(folio_page(folio, 0), folio_nr_pages(folio), 0);
 }
=20
 void mte_sync_tags(pte_t pte, unsigned int nr_pages)
@@ -67,7 +64,7 @@ void mte_sync_tags(pte_t pte, unsigned int nr_pages)
 	/* if PG_mte_tagged is set, tags have already been initialised */
 	for (i =3D 0; i < nr_pages; i++, page++) {
 		if (try_page_mte_tagging(page)) {
-			mte_clear_page_tags(page_address(page));
+			mte_tag_highpage(page, 0);
 			set_page_mte_tagged(page);
 		}
 	}
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 0ae2e19d0bc6..e532ddb03963 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1628,7 +1628,7 @@ static void sanitise_mte_tags(struct kvm *kvm, kvm_pf=
n_t pfn,
=20
 	for (i =3D 0; i < nr_pages; i++, page++) {
 		if (try_page_mte_tagging(page)) {
-			mte_clear_page_tags(page_address(page));
+			mte_tag_highpage(page, 0);
 			set_page_mte_tagged(page);
 		}
 	}
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index e093e8473b5e..73320c11de64 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -1072,9 +1072,9 @@ bool tag_clear_highpages(struct page *page, int numpa=
ges, bool clear_pages)
 	for (int i =3D 0; i < numpages; i++, page++) {
 		WARN_ON_ONCE(!try_page_mte_tagging(page));
 		if (clear_pages)
-			mte_zero_clear_page_tags(page_address(page));
+			mte_clear_highpage(page);
 		else
-			mte_clear_page_tags(page_address(page));
+			mte_tag_highpage(page, 0);
 		set_page_mte_tagged(page);
 	}
 	return false;

--=20
2.56.1.839.g22a8290db9-goog


