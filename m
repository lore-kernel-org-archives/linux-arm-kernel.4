Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0F4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 08:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C2O+GVyn;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ppcNPl4h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CE1M+ez85m+Oa6g6MuzfNN8Fjq87gAqlNfJ9thaBn88=; b=C2O+GVynzGzTDfPny0hlMCpeu1
	6B9gsxLYp8jgSPrjKfLqJxYSp4JwDccLNl5lHOPrwWd05o632YpWOeOiKIAuw25GT43j15W96mX48
	o4qD1lvaUjd8GhhaBnWwU21mBR31B709GxS/LoXyVa4ehYp0yjkaqwxVeprFzrwHxTmgZL+tYrRLh
	FZfofdlakPPxWk4ysQSCL6hfGAGpdm3fYHO7KbpOICtACUbfc9+n+fHxWD/QMGiWVpskmJ/UCb6uY
	vVKUxOkc6v2WiUdteZl/vIU+QJUxq0Kcfof1s8AfcKr/hx2Cudlqj977V8cXdlkdPkIHohgAidUAC
	W45N7TOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOLN-00000009xu0-2npX;
	Tue, 15 Dec 2026 08:57:09 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOLK-00000009xtN-3tIG
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 08:57:08 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9F24B143D;
	Tue, 15 Dec 2026 00:57:03 -0800 (PST)
Received: from localhost (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 922823F86F;
	Tue, 15 Dec 2026 00:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797325026; bh=WmNMX4fkoaplSwAgxdIU0bzSxz3ARqd1lMkJsmqRbgM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ppcNPl4hpoGulBHQGbrTtBRQfeVxC59xu0SW26QzeEt/TVCTlDQBki3EHD0aXuuZ3
	 LM23/yaNZ1LEa9h5EwbHZc5nqiwP6o15LtsBdc9phlY5MJ1pG3WsU1wQFDZRxtaej7
	 iA9R62gt95GpGsnUwhrp1suRVuBu8R5iABv5VAMI=
Date: Tue, 15 Dec 2026 14:27:02 +0530
From: Linu Cherian <linu.cherian@arm.com>
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	Cenk =?utf-8?Q?Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64
 CoW faults
Message-ID: <lx74omtfb6nrcggackwb5un5csaibyrineibiq7qxn6lunrvzz@2opjno7rjuhz>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-2-linu.cherian@arm.com>
 <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
 <dqj6iw55dlcptldo32bno74ky6ynwurxegs2rztqeawrolzucq@ab2mo5illpwg>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <dqj6iw55dlcptldo32bno74ky6ynwurxegs2rztqeawrolzucq@ab2mo5illpwg>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_005707_146838_07A4C1A4 
X-CRM114-Status: GOOD (  39.78  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:23:07PM +0530, Linu Cherian wrote:
> Hi,
> 
> On Tue, Dec 15, 2026 at 08:12:59AM +0000, Ryan Roberts wrote:
> > On 15/12/2026 06:56, Linu Cherian wrote:
> > > Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> > > flushes pending TLB invalidations before installing a CoW folio, but
> > > uses flush_tlb_page. On arm64, that issues an invalidation with
> > > a level 3 TTL hint. This can go wrong if the old entry was at the L2
> > > level (block mapped).
> > > 
> > > Use flush_tlb_page_any_level for this fault path, which defaults to
> > > flush_tlb_page for other architectures and flush_tlb_range for arm64.
> > 
> > No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
> > implementation is wrong, or it is incorrectly spec'ed for this job and we must
> > use flush_tlb_range() for all arches.
> > 
> > I was the one who added the optimisation to the arm64 implementation. From the
> > generic docs at Documentation/core-api/cachetlb.rst:
> > 
> >   4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
> > 
> >         This time we need to remove the PAGE_SIZE sized translation from the
> >         TLB...
> > 
> > So my interpretation is that we can only use flush_tlb_page() when we know the
> > TLB translation is PAGE_SIZE. In this case we have no idea what might have been
> > there previously because we dropped the PTL before flushing, so we have to use
> > flush_tlb_range().
> > 
> > I vote for changing this to flush_tlb_range(). Alternatively, if others think
> > I've misinterpreted the spec, then we should improve the spec and fix
> > flush_tlb_page() to conform.
> > 
> > Thanks,
> > Ryan
> 
> 
> Would like to add some additional context why its done this way.
> A possible regression on x86 was flagged during LLM review,
> ie. flush_tlb_range is costly compared to flush_tlb_page on x86 for
> single page invalidation and also that flush_tlb_page
> would correctly invalidate the page address even if its part of large page.
> Please correct me if iam wrong here.

But then if this race is considered to be race, probably that doesnt
matter as well.

> 
 > 
> > > 
> > > Fixes: a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Linu Cherian <linu.cherian@arm.com>
> > > ---
> > >  arch/arm64/include/asm/tlbflush.h | 3 +++
> > >  include/linux/pgtable.h           | 4 ++++
> > >  mm/memory.c                       | 2 +-
> > >  3 files changed, 8 insertions(+), 1 deletion(-)
> > > 
> > > diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
> > > index a05520d3a013..d318a1d4cf7b 100644
> > > --- a/arch/arm64/include/asm/tlbflush.h
> > > +++ b/arch/arm64/include/asm/tlbflush.h
> > > @@ -66,6 +66,9 @@
> > >  #define TLBI_TTL_TG_16K		2
> > >  #define TLBI_TTL_TG_64K		3
> > >  
> > > +#define flush_tlb_page_any_level(vma, addr)			\
> > > +	flush_tlb_range(vma, addr, addr + PAGE_SIZE)
> > > +
> > >  static inline unsigned long get_trans_granule(void)
> > >  {
> > >  	switch (PAGE_SIZE) {
> > > diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> > > index b920984c4c4b..727967ce2613 100644
> > > --- a/include/linux/pgtable.h
> > > +++ b/include/linux/pgtable.h
> > > @@ -1503,6 +1503,10 @@ static inline void arch_swap_restore(swp_entry_t entry, struct folio *folio)
> > >  #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp) do { } while (0)
> > >  #endif
> > >  
> > > +#ifndef flush_tlb_page_any_level
> > > +#define flush_tlb_page_any_level(vma, address)		flush_tlb_page(vma, address)
> > > +#endif
> > > +
> > >  /*
> > >   * When walking page tables, get the address of the next boundary,
> > >   * or the end address of the range if that comes earlier.  Although no
> > > diff --git a/mm/memory.c b/mm/memory.c
> > > index 7a0ed3a9ed2d..b0d84acd5e22 100644
> > > --- a/mm/memory.c
> > > +++ b/mm/memory.c
> > > @@ -5921,7 +5921,7 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
> > >  		 * the TLB yet. Flush before installing a new folio.
> > >  		 */
> > >  		if (mm_tlb_flush_pending(vma->vm_mm))
> > > -			flush_tlb_page(vma, addr);
> > > +			flush_tlb_page_any_level(vma, addr);
> > >  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
> > >  		folio_add_lru_vma(folio, vma);
> > >  	} else {
> > 

