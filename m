Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03846606A685
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 15:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DPePjLPt;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=b91MHHAs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/BxAscgpkjKDwnuz5zrLQ2CdUsU/aAsR9OUN1uEVjas=; b=DPePjLPtKlPtaqcSR4Ex9HSEed
	isduXxA8r2ImvQ6tI7CeGiDnjaeTIFpTyHqFeWtU0e2gTEtOgh3iZAWeHQ+0sJxPuB/I9l7XRUCha
	rYsRIIVR8fvJ+Mj2JCFQWkqAick5ZHir2+SEiLrFEIBU0rKhc49Q+ozbwIll01o1fz4OnbulDo1Lq
	8DZZk2jliuc/VIWSYeadtbZaWCcsuz2+514iaiQLi/NB0NwViLSCitVd9YyoKWLZfqx9Aew6mZiKS
	HJTfykJzWF/GnVQmGag65fswsvxfN2NREmduTGlndl6v12g650/3HkP91Lybau4z8Qiswhl2dMRrw
	5yXGScdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivyU-000000060Ux-1ySg;
	Wed, 30 Dec 2026 15:52:26 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivyQ-000000060US-4B6C
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 15:52:24 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8EF55497;
	Wed, 30 Dec 2026 07:52:16 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6800E3F673;
	Wed, 30 Dec 2026 07:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798645939; bh=avCp38z1ypgZ/r4TQ1DrePHOXzs+KQRllaVqmbZYesE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=b91MHHAsuAGZcq/Wmmswe8Gr4jW9Q8UYod50R4YL4Ob0W6/WZjQbAe33d29cB/+sR
	 nv1gbWy6t8uAefKqg6sNGuTFOQDZoB6lTYFRt2WyPcZsTE7N0PYyxqeFfG4toYINdK
	 Yqo5Fi/ZCCKTz4sT9fzmr06xtHSicwosTnWCGLb4=
Date: Wed, 30 Dec 2026 15:52:12 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Linu Cherian <linu.cherian@arm.com>
Cc: Will Deacon <will@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>, Dev Jain <dev.jain@arm.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH 1/2] mm: Clarify size/leaf level assumptions for
 flush_tlb_page
Message-ID: <azUorM4zp9D7Sefb@arm.com>
References: <20261222044404.275475-1-linu.cherian@arm.com>
 <20261222044404.275475-2-linu.cherian@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222044404.275475-2-linu.cherian@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_075223_144659_AE62FD7D 
X-CRM114-Status: GOOD (  21.54  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:14:03AM +0530, Linu Cherian wrote:
> The existing wording describes a PAGE_SIZE-sized translation,
> although the cached translation covering the requested page may
> be larger.
> 
> Clarify that the flush_tlb_page API name does not imply
> size or page table leaf level of the cached translation
> on the TLB.
> 
> Signed-off-by: Linu Cherian <linu.cherian@arm.com>

I would add a bit more information here on which cases flush_tlb_page()
needs to go beyond PAGE_SIZE. Otherwise I'm fine with the patch.

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

(a bit more below)

> diff --git a/Documentation/core-api/cachetlb.rst b/Documentation/core-api/cachetlb.rst
> index 889fc84ccd1b..835f596e1da0 100644
> --- a/Documentation/core-api/cachetlb.rst
> +++ b/Documentation/core-api/cachetlb.rst
> @@ -72,13 +72,16 @@ changes occur:
>  
>  4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
>  
> -	This time we need to remove the PAGE_SIZE sized translation
> -	from the TLB.  The 'vma' is the backing structure used by
> +	This time we need to remove the cached translation from the
> +	TLB covering [start, start + PAGE_SIZE - 1] where start is the
> +	page aligned 'addr'. The 'vma' is the backing structure used by
>  	Linux to keep track of mmap'd regions for a process, the
>  	address space is available via vma->vm_mm.  Also, one may
>  	test (vma->vm_flags & VM_EXEC) to see if this region is
>  	executable (and thus could be in the 'instruction TLB' in
> -	split-tlb type setups).
> +	split-tlb type setups). Implementations should not make assumptions
> +	about the size or page table leaf level of the cached translation
> +	that covers the requested range.

I passed it by Claude and it spotted an SVA conflict.

With 7ee96fdb091f ("iommu/arm-smmu-v3: Change how the tlbi describes the
invalidation") in 7.5, the SMMUv3 SVA notifier infers
PTE-only from the one-page range. arm_smmu_compute_range_ttl() then
returns 3. A range-capable SMMU emits TTL=3/Leaf=0 which is not
required to invalidate a stale level-2 PMD block in its IOTLB.

Of course, it's not a bug introduced by your patch but given the CoW/zap
case and the cachetlb.txt clarification, we should fix the SMMU code as
well to invalidate all leaf levels.

(adding Jason)

-- 
Catalin

