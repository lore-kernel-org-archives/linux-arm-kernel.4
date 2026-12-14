Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEE7606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rKhYIunF;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Lx4Rd+lh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9myOuGN5f6ny0tuy964zOhcAkjYULlC12J/rcuqq+iY=; b=rKhYIunFiLkS3e
	VsN/i7QumjlHr9cNMSRAbcw6FQ8ilJNqjxr1yqJycv1wf3mjH+Y/Zy8LR/Yq8NPkpAuwXf25r0nM+
	ywFJHPln07d9DGmV0Wi76Z5VHdcrOq9I59Q6PD14SKaYhYz/TCb8t4L+UTGvIy1EevDD0EhtbVy2o
	MFQEB/Yum/9oZ4IYzLaUukXmVLb0pGuUbwb9Luvq+6stKKCycspJ7RlWFeo5hdt8KPh7a5pZIHkmO
	GJVgzAHt2x01xte2ODjnHIFrWGhuwYnW+EX6f9L98gw16+xezlca/Yg6oaECUQE1+BijTGTgCFKYY
	tCUOVr3Xr+M64bjpHuGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1uk-00000006mgK-2wvm;
	Mon, 14 Dec 2026 09:00:10 +0000
Received: from canpmsgout08.his.huawei.com ([113.46.200.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1ug-00000006mfM-2ERt
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:00:09 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=9myOuGN5f6ny0tuy964zOhcAkjYULlC12J/rcuqq+iY=;
	b=Lx4Rd+lh49bEa9pWWIhpz/zhBXAL0+T1NJ/+LozxQ8FwazbRSbGheqAxkb8igN0O1lXat9heL
	Om06jBdUyIECXye+ZXqfkamGGwlsZgNcLHajttqIDDMAsuBRxCJVnugomBv21NpI6DPrDvCU3Js
	l2LlV694rpRck8xvgkUkIEA=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jnvGl2xQkzmV8r;
	Mon, 14 Dec 2026 16:58:23 +0800 (CST)
Received: from kwepemr500001.china.huawei.com (unknown [7.202.194.229])
	by mail.maildlp.com (Postfix) with ESMTPS id 5CBDF40578;
	Mon, 14 Dec 2026 17:00:01 +0800 (CST)
Received: from [10.174.177.174] (10.174.177.174) by
 kwepemr500001.china.huawei.com (7.202.194.229) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 17:00:00 +0800
Message-ID: <0f98e77a-c2dc-43bb-bc70-9f331b8f592e@huawei.com>
Date: Mon, 14 Dec 2026 16:59:59 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: fix excessive TLB flush for spurious PMD faults
To: "Huang, Ying" <ying.huang@linux.alibaba.com>
CC: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<david@kernel.org>, <liam@infradead.org>, <vbabka@kernel.org>,
	<rppt@kernel.org>, <mhocko@suse.com>, <akpm@linux-foundation.org>,
	<ryan.roberts@arm.com>, <andrew+kernel@donnellan.id.au>,
	<rmclure@linux.ibm.com>, <baolin.wang@linux.alibaba.com>,
	<kevin.brodsky@arm.com>, <tj@kernel.org>, <kas@kernel.org>,
	<anshuman.khandual@arm.com>, <linu.cherian@arm.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mm@kvack.org>,
	<wangkefeng.wang@huawei.com>, <sunnanyong@huawei.com>
References: <20261214064307.465223-1-tujinjiang@huawei.com>
 <87ik0wgu3p.fsf@DESKTOP-5N7EMDA>
From: Jinjiang Tu <tujinjiang@huawei.com>
In-Reply-To: <87ik0wgu3p.fsf@DESKTOP-5N7EMDA>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemr500001.china.huawei.com (7.202.194.229)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_010007_220940_DAE7D05E 
X-CRM114-Status: GOOD (  18.06  )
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


在 2026/12/14 16:11, Huang, Ying 写道:
> Hi, Jinjiang,
>
> Thanks for your patch!
>
> Jinjiang Tu <tujinjiang@huawei.com> writes:
>
>> On arm64, flush_tlb_fix_spurious_fault_pmd() is meant to flush the TLB for
>> the PMD containing vmf->address, but it may actually flush the TLB of the
>> nearby PMD as well.
>>
>> vmf->address is guaranteed to be PAGE-aligned, but not necessarily
>> PMD-aligned. flush_tlb_fix_spurious_fault_pmd() flushes
>> [address, address + PMD_SIZE) with PMD_SIZE stride. __flush_tlb_range()
>> rounds the start down and rounds the end up to the stride, so the flush
>> covers two PMDs whenever the address is not PMD-aligned.
>>
>> Pass vmf->address & PMD_MASK to flush_tlb_fix_spurious_fault_pmd() instead,
>> so the flush covers only the PMD that contains the faulting address.
>>
>> Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
>> Signed-off-by: Jinjiang Tu <tujinjiang@huawei.com>
>> ---
>>   arch/arm64/include/asm/pgtable.h | 2 +-
>>   mm/memory.c                      | 2 +-
>>   2 files changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
>> index a474c9fb485a..5e2abdb2f370 100644
>> --- a/arch/arm64/include/asm/pgtable.h
>> +++ b/arch/arm64/include/asm/pgtable.h
>> @@ -104,7 +104,7 @@ static inline void arch_leave_lazy_mmu_mode(void)
>>   	__flush_tlb_page(vma, address, TLBF_NOBROADCAST | TLBF_NONOTIFY)
>>   
>>   #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp)			\
>> -	__flush_tlb_range(vma, address, address + PMD_SIZE, PMD_SIZE, 2,	\
>> +	__flush_tlb_range(vma, address, (address) + PMD_SIZE, PMD_SIZE, 2,	\
>>   			  TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)
>>   
>>   #ifdef CONFIG_ARM64_PA_BITS_52
>> diff --git a/mm/memory.c b/mm/memory.c
>> index 7d09749c2676..981265266eaa 100644
>> --- a/mm/memory.c
>> +++ b/mm/memory.c
>> @@ -6625,7 +6625,7 @@ static void fix_spurious_fault(struct vm_fault *vmf,
>>   			flush_tlb_fix_spurious_fault(vmf->vma, vmf->address,
>>   						     vmf->pte);
>>   		else
>> -			flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address,
>> +			flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address & PMD_MASK,
>>   							 vmf->pmd);
>>   	}
>>   }
> Is it better to restrict the change in arch/arm64?  That is, something
> like below,

Although only arm64 implements flush_tlb_fix_spurious_fault_pmd() now,
other architectures may need the same helper later. Since this is a PMD-related
function, we would generally expect the address argument to be PMD-aligned.

I think both changes are ok. If you prefer the arm64-only change, I will resend.

> #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp)			\
> 	__flush_tlb_range(vma, (address) & PMD_MASK, ((address) + PMD_SIZE) & PMD_MASK, \
>                            PMD_SIZE, 2, TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)
>
> ---
> Best Regards,
> Huang, Ying

