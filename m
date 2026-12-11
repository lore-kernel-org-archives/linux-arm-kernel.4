Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E35606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F9MBOjfC;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fB/033l9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VTYm5zByGyFerss4PzUF/32O/kW4TyTAHcRIT2ppFZU=; b=F9MBOjfCWND7BsVt46uCgf68u4
	EIPLcEcncUtIgaZ+amaBd/5zkLpO+IK5zyTaNh3OxEBNBb6NHe842uRDakWRvXMaAUhf/cvd5BUlq
	iPnJVry+j0OJocPWSvWUQDmzmyLmKk4065Py7ATObmcdByaqjIcx5BM4houeYo3xSCabmRWYjggTy
	ainIXN748FKtlwYdOOgsJiGa7dftVKtyh1pkiy9cD+24TeGkWE8Nrl7FLXFHlfCunEAehXDZ6s4Mm
	Ew14wmNDHJpVFJRNIFPPxiyxgv5GoqZ9ptyRg5Opy5nMTTYXoAn5VeKdSPX9XVmK9NPcMKzKwj/hq
	K0ebSQRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Yq-00000001qbQ-0xtc;
	Fri, 11 Dec 2026 19:45:44 +0000
Received: from mail-ej1-x648.google.com ([2a00:1450:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Ye-00000001qUf-3e4x
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:45:33 +0000
Received: by mail-ej1-x648.google.com with SMTP id a640c23a62f3a-c5596c1c291so87598366b.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018330; x=1797623130; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VTYm5zByGyFerss4PzUF/32O/kW4TyTAHcRIT2ppFZU=;
        b=fB/033l9gPs6SEV4GtN2k2zBoEtqhyTw6o5/fUbPfdC99WecQkG3Y/UfrpvsRYZxss
         XUFsl+adXoGCVyynXq+7yfLP9prTNMcnGwKUxFOmQsjGmGUo1vUhOflzR0c0wN1M545L
         BZkbfXm7UNgO0gqxtPLL6hQ5rd/VVWcXVuwJFkb/DxNV05Dxm++mYMqkJrEa+QYuI7Ot
         Ed4MTb0VFOSCpAYWEA7CV3wePeXB4yc5gKdjetxqn+mxO0rdNeFcKy9/+XPUrt0Wu4vr
         cftEJN2G6t28QDBCxZmF0vfwzaLqhFxbaZLzZv9GJH20LFY6k9pCUP/I0B9rj6fKMAdU
         bgZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018330; x=1797623130;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VTYm5zByGyFerss4PzUF/32O/kW4TyTAHcRIT2ppFZU=;
        b=EZfiCzdb2P9wmATWD28H7pz22JqeC2qDZIN4GPGqd6mkS6tKgWcnpsVlf7QGGTyG9N
         aeVaRqs7PI97/CCimXypCcUa2+0zw/oRYv0RUJc3T/VwhERiQdgLYoHAaNOBY05jiXW5
         HLdabkFEVqyNiTSnQDEOoZzewIR0LjboOCKMq/wBTS8DOobDje0FK2+Vb3EP/6mQUnD1
         kAz14wPLkbJKlpAfi74nWu365j+pM3aPaOOoTsjRazXw4TFF2JKQlRly9TrZbqV/1zoe
         pa6mJ6Wh2CTCnooJEBnkIYfBwwUem/DKLNPl9ILzbetXsXbxhDfxaJe8LL1aXATToY8V
         ZXCg==
X-Forwarded-Encrypted: i=1; AL+hErFacngEqWt86UfXaucp/PRBHNOdy2bD9+EwgKP2OQ6uDGv0mE73uCVwWj6eZmgRfad8Io/HjZV/I0IVmag2X4+I@lists.infradead.org
X-Gm-Message-State: APuU4Z+06VqJnDxDDms3zctdH4AL9qSXOYkqUonHcN7OIMyoyx1TH5PT
	0MRAEzdMDII7loRc7PfTNwDH2TyxCvqnWG53h7V23FrkUsrLNx+WH61qZy+7rQduJq6hG/y1OJM
	4Ww==
X-Received: from ejbhg24.prod.google.com ([2002:a17:906:f358:b0:c54:58b9:3ce4])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:1b24:b0:c52:bd88:642d
 with SMTP id a640c23a62f3a-c55d1155016mr300328266b.22.1797018330146; Fri, 11
 Dec 2026 11:45:30 -0800 (PST)
Date: Fri, 11 Dec 2026 20:45:11 +0100
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-zero-thp-tags-with-data-v1-2-7503207c0d31@google.com>
Subject: [PATCH 2/4] mm: Introduce vma_can_zero_tags() abstraction
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Hugh Dickins <hughd@google.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Mark Rutland <mark.rutland@arm.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Samridh <samridh@modal.com>, linux-mm@kvack.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_114532_921531_A0CC8543 
X-CRM114-Status: GOOD (  14.31  )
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

On arm64, vma_alloc_zeroed_movable_folio() passes __GFP_ZEROTAGS to the
page allocator for VMAs mapped with PROT_MTE, so that post_alloc_hook()
zeroes the allocation tags of the page along with its data. This is
faster than zeroing the data at allocation and then the tags later.

Unfortunately, all other mm paths still use the 2-pass approach and
result in suboptimal clearing of Normal Tagged Memory page ranges on
arm64. Since those are arch-agnostic code, they shouldn't directly test
VM_MTE like vma_alloc_zeroed_movable_folio() does.

Therefore, introduce a helper that abstracts away MTE but carries the
concept of "tags" and the idea that those can be cleared along the data
of the tagged pages, so that shared code can call it in future changes.

Default to an inline 'false' (since '& VM_MTE' is '& 0' on non-arm64),
letting the compiler optimize it out when building for other archs.

For now, use it in the only part which clears tags on allocation, the
aforementioned vma_alloc_zeroed_movable_folio(); no functional change.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 arch/arm64/mm/fault.c | 2 +-
 include/linux/mm.h    | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..efe8aa5fcbdf 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -1051,7 +1051,7 @@ struct folio *vma_alloc_zeroed_movable_folio(struct v=
m_area_struct *vma,
 	 * point of allocation and page zeroing as this is usually faster than
 	 * separate DC ZVA and STGM.
 	 */
-	if (vma->vm_flags & VM_MTE)
+	if (vma_can_zero_tags(vma))
 		flags |=3D __GFP_ZEROTAGS;
=20
 	return vma_alloc_folio(flags, 0, vma, vaddr);
diff --git a/include/linux/mm.h b/include/linux/mm.h
index c7d4128102da..e61bec947e33 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1601,6 +1601,12 @@ static inline bool vma_is_accessible(const struct vm=
_area_struct *vma)
 	return vma->vm_flags & VM_ACCESS_FLAGS;
 }
=20
+/* Indicate if the VMA supports its tags being zeroed during allocation. *=
/
+static inline bool vma_can_zero_tags(const struct vm_area_struct *vma)
+{
+	return vma->vm_flags & VM_MTE;
+}
+
 static inline bool is_shared_maywrite(const vma_flags_t *flags)
 {
 	return vma_flags_test_all(flags, VMA_SHARED_BIT, VMA_MAYWRITE_BIT);

--=20
2.56.1.987.g2ec0ab4260-goog


