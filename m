Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53CF606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=innZ45DV;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oTSecucH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xNkCqIy9lFIld/v3JCeJp689DCWLRUyxuB6QlQmVCdA=; b=innZ45DVgeBdE1mj/jxkCrmb+p
	EJrH7bQ/HfQ8b6k1K5NThcRw4Qlub52hXxrQ0UeSJywH5DUu0Mp1WtOaVaRpEJSJT059j/YQ7SzoJ
	C+SI/COd/dngjkiy5xTjc2gtqLUxjxmuFTkK39YLsYNmSB0QIepQFegXFy01UysHppvq2hebwhvUk
	zvzPsssBrBUQiQp8Pg3XPpjAUSwUc0g6DMyaOuXbj7sPTySOAMjX856gVVIY6D4kklTnZXa7qP4jl
	8TTOdVbcILI0rq7VN4RPVJSgkhb5rHvKorA4Qpcdwk66cMOe8yUzP0mFcMhrONpPdTbfIRlp14lhg
	llIiquGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPHf-00000008S5L-3qCR;
	Tue, 01 Dec 2026 14:56:43 +0000
Received: from mail-ej1-x645.google.com ([2a00:1450:4864:20::645])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPHc-00000008S26-1Hdt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:56:41 +0000
Received: by mail-ej1-x645.google.com with SMTP id a640c23a62f3a-c505eecba6cso898007766b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 06:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796136998; x=1796741798; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xNkCqIy9lFIld/v3JCeJp689DCWLRUyxuB6QlQmVCdA=;
        b=oTSecucH5mq2uvOP3WxzCGYjvhSf06dBCODN6DFU+CkH+lchI4OYtFvm7Y415baZRa
         xBYw5XFDDcGw13WklK3besyQG5/FxaGDoBvdg9LKLbYQ1+spupx0XgigI5x16X7Le2w7
         D+4NjiDTB1Z2OTdCPbG8we6ILScAeHIL5u3urlDcU5fDfiCBtudDvlhsUFPJ59/poMeA
         9PaNhfmLqLXS8Lzn+pjflvp+qHmHFdIWskuTQhnG6zptmM8JDCwr2ExMttEOdfUzKXXy
         j0lZc1S9OB+b5jkiaX50PTIqnxq46LP9IALq/Z3kfVGW/O/yBIbfjDrbMi7PjeHiV5qs
         c3AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136998; x=1796741798;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xNkCqIy9lFIld/v3JCeJp689DCWLRUyxuB6QlQmVCdA=;
        b=QwSJtUZgj9d4/xJjtloN2wUm7dx6XLzimurGCgO1OoetqggXqVKuHEJtDQvpw2ty5h
         PKRJmvA53ALf2EufA1KtMBmyRI6sj+qgJVyORrKFAphMETPx3f31/laJwOMJS5xlOtHL
         B2AKQV4rhedwFqHaeT8MuPzs/6esBM4AcJsvDC6r2nFofEelsdcEgjs5nJuh5bUMrfDq
         8YpmspuK+huHRYTAEDHG18q3iruFxA+/6YRUvzNIuGTf9oyqlE2wAO6VQzhwSIv/VFSC
         ytQ+5+JQb/h1h1oph+bh05L94ZPFPhXWGk3pbS9FTGgP1Szyn7s/79FzMLVSE8UJuJL+
         7UUw==
X-Forwarded-Encrypted: i=1; AL+hErH+4SfIVG1CQdVmQZk74v5L0PUDQR1D4c+3c9wxRa4mzEyTIzs1f2IYB6Zhh80kMFaroqkYeTWUN0Gt8d04cusY@lists.infradead.org
X-Gm-Message-State: APuU4Z+SBeIaWet6qvLxeAZi+yuaqduMq30zjSynr7xSN3gTYtfcuKwc
	UA5Z4QjhlE28iO1wW+GSNiBxEmcCMUYlOWlPENFOSQNwWNeSfe1fF3aDbL2+iYDmoHDFdJnDnO6
	dsw==
X-Received: from ejcfz40.prod.google.com ([2002:a17:907:95a8:b0:c50:519f:2852])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:96a0:b0:c51:3cf8:7d07
 with SMTP id a640c23a62f3a-c513cf87f18mr2816586766b.29.1796136997476; Tue, 01
 Dec 2026 06:56:37 -0800 (PST)
Date: Tue, 01 Dec 2026 15:56:24 +0100
In-Reply-To: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-mte-page-helpers-v1-2-5aab4a7a7ebc@google.com>
Subject: [PATCH 2/3] arm64: Introduce mte_tag_[clear_]folio()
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
X-CRM114-CacheID: sfid-20261201_065640_377863_49C61FC7 
X-CRM114-Status: GOOD (  13.37  )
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

Add mte_tag_[clear_]page[s]() wrappers for struct folio *. This should
prevent issues like what commit cbf47fe57a56 ("KVM: arm64: Clear the
whole hugetlb folio when sanitising MTE tags") had to fix.

Use this API in place of the other ones where beneficial.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/include/asm/mte-tagging.h | 15 +++++++++++++++
 arch/arm64/include/asm/mte.h         |  4 ----
 arch/arm64/kernel/mte.c              |  7 +------
 arch/arm64/kvm/guest.c               |  2 +-
 arch/arm64/kvm/mmu.c                 |  2 +-
 5 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/include/asm/mte-tagging.h b/arch/arm64/include/asm/=
mte-tagging.h
index 112ee5f3fe86..0b429f8104f7 100644
--- a/arch/arm64/include/asm/mte-tagging.h
+++ b/arch/arm64/include/asm/mte-tagging.h
@@ -67,6 +67,21 @@ static __always_inline void mte_clear_highpages(struct p=
age *page,
 	mte_clear_pages(page_address(page), npages);
 }
=20
+static __always_inline void mte_tag_folio(struct folio *folio, u8 tag)
+{
+	mte_tag_pages(folio_address(folio), folio_nr_pages(folio), tag);
+}
+
+static __always_inline void mte_tag_clear_folio(struct folio *folio, u8 ta=
g)
+{
+	mte_tag_clear_pages(folio_address(folio), folio_nr_pages(folio), tag);
+}
+
+static __always_inline void mte_clear_folio(struct folio *folio)
+{
+	mte_clear_pages(folio_address(folio), folio_nr_pages(folio));
+}
+
 #define mte_clear_page_tags(p)		mte_tag_page(p, 0)
 static __always_inline void mte_tag_page(void *addr, u8 tag)
 {
diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
index d84f12f20277..c63a077f50ca 100644
--- a/arch/arm64/include/asm/mte.h
+++ b/arch/arm64/include/asm/mte.h
@@ -92,7 +92,6 @@ static inline bool try_page_mte_tagging(struct page *page=
)
 	return false;
 }
=20
-void mte_clear_folio_tags(struct folio *folio);
 void mte_sync_tags(pte_t pte, unsigned int nr_pages);
 void mte_copy_page_tags(void *kto, const void *kfrom);
 void mte_thread_init_user(void);
@@ -122,9 +121,6 @@ static inline bool try_page_mte_tagging(struct page *pa=
ge)
 {
 	return false;
 }
-static inline void mte_clear_folio_tags(struct folio *folio)
-{
-}
 static inline void mte_sync_tags(pte_t pte, unsigned int nr_pages)
 {
 }
diff --git a/arch/arm64/kernel/mte.c b/arch/arm64/kernel/mte.c
index f39f1025a5e9..fef26b574106 100644
--- a/arch/arm64/kernel/mte.c
+++ b/arch/arm64/kernel/mte.c
@@ -37,11 +37,6 @@ DEFINE_STATIC_KEY_FALSE(mte_async_or_asymm_mode);
 EXPORT_SYMBOL_GPL(mte_async_or_asymm_mode);
 #endif
=20
-void mte_clear_folio_tags(struct folio *folio)
-{
-	mte_tag_highpages(folio_page(folio, 0), folio_nr_pages(folio), 0);
-}
-
 void mte_sync_tags(pte_t pte, unsigned int nr_pages)
 {
 	struct page *page =3D pte_page(pte);
@@ -51,7 +46,7 @@ void mte_sync_tags(pte_t pte, unsigned int nr_pages)
 	if (folio_test_hugetlb(folio)) {
 		/* A hugetlb folio is marked tagged as a whole, so clear every page */
 		if (folio_try_hugetlb_mte_tagging(folio)) {
-			mte_clear_folio_tags(folio);
+			mte_tag_folio(folio, 0);
 			folio_set_hugetlb_mte_tagged(folio);
 		}
=20
diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index fc6d067b97ef..78020e1abaa8 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -1065,7 +1065,7 @@ int kvm_vm_ioctl_mte_copy_tags(struct kvm *kvm,
 			 */
 			if (folio_test_hugetlb(folio)) {
 				if (folio_try_hugetlb_mte_tagging(folio))
-					mte_clear_folio_tags(folio);
+					mte_tag_folio(folio, 0);
 			} else {
 				try_page_mte_tagging(page);
 			}
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index e532ddb03963..f5e758d28b89 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1620,7 +1620,7 @@ static void sanitise_mte_tags(struct kvm *kvm, kvm_pf=
n_t pfn,
 	if (folio_test_hugetlb(folio)) {
 		/* A hugetlb folio is marked tagged as a whole, so clear every page */
 		if (folio_try_hugetlb_mte_tagging(folio)) {
-			mte_clear_folio_tags(folio);
+			mte_tag_folio(folio, 0);
 			folio_set_hugetlb_mte_tagged(folio);
 		}
 		return;

--=20
2.56.1.839.g22a8290db9-goog


