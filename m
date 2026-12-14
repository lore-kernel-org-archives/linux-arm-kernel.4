Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED17606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x3p29cBL;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RZ8xExRq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XdsQo4rr6sBkCiEkDbJNpv74N3PS7/RjyAxcEUcXd7M=; b=x3p29cBLtMt0so
	k5zzb3m/9JG0ehdJO8UxqWptgaUo5aAy5j6CT0Lgu8lzJ9JXY6Q5U0Bd58N/uHw6xclzlbcQq7pbk
	YFUgIpLLOHKk2zmuY1n1NejcENTLVCGoBxNoc5kZ5kMhNlfeeXD06O1DDfnDZLZUbTKFNhKCNUnuT
	L5/logE8rWyOL5Yw2bdKGyZx/YganW6o2hkeU+E/cZ/i3QCi/miAlubaemH1gKp22YJGf1J0jBNTl
	TfIisiwbNuLhfPna8r1bIhtkQNGHXQQFxbqufmjeGsL2e2VyLIojDNm8lJBFCOWJLdu+VtGaDDaFT
	uInZ2Q4jFcwpwVLezHQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2OL-00000006vNI-35no;
	Mon, 14 Dec 2026 09:30:45 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2OI-00000006vLF-0Nxc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:30:44 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8B85A1476;
	Mon, 14 Dec 2026 01:30:36 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 226D43F632;
	Mon, 14 Dec 2026 01:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797240639; bh=NNNawiWCIHi41Jlrg7mJzZ3y5S2mfuiM6a2gTy3A98Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=RZ8xExRqM1wbShzXQ0TaN6BpwEfgVy8NQVreLaGhOms0XoqBWAacMvL8fG1sLdZmO
	 HvpKfKnQBwCqayS+/6Uee78O5gD5KS2VLyOTXP/9zPPPQ0fcJ0bFAN2mX+uexwcRHR
	 svHpj0ol+w5Z4NZ2bWVJPEhzvLLFGRQP+Ucf7z2A=
Message-ID: <bc12a70b-9ca6-4f44-bfd6-4b5e385d6186@arm.com>
Date: Mon, 14 Dec 2026 15:00:30 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: fix excessive TLB flush for spurious PMD faults
To: Jinjiang Tu <tujinjiang@huawei.com>,
 Anshuman Khandual <anshuman.khandual@arm.com>
Cc: ying.huang@linux.alibaba.com, catalin.marinas@arm.com, will@kernel.org,
 mark.rutland@arm.com, david@kernel.org, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 akpm@linux-foundation.org, ryan.roberts@arm.com,
 andrew+kernel@donnellan.id.au, rmclure@linux.ibm.com,
 baolin.wang@linux.alibaba.com, kevin.brodsky@arm.com, tj@kernel.org,
 kas@kernel.org, linu.cherian@arm.com, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, wangkefeng.wang@huawei.com, sunnanyong@huawei.com
References: <20261214064307.465223-1-tujinjiang@huawei.com>
 <mpbznkmqz5hmmpn53ihuh2v4zbxvlt7qcfz62u2op2uojsfz2p@h2ha3ezh4jni>
 <ca9e9cb5-1a85-4a08-9889-7d653aef335b@huawei.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <ca9e9cb5-1a85-4a08-9889-7d653aef335b@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_013042_393150_2A1FFA5B 
X-CRM114-Status: GOOD (  14.71  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 14/12/26 2:33 pm, Jinjiang Tu wrote:
> 
> 在 2026/12/14 16:28, Anshuman Khandual 写道:
>> On Mon, Dec 14, 2026 at 02:43:07PM +0800, Jinjiang Tu wrote:
>>> On arm64, flush_tlb_fix_spurious_fault_pmd() is meant to flush the TLB for
>>> the PMD containing vmf->address, but it may actually flush the TLB of the
>>> nearby PMD as well.
>>>
>>> vmf->address is guaranteed to be PAGE-aligned, but not necessarily
>>> PMD-aligned. flush_tlb_fix_spurious_fault_pmd() flushes
>>> [address, address + PMD_SIZE) with PMD_SIZE stride. __flush_tlb_range()
>>> rounds the start down and rounds the end up to the stride, so the flush
>>> covers two PMDs whenever the address is not PMD-aligned.
>>>
>>> Pass vmf->address & PMD_MASK to flush_tlb_fix_spurious_fault_pmd() instead,
>>> so the flush covers only the PMD that contains the faulting address.
>>>
>>> Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
>>> Signed-off-by: Jinjiang Tu <tujinjiang@huawei.com>
>>> ---
>>>   arch/arm64/include/asm/pgtable.h | 2 +-
>>>   mm/memory.c                      | 2 +-
>>>   2 files changed, 2 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
>>> index a474c9fb485a..5e2abdb2f370 100644
>>> --- a/arch/arm64/include/asm/pgtable.h
>>> +++ b/arch/arm64/include/asm/pgtable.h
>>> @@ -104,7 +104,7 @@ static inline void arch_leave_lazy_mmu_mode(void)
>>>       __flush_tlb_page(vma, address, TLBF_NOBROADCAST | TLBF_NONOTIFY)
>>>     #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp)            \
>>> -    __flush_tlb_range(vma, address, address + PMD_SIZE, PMD_SIZE, 2,    \
>>> +    __flush_tlb_range(vma, address, (address) + PMD_SIZE, PMD_SIZE, 2,    \
>> What is achieved with this change if the caller has already ensured
>> to pass down a PMD aligned address ?
> 
>     start = round_down(start, stride);
>     end = round_up(end, stride);
> 
> [start, end) will be exactly the PMD that contains the faulting address, thus
> only flushing the PMD.

What Anshuman is asking is that has the caller already ensured PMD alignment?

I don't think it is being ensured: handle_mm_fault() only does page alignment.


> 
>>
>>>                 TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)
>>>     #ifdef CONFIG_ARM64_PA_BITS_52
>>> diff --git a/mm/memory.c b/mm/memory.c
>>> index 7d09749c2676..981265266eaa 100644
>>> --- a/mm/memory.c
>>> +++ b/mm/memory.c
>>> @@ -6625,7 +6625,7 @@ static void fix_spurious_fault(struct vm_fault *vmf,
>>>               flush_tlb_fix_spurious_fault(vmf->vma, vmf->address,
>>>                                vmf->pte);
>>>           else
>>> -            flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address,
>>> +            flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address & PMD_MASK,
>>>                                vmf->pmd);
>>>       }
>>>   }
>>> -- 
>>> 2.43.0
>>>
>>>
> 


