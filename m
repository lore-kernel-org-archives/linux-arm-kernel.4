Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8874D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 07:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XocVAE5C;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IDCxiL2x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bNs/BGNn7f9oYZ/osZdeEYR3n2SbCMq/0YsZDibUW+w=; b=XocVAE5CsJ7lmPASrmJVVvIuNn
	88wAH2Fw4LQmRe+EgXhs1M+kNTWryUm28tHTxR3D+1f8nUAIVUjY2GQjl0c/MWt7K0TePHls5zaon
	c62x+q3WGdmnB0XiM9MIfKK2i0zfnxYbapPv4VBiVd4TqRhvlQ6PtBAZIggw0a8wk2ASseO+KCNsN
	Tq2KqWotiBLNRay8InK+YmPkCp/aU/e0lujy85kdDZpaw+uTaPw3ZfjdN1pJA4eb7OuOdFXOHeWzn
	TLkfUJQSZ+iu6Kmjd31IviKjJd3GC3w2nofz3aeEmMtS91poIPRI0FmHsXZPI+LuleWyPasRVW4Ex
	CQFTkj3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXp9-00000007L7w-2Pnh;
	Mon, 21 Dec 2026 07:28:47 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXp6-00000007L6t-2uQw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 07:28:46 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 41B041576;
	Sun, 20 Dec 2026 23:28:38 -0800 (PST)
Received: from localhost (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3147C3F86F;
	Sun, 20 Dec 2026 23:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797838120; bh=LZxBk5xScssF5m9saANaYWXfHj7yVDoQn03fW0xFeP4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=IDCxiL2xDkBCNPqnWpY3IQMuGlzcupXJtmdu6b9+1vHdGXF8Nnn3Z3GPONB47abWT
	 FX2ti7raTbVoHDr+z3jvUZqAYLUnZrxcvO6oLv6f/pmoab5nfWR5keZHWp69Y8MQ+V
	 077kYeEkwZQ9U8hQLQNSLZyWYC+X0WrnEhFYRG6s=
Date: Mon, 21 Dec 2026 12:58:37 +0530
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
Message-ID: <hqh7qesgwv2namqg2lr4gcgvnotzjgy4gjuwqqhrl7stzk4dw2@sjksgie5avpl>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-2-linu.cherian@arm.com>
 <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_232844_769908_E6F8AF80 
X-CRM114-Status: GOOD (  20.83  )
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ryan,

On Tue, Dec 15, 2026 at 08:12:59AM +0000, Ryan Roberts wrote:
> On 15/12/2026 06:56, Linu Cherian wrote:
> > Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> > flushes pending TLB invalidations before installing a CoW folio, but
> > uses flush_tlb_page. On arm64, that issues an invalidation with
> > a level 3 TTL hint. This can go wrong if the old entry was at the L2
> > level (block mapped).
> > 
> > Use flush_tlb_page_any_level for this fault path, which defaults to
> > flush_tlb_page for other architectures and flush_tlb_range for arm64.
> 
> No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
> implementation is wrong, or it is incorrectly spec'ed for this job and we must
> use flush_tlb_range() for all arches.
> 
> I was the one who added the optimisation to the arm64 implementation. From the
> generic docs at Documentation/core-api/cachetlb.rst:
> 
>   4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
> 
>         This time we need to remove the PAGE_SIZE sized translation from the
>         TLB...
> 
> So my interpretation is that we can only use flush_tlb_page() when we know the
> TLB translation is PAGE_SIZE. In this case we have no idea what might have been
> there previously because we dropped the PTL before flushing, so we have to use
> flush_tlb_range().
> 
> I vote for changing this to flush_tlb_range(). Alternatively, if others think
> I've misinterpreted the spec, then we should improve the spec and fix
> flush_tlb_page() to conform.

Following the offline discussion, we concluded that
* flush_tlb_page on arm64 doesn't match the API's expectations 
* flush_tlb_page documentation should clarify the expectations  

Hence I will drop this patch and send follow up patches for fixing the
arm64 implementation and clarifying the documenation. 

Thanks,
Linu Cherian.

 

