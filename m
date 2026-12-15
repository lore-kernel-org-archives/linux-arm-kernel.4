Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1F2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 08:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JoFZLIU0;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QP5IQfEY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NBjW/LzRAgoGbDJNNhXdU2qazlJh/hpuvhEErF9rASU=; b=JoFZLIU0WZofLw
	Il32MJsamNiTkEI9VrbjDwKtZp7Vey2WHBnT7cg2SmHN7WAA8fKh4WgJG1dExGUsykiG21t2eqYd0
	6b6Fq18UXHUVXtiwt2zl9VFHSFqF7v2EYzclCfBKExZEOt5172JkYY81Bmmi+6FhVyO9bLzQo5eeR
	CeRDr2qiEfuWdim9IuayqANl7yv5N+VwO2mHhvF2umG73lhGpp/25nzF4JD2g7N3vjNdfXTNkI7+D
	kdy/dmXvdaXgbpLHi+IZ6SihTXCUQrc1uoF5vhqD7QIQT2bfCQlaAMJHvU9+QWi/+s1UpM3ZhTAWq
	L3URTCOCUQit8WrmuCsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNen-00000009rwh-3O1v;
	Tue, 15 Dec 2026 08:13:09 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNel-00000009rua-25at
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 08:13:09 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 537D91692;
	Tue, 15 Dec 2026 00:13:03 -0800 (PST)
Received: from [10.57.91.191] (unknown [10.57.91.191])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 297733F86F;
	Tue, 15 Dec 2026 00:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797322386; bh=zCDvx4yLhBCAeBDUGi+yoHTPMcA2HAB8sUylfnTQrLU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=QP5IQfEYN5zsDGwuUJ1yUR2mtSW7fi2eQUkt/aDKgmF3NdN2ZHXWAp5DrcONI8m5R
	 +YdfGHsYHygUGj4LnSVSeluERofIGt2/stYJXhSVnYuz4wExVHCO8p0HcOKa6cPwPk
	 FyDKsfticUBCtY2Q2TUM5cr5d1FtCaxeM9UgA6r8=
Message-ID: <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
Date: Tue, 15 Dec 2026 08:12:59 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64
 CoW faults
To: Linu Cherian <linu.cherian@arm.com>, David Hildenbrand
 <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Kevin Brodsky <kevin.brodsky@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-2-linu.cherian@arm.com>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <20261215065636.3559103-2-linu.cherian@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_001307_626164_86808F1C 
X-CRM114-Status: GOOD (  24.93  )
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/12/2026 06:56, Linu Cherian wrote:
> Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> flushes pending TLB invalidations before installing a CoW folio, but
> uses flush_tlb_page. On arm64, that issues an invalidation with
> a level 3 TTL hint. This can go wrong if the old entry was at the L2
> level (block mapped).
> 
> Use flush_tlb_page_any_level for this fault path, which defaults to
> flush_tlb_page for other architectures and flush_tlb_range for arm64.

No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
implementation is wrong, or it is incorrectly spec'ed for this job and we must
use flush_tlb_range() for all arches.

I was the one who added the optimisation to the arm64 implementation. From the
generic docs at Documentation/core-api/cachetlb.rst:

  4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``

        This time we need to remove the PAGE_SIZE sized translation from the
        TLB...

So my interpretation is that we can only use flush_tlb_page() when we know the
TLB translation is PAGE_SIZE. In this case we have no idea what might have been
there previously because we dropped the PTL before flushing, so we have to use
flush_tlb_range().

I vote for changing this to flush_tlb_range(). Alternatively, if others think
I've misinterpreted the spec, then we should improve the spec and fix
flush_tlb_page() to conform.

Thanks,
Ryan

> 
> Fixes: a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> Cc: stable@vger.kernel.org
> Signed-off-by: Linu Cherian <linu.cherian@arm.com>
> ---
>  arch/arm64/include/asm/tlbflush.h | 3 +++
>  include/linux/pgtable.h           | 4 ++++
>  mm/memory.c                       | 2 +-
>  3 files changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
> index a05520d3a013..d318a1d4cf7b 100644
> --- a/arch/arm64/include/asm/tlbflush.h
> +++ b/arch/arm64/include/asm/tlbflush.h
> @@ -66,6 +66,9 @@
>  #define TLBI_TTL_TG_16K		2
>  #define TLBI_TTL_TG_64K		3
>  
> +#define flush_tlb_page_any_level(vma, addr)			\
> +	flush_tlb_range(vma, addr, addr + PAGE_SIZE)
> +
>  static inline unsigned long get_trans_granule(void)
>  {
>  	switch (PAGE_SIZE) {
> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> index b920984c4c4b..727967ce2613 100644
> --- a/include/linux/pgtable.h
> +++ b/include/linux/pgtable.h
> @@ -1503,6 +1503,10 @@ static inline void arch_swap_restore(swp_entry_t entry, struct folio *folio)
>  #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp) do { } while (0)
>  #endif
>  
> +#ifndef flush_tlb_page_any_level
> +#define flush_tlb_page_any_level(vma, address)		flush_tlb_page(vma, address)
> +#endif
> +
>  /*
>   * When walking page tables, get the address of the next boundary,
>   * or the end address of the range if that comes earlier.  Although no
> diff --git a/mm/memory.c b/mm/memory.c
> index 7a0ed3a9ed2d..b0d84acd5e22 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -5921,7 +5921,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
>  		 * the TLB yet. Flush before installing a new folio.
>  		 */
>  		if (mm_tlb_flush_pending(vma->vm_mm))
> -			flush_tlb_page(vma, addr);
> +			flush_tlb_page_any_level(vma, addr);
>  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
>  		folio_add_lru_vma(folio, vma);
>  	} else {


