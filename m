Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9445D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MqTLRWbQ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WNViewfu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NO1p0i5mkTSMW7XTRejeiBeemHlxMAd+0Zx3UqPcnWs=; b=MqTLRWbQMwebhJBSi6AkoOyUlX
	KGYmCaCMMBEY9Okl1JDfEVVyJyt0C7qet1C4/8Po6WjQHjVyvDcqevyztafxBfMM8juoQ/5na6Ix7
	IKXXt/2SpgPJH8vOZ917TJk449XLh/Vjl6ktYm5FJReSteXc7BMIWpRO45BEgeFzvqVE1Sn2+KTNR
	XI2Zd8jcWkFhUSc8TMCtwv7PygNELPLeRsP6oTEJJagMDgOEf6UCQBYTkRO8Ton88jm79NkoWooAS
	Es1/nBcsrcGa+NHcnn4bcuRhrpyXV7BPskmb58Hw7dzF67hPCIQb3wP1Mm8jrKntbD1s/frAWEcCI
	81ZvRW3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Yq-00000001qbe-1k0G;
	Fri, 11 Dec 2026 19:45:44 +0000
Received: from mail-ej1-x646.google.com ([2a00:1450:4864:20::646])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Yg-00000001qUw-0izk
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:45:35 +0000
Received: by mail-ej1-x646.google.com with SMTP id a640c23a62f3a-c514c051a65so146078066b.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018331; x=1797623131; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NO1p0i5mkTSMW7XTRejeiBeemHlxMAd+0Zx3UqPcnWs=;
        b=WNViewfu0N4M+E7jfJjkziiY3Fd9kUn1KtpStw2mr+uiXNIlIoxvqegrB7aEzvPRdA
         GKV77QruyzxN+2RK9yB1iiK7I3mmx0v9KofaJ8u+qF7Vx0NC8Kzz3ELpbxeD3ai3dq1h
         C7X22+pnIZugEtgT6e0fAaSIEWXs/WGrNX9VlrcbRAHTWwN80gY0rdb1sZCN2RQCt1Q8
         syXg0yqiibVPD5k5vRgK8h9S3g/WQ4VWlOMFb6Rg4PDQJb06Rnj8G3/9hO32EOoX7bmK
         oSXidvjraaC4BwOwzyiH1HaWbIRKCGET6kO9SG8lLFis710SDhXRSWqj7jzz7uhAUt9y
         ZmFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018331; x=1797623131;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NO1p0i5mkTSMW7XTRejeiBeemHlxMAd+0Zx3UqPcnWs=;
        b=1pLvyfaOpzLkuBdR7MC3CSJ1U1UuzISTDLHO+Dj09naJYzDsdHEwtRuxTDpNTEhxeH
         /X7UvxbA3ICKflb2COQ/YpQar0cEoh+o+MDXcK4q/Y4nUgHbVCkVtHGuaIez4pXa4ly/
         1rIpOBLfy9S8uVnCxjS+qulHtR84pccuBK8glCaXNgK5IUIyV5k5RAkEOqoUwua9M43Q
         CVrxs2rr/+kBHhtZDiYqK5lRVhmxGhCVxAWANqLwweOhEmMAP8UuSrCiTSr5/CtYgKiU
         /6CZa2/BkdEXKrAltvzKQ+4lf27QzKJ3kF8dZiRgT3XctrG4hybEQ7xWGo/tUMHskaE/
         fV/w==
X-Forwarded-Encrypted: i=1; AL+hErFzSE1ot+SR02Zhe980tFfZXkN8rajXgY2ruvGMydwCptidMVf6QqVP1Ts0RacIufibagYo36dpJTRKTGxgCIVy@lists.infradead.org
X-Gm-Message-State: AB4q+uHxlHV7OjfPhNPFdGRWalgeCFp59sjL4GSWV5TQRmopLkbQ9d6/
	b5+tuKQHZrXyYqxQP7asrBmM4gF1A17t9AwID0a8oCTbEXQIJy5IQAP2G9dUzTsIX67Z0k1WRry
	qvQ==
X-Received: from ejbqt4.prod.google.com ([2002:a17:906:ece4:b0:c33:12e4:e7d0])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:1b21:b0:c55:6e5d:5972
 with SMTP id a640c23a62f3a-c55d154ce00mr242573466b.44.1797018331300; Fri, 11
 Dec 2026 11:45:31 -0800 (PST)
Date: Fri, 11 Dec 2026 20:45:12 +0100
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-zero-thp-tags-with-data-v1-3-7503207c0d31@google.com>
Subject: [PATCH 3/4] mm: Zero tags along data on anon mTHP allocation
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
X-CRM114-CacheID: sfid-20261211_114534_237461_9E4AE341 
X-CRM114-Status: GOOD (  14.51  )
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

On arm64, new PROT_MTE mTHPs are first zeroed by folio_zero_user()
during alloc_anon_folio() (unless init_on_alloc=3D1 or init_on_free=3D1)
then have their tags cleared by mte_sync_tags() during set_ptes(). This
is wasteful and can be folded into a single pass.

To do so, use the newly-introduced vma_can_zero_tags() helper to detect
PROT_MTE folios and allocate them directly with __GFP_{ZERO,ZEROTAGS}
and skip folio_zero_user(), which has become unnecessary. This matches
the existing order-0 folio flow from vma_alloc_zeroed_movable_folio().

As post_alloc_hook() marks the pages as tagged after its single pass
clearing data and tags, mte_sync_tags() skips the second pass.

Note that the way folio_zero_user() carefully clears data such that the
faulting page is more likely to be warm in cache on user reentry is now
lost for PROT_MTE folios. However, it's unlikely that much of that
effort was left since mte_sync_tags() already traversed the whole folio
in address order.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/memory.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index 19b689889455..0d1718006119 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5497,6 +5497,10 @@ static struct folio *alloc_anon_folio(struct vm_faul=
t *vmf)
=20
 	/* Try allocating the highest of the remaining orders. */
 	gfp =3D vma_thp_gfp_mask(vma);
+
+	if (vma_can_zero_tags(vma))
+		gfp |=3D __GFP_ZERO | __GFP_ZEROTAGS;
+
 	while (orders) {
 		addr =3D ALIGN_DOWN(vmf->address, PAGE_SIZE << order);
 		folio =3D vma_alloc_folio(gfp, order, vma, addr);

--=20
2.56.1.987.g2ec0ab4260-goog


