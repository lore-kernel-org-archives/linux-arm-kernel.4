Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043AC606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eE/ePpfH;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hJ/UQhDK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6f0cNShyzn1ZLMvyng56fxFzctqWgfbfU7fnYIQfIYw=; b=eE/ePpfHne1WIwsz86B2H3N2Ln
	RBBhZVNFeXeuRbG+E9VrxLKure1PGBUnWx+gV/RoO1kf9HH/NMBLm1H97HQnJF7Y0ScyDEtjPLAvE
	V048k/psQFgLg1mAraIJMav+QS52mCVKJx62vvCQdhiO4+D2D7RrRaigMWjqtP7POqVs3rJXn8ggE
	tSjKb0VBkHhHMrZSIMbkejipudxG0LE8h4jNgTuKvq8gMl6gpaRjNpXSL+5Co4aE6fVV+i8T2J4Wj
	uVUYAXMS2wAe+0vGmVjxqXa1ZaJKe6z40atRj46/FE/tozKmKfkkU1YY7T+v/AKXq3soz6rfJX+QV
	jTWC7NWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPBM-00000008QuA-2sJz;
	Tue, 01 Dec 2026 14:50:12 +0000
Received: from mail-ed1-x546.google.com ([2a00:1450:4864:20::546])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPBI-00000008Qqn-0VuQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:50:11 +0000
Received: by mail-ed1-x546.google.com with SMTP id 4fb4d7f45d1cf-6b897016acbso4697006a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 06:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136606; x=1796741406; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6f0cNShyzn1ZLMvyng56fxFzctqWgfbfU7fnYIQfIYw=;
        b=hJ/UQhDKbCP4FhtemxbJ+hqDAliKaXS9ETyDU4pyOmuIV4YU02gsIl2w5pkRbQ1fJE
         WmiccIIW4O0MGzTYmwINWz9U8tqgG1tvYE4he6vPLTA4KP3FjD1S2nZkxe+fJw7yYZ1g
         RmcOovrskH8M1Ix56oZkb2qZ6vmGwYTzeRQRDq+xBvaDNIN7gnzpCwSpUchqpgkf0SpX
         elYmHgVTDKxCP+JHLECFvE1vqgSdlAqv1GyUoRE6EKVdDcezHJYWx2iTntP4pwiFPQp0
         bejqyIFr5Z2Ns+n74l5ejv1er7gGvo9EpiIl4Mdg375XjuniolhGkmnK/GqQT6VbxRSR
         hHhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136606; x=1796741406;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6f0cNShyzn1ZLMvyng56fxFzctqWgfbfU7fnYIQfIYw=;
        b=X05wj70PZ+BEyi1+HMagKhL/grc6EEFRku2eOTwBWg7atTnWa2LVYucnJ5Isp7K+Bi
         CTAo2Ju3/DaYybAqo8vkOSOMPwcKLmEG+z3fa298d7mtTI8e9nsLsNDe2G90qTsKb+9O
         Z8aGPAKw/c0/cnX9a8AJXq/IvTnrogxwxwdTzRBMGNKPSq9LPXknzgEv7vpRQ4w+NGSb
         LitMtbjXDapJ2rEPgRtEJYicjm3v1c1s5JEBj7J19rrrrukhtEJFYxLBSgP0uB786WqC
         7K72B7IaYnJu7W40Rh1r24nyX+HfBWtp5iK5uh0vfSlDQ9UP+81ljheunKwd6mj2h3sw
         EKtQ==
X-Forwarded-Encrypted: i=1; AL+hErEz/BSUYemV858tCXio9bSRNHEtlOHdxXrw1PuNJykSQtQkzbhjscC5VY7W71Zh2MCBOassQZbrNv+fDSBtFuY+@lists.infradead.org
X-Gm-Message-State: APuU4Z9Ajijq9Y+wYmsgQq1YWCe1KPW3j6HE7PRWbdOmD7Ss2zDhR/Un
	5kHqF1cnZQrCRchOWZNUsFdTPFfmXbdMcZjFKJ39Sxs4NC3elRRI8YGu0mchbO6zrifvIpu0wv7
	E/g==
X-Received: from edev2-n1.prod.google.com ([2002:a05:6402:a2c2:10b0:6bb:ea25:c0b])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:51cd:b0:6ba:447c:5b72
 with SMTP id 4fb4d7f45d1cf-6ba447c66f8mr28669264a12.38.1796136605528; Tue, 01
 Dec 2026 06:50:05 -0800 (PST)
Date: Tue, 01 Dec 2026 15:49:19 +0100
In-Reply-To: <20261201-mte-page-api-v1-0-5e38d19462ea@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-mte-page-api-v1-0-5e38d19462ea@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-api-v1-3-5e38d19462ea@google.com>
Subject: [PATCH 3/4] arm64: Introduce mte_tag_page[s]()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_065008_174783_EF839EA6 
X-CRM114-Status: GOOD (  14.04  )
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

The MTE ISA provides two fundamental categories of bulk operations:

  1. setting allocation tags (DC GVA, STGM, ST2G) and
  2. setting allocation tags while zeroing data (DC GZVA, STZGM, STZ2G)

such that it is natural to have 2 core C primitives, one for each.

Introduce the former, with support for arbitrary tags and multi-page
ranges, implemented through the reworked mte_clear_page_tags() asm
routine, with a C wrapper for argument prepping.

Provide a single-page variant, mte_tag_page(), for convenience.

Define a temporary compatibility wrapper for mte_clear_page_tags().
Note that the new name is now more consistent with PG_mte_tagged and
related helpers set_page_mte_tagged() or folio_set_hugetlb_mte_tagged().

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 26 ++++++++++++++++++++++++++
 arch/arm64/include/asm/mte.h         |  1 -
 arch/arm64/lib/mte.S                 | 15 ++++++++-------
 3 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index 5da9c6433fb8..f66e606969c8 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -10,4 +10,30 @@
=20
 #include <asm/mte.h>
=20
+#ifdef CONFIG_ARM64_MTE
+
+void __mte_tag_page(void *p, u64 t);
+static __always_inline void mte_tag_pages(void *addr, unsigned long npages=
,
+					  u8 tag)
+{
+	u64 tags =3D 0x1111111111111111ULL * tag;
+
+	do {
+		__mte_tag_page(addr, tags);
+		addr +=3D PAGE_SIZE;
+	} while (--npages);
+}
+
+#else /* CONFIG_ARM64_MTE */
+
+static inline void mte_tag_pages(void *addr, unsigned long n, u8 tag) { }
+
+#endif /* CONFIG_ARM64_MTE */
+
+#define mte_clear_page_tags(p)		mte_tag_page(p, 0)
+static __always_inline void mte_tag_page(void *addr, u8 tag)
+{
+	mte_tag_pages(addr, 1, tag);
+}
+
 #endif /* __ASM_MTE_TAGGING_H */
diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index ff3d78329be0..3d98d5b8768f 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -18,7 +18,6 @@
=20
 #include <asm/pgtable-types.h>
=20
-void mte_clear_page_tags(void *addr);
 unsigned long mte_copy_tags_from_user(void *to, const void __user *from,
 				      unsigned long n);
 unsigned long mte_copy_tags_to_user(void __user *to, void *from,
diff --git a/arch/arm64/lib/mte.S b/arch/arm64/lib/mte.S
index 5018ac03b6bf..2bd59b877ab6 100644
--- a/arch/arm64/lib/mte.S
+++ b/arch/arm64/lib/mte.S
@@ -24,17 +24,18 @@
 	.endm
=20
 /*
- * Clear the tags in a page
- *   x0 - address of the page to be cleared
+ * Tag a page.
+ *	x0 - page address
+ *	x1 - tags (pre-populated for every granule in a GMID_EL1.BS block)
  */
-SYM_FUNC_START(mte_clear_page_tags)
-	multitag_transfer_size x1, x2
-1:	stgm	xzr, [x0]
-	add	x0, x0, x1
+SYM_FUNC_START(__mte_tag_page)
+	multitag_transfer_size x2, x3
+1:	stgm	x1, [x0]
+	add	x0, x0, x2
 	tst	x0, #(PAGE_SIZE - 1)
 	b.ne	1b
 	ret
-SYM_FUNC_END(mte_clear_page_tags)
+SYM_FUNC_END(__mte_tag_page)
=20
 /*
  * Zero the page and tags at the same time

--=20
2.56.1.839.g22a8290db9-goog


