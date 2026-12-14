Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA4C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o7ml2UL+;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QifqRRVd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WaI6XBVfz3fS2qN5XmgzU7xT9fil/ivhKjyiy4v2TlU=; b=o7ml2UL+qBYVZrvQ0+4rKZAF3h
	uWkEqUzBRInoZPqt+eoEuEqfJu0yPQNgCcnR1+lgiSwvoxNoIza5AQ+uqZqfEO03/8cLZtmHAB6XM
	7TDQthewrphRFVzMnBhU0/GI2cKZQMCBibpXIuFTqp6ZqJGNTUjUPejZPPDaa74WlLpwFsRoH+wHb
	jJWCXDsubv5YCFUQkAobUZxcWdaejiS230cq1KK4PFCDu5Clrf2+b+IjOgE5loVqCfWpPkyvJBm+R
	lBRTewH+yWAQ0wrCd0cu6LGTURsyS6p2VfKX6w04Mz0EJ9NO70u2ioyKISG/CSDJLKWqkDG9J0uRj
	3FLP1gKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1QM-00000006gHY-0xRE;
	Mon, 14 Dec 2026 08:28:46 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1QI-00000006gFS-0t2k
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:28:44 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A56EA143D;
	Mon, 14 Dec 2026 00:28:36 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9CB5B3F86F;
	Mon, 14 Dec 2026 00:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797236919; bh=6aVv4fOf2wJXD237Zyw2AvKpRbWQJe+j9AZLC5zqjPM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=QifqRRVdKR6MQ3rKmoT//Brm8vFOMjOKclVmNGxmEJt5qm3nwxEiPwB8e+dxVueZY
	 nN+b9+18Yycy/6QK2YwO5g09pQqvzpDuhHm9hvcb9T5uv7EzB+SFwVgs+kgbNLWkSn
	 BwExS9nFffj41Qxmoxvdbn2h/55ITsbTXYOBo8Ts=
Date: Mon, 14 Dec 2026 13:58:36 +0530
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: Jinjiang Tu <tujinjiang@huawei.com>
Cc: ying.huang@linux.alibaba.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, david@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	rppt@kernel.org, mhocko@suse.com, akpm@linux-foundation.org, ryan.roberts@arm.com, 
	andrew+kernel@donnellan.id.au, rmclure@linux.ibm.com, baolin.wang@linux.alibaba.com, 
	kevin.brodsky@arm.com, tj@kernel.org, kas@kernel.org, linu.cherian@arm.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, wangkefeng.wang@huawei.com, 
	sunnanyong@huawei.com
Subject: Re: [PATCH] mm: fix excessive TLB flush for spurious PMD faults
Message-ID: <mpbznkmqz5hmmpn53ihuh2v4zbxvlt7qcfz62u2op2uojsfz2p@h2ha3ezh4jni>
References: <20261214064307.465223-1-tujinjiang@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214064307.465223-1-tujinjiang@huawei.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_002842_590985_F2599A20 
X-CRM114-Status: GOOD (  20.23  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:43:07PM +0800, Jinjiang Tu wrote:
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

What is achieved with this change if the caller has already ensured
to pass down a PMD aligned address ?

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
> -- 
> 2.43.0
> 
> 

