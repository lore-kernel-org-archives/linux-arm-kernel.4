Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6EF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 08:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PQ57lB94;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GD3hYS+8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UZpWAbaYvJ5+jye0+Yga3AblYnre9dl07CM5VfXTVOY=; b=PQ57lB94w780fi
	YwWmCdq/nDKD0tLcRE5W0ypb6pe05RTtnv88cl6tWu8n8hBp+lUVcNnwe5kkMP6ZB+URyfZU6deB9
	Nh0FL2mNSdic3Vx60OvXYlckONWZTNX2+3dAFKMrGhwOok8RP0UcDFfp/KMt+36gqTkbOrboUB4SK
	Dvb5HbuSXu/gS7lf+Yvf2uoKOBEMBFW4M5O+kkVEvg+Y1120GrIUrqDIPjqpMKfpKIby4I8ofQwYJ
	KVAaR91SDSMqBS8+hC50IAfeMORva7oo2nnRyZo6TLui0qZGKp5hBmbMq6A03oT3+32oo6q9VEue+
	uTRLn/C/OuLChEv6bugA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNmQ-00000009t7n-1t2l;
	Tue, 15 Dec 2026 08:21:02 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNmN-00000009t6j-1kZu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 08:21:01 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3E5021477;
	Tue, 15 Dec 2026 00:20:55 -0800 (PST)
Received: from [10.57.91.191] (unknown [10.57.91.191])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 32CC43F86F;
	Tue, 15 Dec 2026 00:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797322857; bh=gB+Bqk8FFA7WbjOxzOdt/GfRJzg71tQrllB0ASwACt0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=GD3hYS+8Mfbv9DXnl6kdU3Jw7LXVJhK9Q6mCYQHUYRhpGRb9iZasznIE+u0Ka98rq
	 LjyLF1EMXDkJ0CZLuDqZ/DOSlqWGyVJDLJSHHbwzEdgpxZonlgkEpMywecbtDgObEb
	 qbZX2/3xZ9rKzrtwgbI7Fi00LjqBhnXSoGoK40Ow=
Message-ID: <8a8eeace-e70d-442f-8017-04b6099a7aee@arm.com>
Date: Tue, 15 Dec 2026 08:20:52 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 01/14] mm/migrate_device: flush the TLB before dropping
 the PTL to split a folio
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
 <20261214164156.176202-2-ryan.roberts@arm.com>
 <7f872029-9f2c-482c-9848-3146f5aafe8c@kernel.org>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <7f872029-9f2c-482c-9848-3146f5aafe8c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_002100_107165_D905D4D8 
X-CRM114-Status: GOOD (  25.89  )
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

On 14/12/2026 21:38, David Hildenbrand (Arm) wrote:
> On 12/14/26 17:41, Ryan Roberts wrote:
>> migrate_vma_collect_pmd() replaces present PTEs with migration entries
>> and batches the TLB flush across the PTEs it collects. Normally it
>> flushes before releasing the page-table lock. If the walk encounters a
>> large folio, however, it drops the lock to split that folio while a
>> flush for earlier PTEs can still be outstanding.
>>
>> A concurrent zap can clear one of those migration entries without
>> waiting for the locked source folio. Since the entry is non-present,
>> clearing it does not itself require a TLB flush. A subsequent fault can
>> then map a different page at the same address while another CPU can
>> still read from the old page through its cached translation. This
>> effectively breaks coherency and applies to at least x86 and arm64,
>> (presumably all architectures are affected). Additionally, on arm64,
>> installing the new mapping can also violate the architecture's
>> break-before-make requirements.
>>
>> Flush the collected range under the PTL before dropping it in either
>> split path, as the normal exit already does. This ensures that a zap
>> taking the same lock can remove a migration entry only after the old
>> translation has been invalidated. On retry, start a new batch at the
>> address of the folio that required splitting.
>>
>> CPU 0 (device migration)   CPU 1 (same mm)          CPU 2 (same mm)
>> ========================   ======================   ====================
>>                                                     VA -> A cached
>> migrate_vma_collect_pmd()
>>   Replace PTE for A with
>>   a migration entry.
>>   Drop PTL to split a
>>   later folio. TLB flush
>>   for VA still pending.
>>                            madvise(MADV_DONTNEED)
>>                              zap_nonpresent_ptes()
>>                              Clear migration entry.
>>                            Subsequent access faults:
>>                              do_anonymous_page()
>>                              Map VA -> B.
>>                                                     Load VA using stale
>>                                                     translation VA -> A.
>>   Flush collected range.
>>
>> Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
>> Cc: <stable@vger.kernel.org>
>> Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
>> ---
>>  mm/migrate_device.c | 28 ++++++++++++----------------
>>  1 file changed, 12 insertions(+), 16 deletions(-)
>>
>> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
>> index c2c5dbe603d8..dd03f6a6f667 100644
>> --- a/mm/migrate_device.c
>> +++ b/mm/migrate_device.c
>> @@ -256,18 +256,16 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>>  
>>  		if (ret == -EAGAIN)
>>  			goto again;
>> -		if (ret == 0) {
>> -			if (unmapped)
>> -				flush_tlb_range(walk->vma, start, end);
>> +		if (ret == 0)
>>  			return 0;
>> -		}
>>  	}
>>  
>> -	ptep = pte_offset_map_lock(mm, pmdp, start, &ptl);
>> +	ptep = pte_offset_map_lock(mm, pmdp, addr, &ptl);
>>  	if (!ptep)
>>  		goto again;
>>  	lazy_mmu_mode_enable();
>> -	ptep += (addr - start) / PAGE_SIZE;
>> +	start = addr;
>> +	unmapped = 0;
>>  
>>  	for (; addr < end; addr += PAGE_SIZE, ptep++) {
>>  		struct dev_pagemap *pgmap;
>> @@ -312,16 +310,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>>  				if (folio != fault_folio)
>>  					folio_get(folio);
>>  				lazy_mmu_mode_disable();
> 
> I have a very similar fix pending here. I don't have the hung above.

Sorry not sure what you mean by "don't have the hung above"?

> 
> In my variant, I set "unmapped = 0;" whenever we flushed the TLB, so we can skip
> the flush_tlb_range() later.

So does my version; after a tlb flush, we "goto again", which sets unmapped=0.

> 
>> +				/* A zap and refault can replace our entries after unlock. */
> 
> And here (and below) I have:
> 
> +                               /*
> +                                * Once we drop the PTL, the migration entries
> +                                * can get zapped without a TLB flush.
> +                                */
> 
> (I think this is clearer)

Yeah fine by me. I'm happy to drop this if you already have a similar fix.

Thanks,
Ryan

> 


