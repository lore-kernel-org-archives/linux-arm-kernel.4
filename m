Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB78606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MOGOsyVL;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fEqrpsyw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j7ugyVao8+HVZJovQREWNt1Cl5hl+XA5iFToY5TVMlM=; b=MOGOsyVL9n3RvcGwNu1blpWzcm
	m4IGnYR1sCdfe0Lp85r50MjnF7GY4U/5hud4yMcDwS3Oo2tMzM+m1hLAki6IjFDxJ9LtsGWknjX73
	ZNyW1oaI3kakQDYcCh8ECOPFQhvwl7pQQQNckqlaaQm386W7zBV7mP5UdMZ4Hucdm+rpapvkbxOuq
	QDtokroFHGG9E5gE25k3iMyRidjHbpvLbtWZif96JHOxSQTPUWmR/9doXBg/bvr1/7DRVaVxJ2ppW
	UnpPxdXd9ZukQsstHGLaCZAAO9nCiJG5FiBmx5ov9LJ8pA8KHOXCxK8WP9o0vE9dtD8m5e5G3lK3H
	rckRhfNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Yq-00000001qbv-2KlI;
	Fri, 11 Dec 2026 19:45:44 +0000
Received: from mail-ed1-x545.google.com ([2a00:1450:4864:20::545])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Yh-00000001qVX-0Oqr
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:45:36 +0000
Received: by mail-ed1-x545.google.com with SMTP id 4fb4d7f45d1cf-6ba810fb848so851009a12.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018332; x=1797623132; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j7ugyVao8+HVZJovQREWNt1Cl5hl+XA5iFToY5TVMlM=;
        b=fEqrpsywQ/k5iPPzs5yAEiyjXYFHQFPziFaQjOG0ae3R0Mggnv7U6NpYn7X9BBoLVX
         aF/Ihf4SF74xHuxK1yqXpDkiwibXVeaz6H7oKqlgKZ5ZlQWv1JznHXj6vSD2YE0nFP1x
         Lv+ClVVmrEenOpRecg6PCCe5Om1PZSf3HdYHNdCbnQ4wb0poB2/OVhLnF7PhZyIWQALF
         QQPsEaz7/HCjePApTER4nOqrh6soiewKLJZPc6D9bUb4z4giBa7OkFQk0QMEzNeE2CBD
         wkiurxeDoEf3dUkcLhk60DV/A0w5ZiTTmA8GDBSFK9YMXKB5WtmW53S/QzG/mfgeBcmu
         ivBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018332; x=1797623132;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j7ugyVao8+HVZJovQREWNt1Cl5hl+XA5iFToY5TVMlM=;
        b=qveYmbA6NAspA+4Evxpmayn1knRfTjYnv87zti/deXo+dc1v2i37MmcY3uVYSMAvKy
         hT5plGWwsmGXildnSEyhB1wwktub7XdcM2N3fHzq/8xi1uIXLiTtUwm+j+E0geJLkx9d
         eY58E+M0uj4tEJm7V+iicGXB+HZ7chjb/d+/UYxYYk3Sfbc5RbNzRtgrFes2cXi7XoF8
         BJ6KGpwcPXg0gSnHzq7SaS1yw6jZriScKWJ9/mTfGEc/GE666tz/PN61qNJzX5HXtUht
         CheNeh0972lhiQ+ikuK+kiEibRNH/rWyb6N2cq0bz9lu0wDUmUjsLBkLDVjzdb6VCQo3
         rM3w==
X-Forwarded-Encrypted: i=1; AL+hErEhKd4asf3/NWUlDp4qGPVE+3q0vldg1Aiodoy0i4DP4FCnCXxxv7mvaY4Xxmlq6EQV5kVgEPCeH3Df0fYE83/V@lists.infradead.org
X-Gm-Message-State: AB4q+uFliTKNiItSYp769MA409lVFSQwgZC5G/t+rrWm0YYyhJ6Q0cdI
	D58gVn8V6mx+gR69CtFrkdMjxqUHqtaudC/7QFhQrAIz4lbnqUVga19RxdUOt/Tm3g6ZreaiMJz
	6KQ==
X-Received: from edcpr5.prod.google.com ([2002:a05:6402:c1c5:b0:6c3:6a2:5776])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:239b:b0:6ba:7be9:ad85
 with SMTP id 4fb4d7f45d1cf-6c16c7bd1ebmr1654169a12.29.1797018332410; Fri, 11
 Dec 2026 11:45:32 -0800 (PST)
Date: Fri, 11 Dec 2026 20:45:13 +0100
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-zero-thp-tags-with-data-v1-4-7503207c0d31@google.com>
Subject: [PATCH 4/4] mm: Zero tags along data on anon PMD THP alloc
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
X-CRM114-CacheID: sfid-20261211_114535_160337_0A596891 
X-CRM114-Status: GOOD (  13.26  )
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

On arm64, vma_alloc_anon_folio_pmd() deals with VMAs with PROT_MTE by
first zeroing them with folio_zero_user() (unless init_on_alloc=3D1 or
init_on_free=3D1), and then relying on set_pmd_at() calling
mte_sync_tags() to zero the tags in a second pass.

Instead, follow what vma_alloc_zeroed_movable_folio() does for order-0
by allocating the folio with (__GFP_ZERO | __GFP_ZEROTAGS) and letting
user_alloc_needs_zeroing() skip folio_zero_user(), since both tags and
data were zeroed in a single pass during allocation. The tag-only pass
is later skipped during set_pmd_at() because the folio was marked as
already tagged.

This also covers huge zero folio CoW, through do_huge_zero_wp_pmd().

Note that the way folio_zero_user() carefully clears data such that the
faulting page is more likely to be warm in cache on user reentry is now
lost for PROT_MTE folios. However, it's unlikely that much of that
effort was left since mte_sync_tags() already traversed the whole folio
in address order.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/huge_memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 5d3abfbbaa27..78a65e5fc485 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1352,6 +1352,9 @@ static struct folio *vma_alloc_anon_folio_pmd(struct =
vm_area_struct *vma,
 	const int order =3D HPAGE_PMD_ORDER;
 	struct folio *folio;
=20
+	if (vma_can_zero_tags(vma))
+		gfp |=3D __GFP_ZERO | __GFP_ZEROTAGS;
+
 	folio =3D vma_alloc_folio(gfp, order, vma, addr & HPAGE_PMD_MASK);
=20
 	if (unlikely(!folio)) {

--=20
2.56.1.987.g2ec0ab4260-goog


