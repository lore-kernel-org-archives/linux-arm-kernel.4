Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622B4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 08:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=astlg7Y7;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HjSAtPbp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6I9hq3pDixg08wKU9UTMCvwER4ityAF9ys1EJHWa+M8=; b=astlg7Y7Rdtql0
	iKMETmZCFzjQvn67MnfeJxX63VRD/eIIWTXA0N6m1sGrOn5ZHa/KBNQo8yC5f7IypknB2SiHmvup0
	xntVfS1Bv72xNbkap0YlfhWG2DYcSSw7im/t+noFefAxoTo2xCrLVEOqX3WdrTKzLxQN/fuHWsboq
	HShK5I+BI1xqBqARgPLEONBB5TQUnoTl+gOYm0lFhzQGns+NNxUXCvfRhd86CaYKyhx0r6CTYoh2s
	XAGsHUNmZA1ho63K9x8tTWf0GMWUNgatXkosYRgV6SmVmKhPgRMypb9nS9osh2oCdSCHDheFJvIWN
	D10jwgK98RKKpmSdHdZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNyB-00000009ufg-1MTt;
	Tue, 15 Dec 2026 08:33:11 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNxt-00000009uZI-13Dh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 08:32:54 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F046F2F;
	Tue, 15 Dec 2026 00:32:49 -0800 (PST)
Received: from [10.57.91.191] (unknown [10.57.91.191])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 42FA33F86F;
	Tue, 15 Dec 2026 00:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797323572; bh=B0lzwHTFYZo8YHjRJIftaMbirpBHTQMq60GDPmwGn6s=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:From;
	b=HjSAtPbppOjgtTw6kByZWbtWGBEGYJJNm4qW7TgEZAfiPodoMgNrUt/rSDlpMiL76
	 ws5S3QyFNeA31CzPz5SkalYyCJWw2cL2IR9Ji6JSJ1S8UlYOfEpK+uq/0VgFtFHure
	 VuV7ElNAP3DLiZCS8/dR5+SED9+B38ZLFjhR6E58=
Message-ID: <d0950985-6963-4a86-b18e-80ec6669d175@arm.com>
Date: Tue, 15 Dec 2026 08:32:47 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 03/14] mm: synchronize pending TLB flushes before
 installing page tables
From: Ryan Roberts <ryan.roberts@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>,
 Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-4-ryan.roberts@arm.com>
 <aa672b22-ca2e-433d-a162-f13361217184@kernel.org>
 <abac76c8-958a-45c0-948d-717501933bf7@arm.com>
 <0f86e4c8-4c40-46f8-a161-ff0ec27b813e@kernel.org>
 <2b4308e1-f90e-4966-8aa8-bbcdb0822110@arm.com>
Content-Language: en-GB
In-Reply-To: <2b4308e1-f90e-4966-8aa8-bbcdb0822110@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_003253_381590_9EE10FD1 
X-CRM114-Status: GOOD (  36.61  )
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

On 15/12/2026 08:31, Ryan Roberts wrote:
> On 14/12/2026 19:35, David Hildenbrand (Arm) wrote:
>> On 12/14/26 18:17, Ryan Roberts wrote:
>>> On 14/12/2026 16:57, David Hildenbrand (Arm) wrote:
>>>> On 12/14/26 17:41, Ryan Roberts wrote:
>>>>> A PMD may be none while translations through its previous entry are
>>>>> still cached. Zapping a huge PMD can leave its invalidation in an
>>>>> mmu_gather after dropping the PMD lock. Reclaiming an empty PTE table
>>>>> can similarly clear the PMD and defer the invalidation. Either way,
>>>>> pmd_install() can acquire the lock and link a new PTE table before the
>>>>> old translations have been invalidated.
>>>>>
>>>>> For most architectures, this is not a problem (actually in general it
>>>>> could lead to loss of coherency if different CPUs transiently translate
>>>>> the same VA to different PAs, but I think the only way this particular
>>>>> race can be triggered is via a syscall (e.g. MADV_DONTNEED) which
>>>>> doesn't guarantee coherency if user space concurrently accesses the
>>>>> memory the syscall is operating on).
>>>>>
>>>>> But arm64 requires break-before-make (BBM) here (see R_WHZWS, Arm ARM
>>>>> DDI 0487 M.c, D8.17.1).
>>>>>
>>>>> Introduce ARCH_NEEDS_TLB_FLUSH_FOR_BBM and sync_tlb_flush_for_bbm(). If
>>>>> the arch opts in, flush the mm if it has any pending tlb flushes when we
>>>>> install the table. Apply the same check when linking a PMD table on
>>>>> architectures that can zap a transparent huge PUD.
>>>>>
>>>>> This could have been done more optimally if pmd_install() had the VMA
>>>>> and VA, but it's a lot of churn to add those, so let's live with
>>>>> flushing the whole mm here, on the assumption that installing a PTE
>>>>> table is fairly rare, and racing a concurrent flush is even rarer.
>>>>>
>>>>> Fixes: af07484863e0 ("ARM64: mm: THP support.")
>>>>> Cc: <stable@vger.kernel.org>
>>>>> Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
>>>>> ---
>>>>>  arch/Kconfig              |  8 ++++++++
>>>>>  include/linux/mm_inline.h | 24 ++++++++++++++++++++++++
>>>>>  mm/memory.c               |  3 +++
>>>>>  3 files changed, 35 insertions(+)
>>>>>
>>>>> diff --git a/arch/Kconfig b/arch/Kconfig
>>>>> index 1163736de1f9..d06e2e264a05 100644
>>>>> --- a/arch/Kconfig
>>>>> +++ b/arch/Kconfig
>>>>> @@ -1110,6 +1110,14 @@ config HAVE_ARCH_HUGE_VMALLOC
>>>>>  	depends on HAVE_ARCH_HUGE_VMAP
>>>>>  	bool
>>>>>  
>>>>> +config ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>>>>> +	bool
>>>>> +	help
>>>>> +	  For architectures like arm64, which require break-before-make
>>>>> +	  semantics when changing a page-table entry. This ensures any pending
>>>>> +	  TLB invalidation is completed before installing a replacement present
>>>>> +	  page-table entry.
>>>>> +
>>>>>  config ARCH_WANT_HUGE_PMD_SHARE
>>>>>  	bool
>>>>>  
>>>>> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
>>>>> index 034575d7c5ea..7009d24f7e1b 100644
>>>>> --- a/include/linux/mm_inline.h
>>>>> +++ b/include/linux/mm_inline.h
>>>>> @@ -11,6 +11,10 @@
>>>>>  #include <linux/leafops.h>
>>>>>  #include <linux/page_idle.h>
>>>>>  
>>>>> +#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>>>>> +#include <asm/tlbflush.h>
>>>>> +#endif
>>>>> +
>>>>>  /**
>>>>>   * folio_is_file_lru - Should the folio be on a file LRU or anon LRU?
>>>>>   * @folio: The folio to test.
>>>>> @@ -821,6 +825,26 @@ static inline bool mm_tlb_flush_nested(const struct mm_struct *mm)
>>>>>  	return atomic_read(&mm->tlb_flush_pending) > 1;
>>>>>  }
>>>>>  
>>>>> +/**
>>>>> + * sync_tlb_flush_for_bbm() - Synchronize an address space for break-before-make
>>>>> + * @mm: Address space.
>>>>> + *
>>>>> + * A non-present page-table entry can still have a cached translation if the
>>>>> + * thread that cleared it dropped the page-table lock before flushing. On
>>>>> + * architectures requiring break-before-make, flush the whole mm before setting
>>>>> + * replacement ptes if the mm has a pending invalidation.
>>>>> + *
>>>>> + * Context: The caller must hold the page-table lock protecting the entries
>>>>> + * until the replacement is installed.
>>>>> + */
>>>>> +static inline void sync_tlb_flush_for_bbm(struct mm_struct *mm)
>>>>> +{
>>>>> +#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
>>>>> +	if (unlikely(mm_tlb_flush_pending(mm)))
>>>>> +		flush_tlb_mm(mm);
>>>>> +#endif
>>>>> +}
>>>>> +
>>>>>  #ifdef CONFIG_MMU
>>>>>  /*
>>>>>   * Computes the pte marker to copy from the given source entry into dst_vma.
>>>>> diff --git a/mm/memory.c b/mm/memory.c
>>>>> index bf132a3bef2e..20a4b10a374e 100644
>>>>> --- a/mm/memory.c
>>>>> +++ b/mm/memory.c
>>>>> @@ -427,6 +427,7 @@ void pmd_install(struct mm_struct *mm, pmd_t *pmd, pgtable_t *pte)
>>>>>  	spinlock_t *ptl = pmd_lock(mm, pmd);
>>>>>  
>>>>>  	if (likely(pmd_none(*pmd))) {	/* Has another populated it ? */
>>>>> +		sync_tlb_flush_for_bbm(mm);
>>>>>  		mm_inc_nr_ptes(mm);
>>>>>  		/*
>>>>>  		 * Ensure all pte setup (eg. pte page lock and page clearing) are
>>>>> @@ -7181,6 +7182,8 @@ int __pmd_alloc(struct mm_struct *mm, pud_t *pud, unsigned long address)
>>>>>  
>>>>>  	ptl = pud_lock(mm, pud);
>>>>>  	if (!pud_present(*pud)) {
>>>>> +		if (IS_ENABLED(CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD))
>>>>> +			sync_tlb_flush_for_bbm(mm);
>>>>>  		mm_inc_nr_pmds(mm);
>>>>>  		smp_wmb(); /* See comment in pmd_install() */
>>>>>  		pud_populate(mm, pud, new);
>>>>
>>>> I don't enjoy us having to throw that in at magical places. Can't we somehow
>>>> have that closer to where the magic happens? (pud_populate etc)
>>>
>>> pud_populate() is called from lots of places where the race can't happen and
>>> given this path has to do a full mm flush (there is no VA), I thought that was
>>> best avoided.
>>
>> Hm. Maybe we need a new set of helpers that wrap this and clearly document why
>> it is required, maybe?
>>
>> Right now it's really magic where we have to use it. And people will easily get
>> this wrong.
>>
>>>
>>>>
>>>> Same applies to the other patches: Isn't set_pte_at etc the right place for that?
>>>
>>> I don't love it either, but set_pte_at is defined as set_ptes(..., 1), and as
>>> per my cover letter, putting it in set_ptes() has a number of drawbacks - the
>>> main one being that it is circular; mprotect, mremap and split huge page, all
>>> call set_ptes() while in an mmu_gather section which guarantees that we always
>>> flush.
>>>
>>> I tried special casing those call sites with set_ptes_bbm_safe() but that's
>>> pretty ugly too, and still doesn't cover some cases in mremap.
>>
>> Its all pretty ugly.
>>
>>>
>>> I can share that alternative implementation if you want to take a look?
>>>
>>> From cover letter:
>>>   I initially tried burying this in arm64's set_ptes(), but it introduces
>>>   circular dependencies since there are a number of cases where set_ptes() is
>>>   called while inside a mmu_gather section. I tried working around that but
>>>   didn't manage to resolve all the performance regressions.
>>>
>>>   So I ended up introducing sync_tlb_flush_for_bbm[_range](). The upside is that
>>>   it removes the circular dependencies, we only do the check (and conditional
>>>   flush) on paths where it really is needed, and since it takes a vma, we can
>>>   optimize by tracking pending flushes per-vma. The downside is that the calls
>>>   need to be sprinkled through the core-mm.
>>>
>>> If you have any better ideas, I'm all ears!
>>
>> Maybe also for the setting part we need some proper helper functions that wrap
>> both operations, and clearly document when/how/why they are used?
> 
> If we want to make this less magical, I think we should try the approach of a
> special helper for an *opt-out* case; that makes it safe by default, and
> performant where it really matters. That's the approach I tried (and so far
> failed at) with burying it in set_ptes(). Let me have another go.
> 
> If I can't make progress there, I'll try to formulate a clear spec for an opt-in
> helper. But it's hard to be clear about "if some completely unrelated previous
> operation could be racing with this one"...
> 

I should also say, we tried the approach of modifying mmu_gather to always flush
before unlocking the PTL; needless to say the performance of various micros
(e.g. munmap) tanked...


