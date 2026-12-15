Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7E2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U1iHKdDO;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LkIf3ujB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mUZMsyY7uop6aSgOGWV9ku0HtHwWpm0xeTBwruW9jqA=; b=U1iHKdDOkelDNS
	p5z6I5TlU1Xx6k2+NpKxaceqZY3aI2E3ReNrQKzozq4JFNQckq65uATzCB1hPCQcG4cc5KGxVcdIZ
	ZVgtmYTwezIvT23/4nrML/A7K98eyEsYnyWNLOmjCCenL7fi7efaNuCzGXjp54oqCRkDlfxaayeMp
	5pbcDEpUSFaDdmf0HWxa8GCD3uC4rdIOVlrlh0I7kHZAm3ZRhtnlUKB3llsCA45K4F4PY3hUjFAWQ
	kE3kwc9tnga4jX5pKGDEwmYhSIx5lNHuIe6Oi3zXZ+Ip/RNoBiMC43iUTjiqO5+39YgbVf5jnfAOq
	KxFVgPdAkNeuS8JRoltA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRFo-0000000APYe-2iMd;
	Tue, 15 Dec 2026 12:03:36 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRFl-0000000APXs-2x44
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:03:35 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E949B2F;
	Tue, 15 Dec 2026 04:03:28 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E5A293F86F;
	Tue, 15 Dec 2026 04:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797336211; bh=q0URG1+RhRiNVR1hVCY+nAzoHXjM/1q42eF0zWme3XQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LkIf3ujBin4hSEE25AlTCoeQofxjJ9AnHDnw/wlTuQKl2pUqElf/WruN88rmWbb/k
	 6S3ZhIwBCtvz3FM4WAb1JxZLmFcDJXuZqU7mOHDh49A3c+6GS334yRWnPYJangH8Wk
	 B2Hw2NwP2IASpKqMEa4FX1f1Oc+A0Rn0qkKfDpYQ=
Message-ID: <41bb49e7-3cab-4acc-8892-36dde40119c7@arm.com>
Date: Tue, 15 Dec 2026 17:33:24 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/memory: Flush stale TLB entries before installing
 file folios
To: Linu Cherian <linu.cherian@arm.com>, David Hildenbrand
 <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Kevin Brodsky <kevin.brodsky@arm.com>, Vlastimil Babka <vbabka@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, "Jose A. Perez de Azpillaga"
 <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-3-linu.cherian@arm.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261215065636.3559103-3-linu.cherian@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_040334_186018_1DD9E7F3 
X-CRM114-Status: GOOD (  18.68  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15/12/26 12:26 pm, Linu Cherian wrote:
> A file fault racing with an invalidate would normally find the
> folio in page cache. But then, an overlapping invalidate could
> remove the now-unmapped folio from the page cache while the
> first invalidation's TLB flush is still pending. A fault can then
> install a new folio before the pending TLB flush gets completed.
> 
> Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> takes care of CoW paths. Extend the pending-flush checks to
> non CoW file-backed PTE and PMD installation.
> 
> Signed-off-by: Linu Cherian <linu.cherian@arm.com>
> ---

I thought a lot about a fix in the invalidation path ...
with !CONFIG_MMU_GATHER_NO_GATHER, zapping does not drop the folio references
taken by the pte mappings before the TLB flush, so there are extra references
others would see. But folio_unmap_invalidate() ignores the folio reference.

And of course with MMU_GATHER_NO_GATHER we do not delay the dropping of the
reference.


>  mm/memory.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index b0d84acd5e22..94db0d0681a1 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -5857,6 +5857,13 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct folio *folio, struct page *pa
>  	if (arch_needs_pgtable_deposit())
>  		deposit_prealloc_pte(vmf);
>  
> +	/*
> +	 * Concurrent zapping might have dropped the PTL but not flushed
> +	 * the TLB yet. Flush before installing a new folio.
> +	 */
> +	if (mm_tlb_flush_pending(vma->vm_mm))
> +		flush_tlb_range(vma, haddr, haddr + PMD_SIZE);
> +
>  	set_pmd_at(vma->vm_mm, haddr, vmf->pmd, entry);
>  
>  	update_mmu_cache_pmd(vma, haddr, vmf->pmd);
> @@ -5925,6 +5932,8 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
>  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
>  		folio_add_lru_vma(folio, vma);
>  	} else {
> +		if (mm_tlb_flush_pending(vma->vm_mm))
> +			flush_tlb_range(vma, addr, addr + PAGE_SIZE * nr);
>  		folio_add_file_rmap_ptes(folio, page, nr, vma);
>  	}
>  	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);


