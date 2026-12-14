Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8293606A6AE
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PgdvYdL5;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Fup+UIgD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wYVzSvBuIeeLQ756o4BOdMiOEaiiA4kri7B/tJeUJss=; b=PgdvYdL5sCV16eAeCOQlpoTaek
	nDuy/5y8b3Gay0u5auZHqNX5ur2hB4rgyuGOFzRCXAx6VsTNAlvJxyzUVTEb+uccGfwycMvoLkpJ1
	RMfm038BfICVD6+OhQV4WSgVNx2z5D0gClTArWnyCn/DmhCFUqSBBuIkUn/4794oZX91fwPn2c0e1
	Kt+0DQe1T9UFqAUd/xF/HQWJVGvFXeJMf2lSI7PKqsAjhtvbveroTg/nqpSL3pWDZXyqoXv0+ymlu
	V0EEzP7X/y1pjbDRHkbSi8pfdwaqK2ByDeyLTz398Aiezijmf8+8ETiSkNcfdHFWCb5jYA1S1q2pF
	qJI00tog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd19a-00000006dR4-0cVw;
	Mon, 14 Dec 2026 08:11:26 +0000
Received: from out30-130.freemail.mail.aliyun.com ([115.124.30.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd19W-00000006dQZ-0phL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:11:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797235876; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=wYVzSvBuIeeLQ756o4BOdMiOEaiiA4kri7B/tJeUJss=;
	b=Fup+UIgDquw0YDSLJ3ray0RCn8lD8X1RNMOHoSkwBYwatk5JT5EE0+tFJnCzrYocW5zWni0JJvIcTDoDDUmcuQY0P5/G1rgm1gX/c4JBiScz9PtBUA2+aUftoB4N2DfgXmwsEzIJJVwgu/6Rb8tb28uYAhbF3rYqVXScdwty7Pk=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R931e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=23;SR=0;TI=SMTPD_---0XH8rVhb_1797235867;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XH8rVhb_1797235867 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:11:15 +0800
From: "Huang, Ying" <ying.huang@linux.alibaba.com>
To: Jinjiang Tu <tujinjiang@huawei.com>
Cc: <catalin.marinas@arm.com>,  <will@kernel.org>,  <mark.rutland@arm.com>,
  <david@kernel.org>,  <liam@infradead.org>,  <vbabka@kernel.org>,
  <rppt@kernel.org>,  <mhocko@suse.com>,  <akpm@linux-foundation.org>,
  <ryan.roberts@arm.com>,  <andrew+kernel@donnellan.id.au>,
  <rmclure@linux.ibm.com>,  <baolin.wang@linux.alibaba.com>,
  <kevin.brodsky@arm.com>,  <tj@kernel.org>,  <kas@kernel.org>,
  <anshuman.khandual@arm.com>,  <linu.cherian@arm.com>,
  <linux-arm-kernel@lists.infradead.org>,  <linux-mm@kvack.org>,
  <wangkefeng.wang@huawei.com>,  <sunnanyong@huawei.com>
Subject: Re: [PATCH] mm: fix excessive TLB flush for spurious PMD faults
In-Reply-To: <20261214064307.465223-1-tujinjiang@huawei.com> (Jinjiang Tu's
	message of "Mon, 14 Dec 2026 14:43:07 +0800")
References: <20261214064307.465223-1-tujinjiang@huawei.com>
Date: Mon, 14 Dec 2026 16:11:06 +0800
Message-ID: <87ik0wgu3p.fsf@DESKTOP-5N7EMDA>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ascii
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_001122_930850_9C78B5C0 
X-CRM114-Status: GOOD (  18.30  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Jinjiang,

Thanks for your patch!

Jinjiang Tu <tujinjiang@huawei.com> writes:

> On arm64, flush_tlb_fix_spurious_fault_pmd() is meant to flush the TLB for
> the PMD containing vmf->address, but it may actually flush the TLB of the
> nearby PMD as well.
>
> vmf->address is guaranteed to be PAGE-aligned, but not necessarily
> PMD-aligned. flush_tlb_fix_spurious_fault_pmd() flushes
> [address, address + PMD_SIZE) with PMD_SIZE stride. __flush_tlb_range()
> rounds the start down and rounds the end up to the stride, so the flush
> covers two PMDs whenever the address is not PMD-aligned.
>
> Pass vmf->address & PMD_MASK to flush_tlb_fix_spurious_fault_pmd() instead,
> so the flush covers only the PMD that contains the faulting address.
>
> Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
> Signed-off-by: Jinjiang Tu <tujinjiang@huawei.com>
> ---
>  arch/arm64/include/asm/pgtable.h | 2 +-
>  mm/memory.c                      | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
> index a474c9fb485a..5e2abdb2f370 100644
> --- a/arch/arm64/include/asm/pgtable.h
> +++ b/arch/arm64/include/asm/pgtable.h
> @@ -104,7 +104,7 @@ static inline void arch_leave_lazy_mmu_mode(void)
>  	__flush_tlb_page(vma, address, TLBF_NOBROADCAST | TLBF_NONOTIFY)
>  
>  #define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp)			\
> -	__flush_tlb_range(vma, address, address + PMD_SIZE, PMD_SIZE, 2,	\
> +	__flush_tlb_range(vma, address, (address) + PMD_SIZE, PMD_SIZE, 2,	\
>  			  TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)
>  
>  #ifdef CONFIG_ARM64_PA_BITS_52
> diff --git a/mm/memory.c b/mm/memory.c
> index 7d09749c2676..981265266eaa 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -6625,7 +6625,7 @@ static void fix_spurious_fault(struct vm_fault *vmf,
>  			flush_tlb_fix_spurious_fault(vmf->vma, vmf->address,
>  						     vmf->pte);
>  		else
> -			flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address,
> +			flush_tlb_fix_spurious_fault_pmd(vmf->vma, vmf->address & PMD_MASK,
>  							 vmf->pmd);
>  	}
>  }

Is it better to restrict the change in arch/arm64?  That is, something
like below,

#define flush_tlb_fix_spurious_fault_pmd(vma, address, pmdp)			\
	__flush_tlb_range(vma, (address) & PMD_MASK, ((address) + PMD_SIZE) & PMD_MASK, \
                          PMD_SIZE, 2, TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)

---
Best Regards,
Huang, Ying

