Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4149E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=THij51BB;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I+vZ0UF2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mGrWk+4ii4q9QIlIZG70oZbVQUwO1Uu9f0yqnY75FlE=; b=THij51BBvR2GggEQ7Ea6NKXaf0
	6saiWjjKoBeC3ce6Nq0wFMD+/V4d18whe5mRb+H/e4Sm6SYHvOxroG/pR+3fR035tjRYHgdb6R7vo
	kp1bJOgSa7PZecF7jnn/hOPVy7ZRDzT4dHlU+pUmbgJNSefUVQFcz8vNkCQyZAcEhrArrw5GSbVtG
	gpGzm/UG0t+SFOkHuizpQzmmzf36fJHzBB8CqRvCj/6M6VltIVuHPY4JNBDar4d7fMM4B3Lwusm1n
	Tl0lp44mfUSwFAclSoh/w0ke/tXTsvQ2UXwylzB8620NExO3h+z5elf3va9/OTar9LlMXxLMdjZ6g
	4g6e3OIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Yg-00000001qVp-04g2;
	Fri, 11 Dec 2026 19:45:34 +0000
Received: from mail-ed1-x547.google.com ([2a00:1450:4864:20::547])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Ye-00000001qUa-0dnV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:45:33 +0000
Received: by mail-ed1-x547.google.com with SMTP id 4fb4d7f45d1cf-6ba91bdc511so1535976a12.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018329; x=1797623129; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mGrWk+4ii4q9QIlIZG70oZbVQUwO1Uu9f0yqnY75FlE=;
        b=I+vZ0UF2JtyosPZACpyDZtQgvYtO3NIuVo+GhwwKlPg0AD8yxaHP2kV6u9qTkB/INV
         387ZzP/cvJzpYBuPLrs54ydsGOYe/QLFpA+oAyjPzHddZCtWeVaCFm1OMIn6L9u9QH7A
         0l2F97nd8GC84F9TFz3em47YvRxb0V1BEidvfg5vaiktWDphqg1TZGrpVuGt13pQrnD1
         FAzfUjd5AIGf0KXPEqXWPCvcNBHIfwnK8z3F1te/kl9499B73nz32CK2CXmAPKw08+9p
         y8erqVO488Lcf/N9IasR4eoX2xitfiwPSW8n0AHAAYlMGwd7GdxmeXN89o76yeCi7OMO
         vOCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018329; x=1797623129;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mGrWk+4ii4q9QIlIZG70oZbVQUwO1Uu9f0yqnY75FlE=;
        b=up+nhiQsT//JbfnI+fDuqWULEUNHjD4/NLxjx6cAgpwqLKLAB62ON76o9eXmVDgzdo
         K1qnfuS0YVtej1Sje1rMQs+ng8Ip4CKZ7g+MvpmzjBqYExGuyyBEDzgrmAfHWRTmYHb6
         8Gph15tW+n1BmolMkF2hC2o9ysVyjGANK6sgTAxSqscBnEfGsoTKPnHRSnoHyOSAqBlO
         /ZLCoi/iiKU+NN2H/nObLaTcXpnKPcP6jAP18o15mfsD/0IfkOcEP1dAUcXzuI8Bgc3T
         8ZtgeDd19r7OKvOzfhEqQC/Xtv13txp/wdbM7JuMcHPBQMW2FIwEybIGZQusC/aeaUIk
         1sSg==
X-Forwarded-Encrypted: i=1; AL+hErFXRaDivvvYrVjfDFBgy9ar5eh9/B3+V780g+WgDmsfBi6c5lwxGtCyqsyvPkMlh9Y3AnsKjTrDWCDHDbwrcCHB@lists.infradead.org
X-Gm-Message-State: AB4q+uFwJ/6GP3SMqBnMiEI0ek4aX3AP8z0dEeQ8zyg6dzfIhGv+XNtC
	HeAEaL3+99NXlidEIf46V3xPHMTGlifc73C7xzs5NWElI80FaSh00k5VSAqKdXmvf12LmX7Q/C8
	iKw==
X-Received: from edgi3-n2.prod.google.com ([2002:a05:6402:a583:20b0:6bb:eae5:a95f])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:3554:b0:6bb:3e3f:2cc5
 with SMTP id 4fb4d7f45d1cf-6c168f555bdmr2526752a12.3.1797018329140; Fri, 11
 Dec 2026 11:45:29 -0800 (PST)
Date: Fri, 11 Dec 2026 20:45:10 +0100
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-zero-thp-tags-with-data-v1-1-7503207c0d31@google.com>
Subject: [PATCH 1/4] mm: Pass gfp to user_alloc_needs_zeroing()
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
X-CRM114-CacheID: sfid-20261211_114532_219298_99DD9790 
X-CRM114-Status: GOOD (  20.65  )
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

user_alloc_needs_zeroing() controls whether user pages get zeroed and is
commonly called on pages that were just allocated. The allocator can
zero pages itself, in which case there is no need to zero them again.

Therefore, pass to it the GFP flags for the allocation it is being
called to evaluate, such that it can detect whenever the allocator
already zeroed the page and return false accordingly.

Note that it already covered the special case init_on_alloc=3D1, so this
only further extends this pattern. Architectures with aliasing caches
are not affected. It's also worth pointing out that the comments above
the calls to this helper from vma_alloc_anon_folio_pmd() and
alloc_anon_folio() were already describing what this change implements.

Update the callers, none of which currently allocates with __GFP_ZERO.

This enables the helper to adapt to future changes to the GFP flags.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/highmem.h | 5 +++--
 include/linux/mm.h      | 4 ++--
 mm/huge_memory.c        | 2 +-
 mm/memory.c             | 2 +-
 mm/shmem.c              | 5 ++++-
 5 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/include/linux/highmem.h b/include/linux/highmem.h
index c3240f70471d..17c3a588d619 100644
--- a/include/linux/highmem.h
+++ b/include/linux/highmem.h
@@ -321,9 +321,10 @@ struct folio *vma_alloc_zeroed_movable_folio(struct vm=
_area_struct *vma,
 				   unsigned long vaddr)
 {
 	struct folio *folio;
+	gfp_t gfp =3D GFP_HIGHUSER_MOVABLE;
=20
-	folio =3D vma_alloc_folio(GFP_HIGHUSER_MOVABLE, 0, vma, vaddr);
-	if (folio && user_alloc_needs_zeroing())
+	folio =3D vma_alloc_folio(gfp, 0, vma, vaddr);
+	if (folio && user_alloc_needs_zeroing(gfp))
 		clear_user_highpage(&folio->page, vaddr);
=20
 	return folio;
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 5ed148df78c5..c7d4128102da 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -5667,7 +5667,7 @@ static inline void mseal_mmap_page_zero(void) {}
  * user_alloc_needs_zeroing checks if a user folio from page allocator nee=
ds to
  * be zeroed or not.
  */
-static inline bool user_alloc_needs_zeroing(void)
+static inline bool user_alloc_needs_zeroing(gfp_t gfp)
 {
 	/*
 	 * for user folios, arch with cache aliasing requires cache flush and
@@ -5677,7 +5677,7 @@ static inline bool user_alloc_needs_zeroing(void)
 	if (cpu_dcache_is_aliasing() || cpu_icache_is_aliasing())
 		return true;
=20
-	return !want_init_on_alloc(0) && !want_init_on_free();
+	return !want_init_on_alloc(gfp) && !want_init_on_free();
 }
=20
 int arch_get_shadow_stack_status(struct task_struct *t, unsigned long __us=
er *status);
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 5cc21030aa6c..5d3abfbbaa27 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1385,7 +1385,7 @@ static struct folio *vma_alloc_anon_folio_pmd(struct =
vm_area_struct *vma,
 	* make sure that the page corresponding to the faulting address will be
 	* hot in the cache after zeroing.
 	*/
-	if (user_alloc_needs_zeroing())
+	if (user_alloc_needs_zeroing(gfp))
 		folio_zero_user(folio, addr);
 	/*
 	 * The memory barrier inside __folio_mark_uptodate makes sure that
diff --git a/mm/memory.c b/mm/memory.c
index 7a0ed3a9ed2d..19b689889455 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5519,7 +5519,7 @@ static struct folio *alloc_anon_folio(struct vm_fault=
 *vmf)
 		 * that the page corresponding to the faulting address
 		 * will be hot in the cache after zeroing.
 		 */
-		if (user_alloc_needs_zeroing())
+		if (user_alloc_needs_zeroing(gfp))
 			folio_zero_user(folio, vmf->address);
 		return folio;
 next:
diff --git a/mm/shmem.c b/mm/shmem.c
index 5f43bce205ff..09657868401d 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2819,6 +2819,7 @@ static int shmem_get_folio_gfp(struct inode *inode, p=
goff_t index,
 	struct folio *folio;
 	int error;
 	bool alloced;
+	gfp_t alloc_gfp;
 	unsigned long orders =3D 0;
=20
 	if (WARN_ON_ONCE(!shmem_mapping(inode->i_mapping)))
@@ -2904,6 +2905,7 @@ static int shmem_get_folio_gfp(struct inode *inode, p=
goff_t index,
 			if (folio_test_pmd_mappable(folio))
 				count_vm_event(THP_FILE_ALLOC);
 			count_mthp_stat(folio_order(folio), MTHP_STAT_SHMEM_ALLOC);
+			alloc_gfp =3D huge_gfp;
 			goto alloced;
 		}
 		if (PTR_ERR(folio) =3D=3D -EEXIST)
@@ -2918,6 +2920,7 @@ static int shmem_get_folio_gfp(struct inode *inode, p=
goff_t index,
 		folio =3D NULL;
 		goto unlock;
 	}
+	alloc_gfp =3D gfp;
=20
 alloced:
 	alloced =3D true;
@@ -2939,7 +2942,7 @@ static int shmem_get_folio_gfp(struct inode *inode, p=
goff_t index,
 		long i, n =3D folio_nr_pages(folio);
=20
 		/* init_on_alloc already zeroed a new folio. */
-		if (!alloced || user_alloc_needs_zeroing()) {
+		if (!alloced || user_alloc_needs_zeroing(alloc_gfp)) {
 			for (i =3D 0; i < n; i++)
 				clear_highpage(folio_page(folio, i));
 			flush_dcache_folio(folio);

--=20
2.56.1.987.g2ec0ab4260-goog


