Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE84A606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=19g11Yto;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAdcnyCD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7kGwqfZEIdiK7Z374ETnYkNTq5J2mSKDF3yDw0fscp8=; b=19g11YtoHL+TbKgbyxPxtiZL0g
	wIOiTbhDa+Up7F5RMVQesahSAsdNBNSIyhD+VP7H2k85jd48r5G7Eo234yuDXmVdSU5bgsRE9tJzq
	HL+3HYPyLq+GAJIzmIDrv552D6E69/uVioppo7Q6sNyZo4EE/u+7n3oSeCLBhFEzfZmY+8v9EwfKB
	Pe+Iie4TzBs+iKJv9u8S8RhPulqy4Uygq2JKbWfuxzg6qyoP/P6C3xdixgmRStOQY5d/cr4RGOZxc
	AxVB5tjwIXClSyjFGYP4wMLN2gnAdT3N3IcTE4qeLbg1FJV96QUS8jbn1ehJK3joM5NuJqH9Q2d5n
	wn2N7deQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeE6o-0000000HJtd-24Io;
	Thu, 17 Dec 2026 16:13:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeE6n-0000000HJtU-1TmK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:13:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9998060E4C;
	Thu, 17 Dec 2026 16:13:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5B031F000DE;
	Thu, 17 Dec 2026 16:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524012;
	bh=7kGwqfZEIdiK7Z374ETnYkNTq5J2mSKDF3yDw0fscp8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DAdcnyCDDpARxZIFWHvCvOZ54W3dVa0Nt2O3dx7a/SHj86VyR/tuhtlz537nBtgGR
	 EqTHrSJYvvWt19lT7TVfeWe/G9jYfgYaiK5DELdaPXRoi1WcyxsX1Acifrp/LqKb8j
	 iejH2+1GcnzmnLL7cwk15VD/Rm6MtRxtcZJ4ZI53WH1Vv/B/YFDBWvtGYEji4nR8Lt
	 5WcodtSMKnmPUpE4IeHd9LjYI7jyPo1F2sFFw+y+4YEB1KqRigdTZ4C14jOZnloxyC
	 A6A2y16DW8A7Sf79GeSpeJSIUz5U3ZBrvQt3fAHMKOc61MnpR5wXzhKmTCqusCWLo5
	 9BXkgHjt/6CVw==
Date: Thu, 17 Dec 2026 16:13:26 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Usama Arif <usama.arif@linux.dev>
Cc: leo.bras@arm.com, maz@kernel.org, oupton@kernel.org, 
	fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com, 
	rkeilty@meta.com, atish.patra@linux.dev, dgreid@meta.com
Subject: Re: [PATCH v4] KVM: arm64: Size the stage-2 memcaches from the IPA
 limit
Message-ID: <ayQIfsrnk0xqCq9Y@gremlin>
References: <20261217152521.806062-1-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217152521.806062-1-usama.arif@linux.dev>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 07:25:21AM -0800, Usama Arif wrote:
> When fewer than kvm_mmu_cache_min_pages() pages are left, a stage-2
> fault that may need new tables refills the vCPU's memcache to
> KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE, 40 on arm64, although one map
> allocates at most kvm_mmu_cache_min_pages(), 3 or fewer. Only vCPU
> destruction frees the memcache, so the rest stays allocated: up to
> 2.5 MiB per vCPU with 64 KiB pages. On a 64 KiB host running 101 VMs
> with 4 vCPUs and 1 GiB each, the memcaches held 986 MiB, against 25 MiB
> of stage-2 tables in use.
>
> Size the memcaches for one map on the deepest stage-2 the host
> supports, the one for kvm_ipa_limit, so that a refill covers a map on
> any of a VM's stage-2s. A memcache's capacity can't change once it has
> been used, and with NV the vCPU's memcache also feeds the shadow
> stage-2s, which are sized from kvm_ipa_limit.
> kvm_phys_addr_ioremap()'s temporary memcache uses the same capacity.
> The pKVM hypervisor memcache and the eager split cache are unchanged.
>
> kvm_get_vtcr() uses at least 2 levels, and the capacity has to assume
> the same, or it would be 0 with 64 KiB pages and a 32-bit IPA limit.
> Move that minimum into stage2_pgtable_levels(), which only
> kvm_get_vtcr() used.
>
> With a 48-bit IPA limit, the capacity is 3 pages with 4 KiB pages and
> 2 with 16 KiB and 64 KiB pages, so the memcaches on the host above hold
> at most 51 MiB instead of 986 MiB, saving at least 935 MiB. Stage-2
> faults took as long as with 40 on 4 KiB, 16 KiB and 64 KiB kernels, and
> so did block splits under dirty logging with 4 KiB pages. With 16 KiB
> and 64 KiB pages, splits were up to about 0.1 ms per VM faster with 40,
> which allocates their tables in advance and in bigger batches.
>
> Suggested-by: Marc Zyngier <maz@kernel.org>
> Suggested-by: Leonardo Bras <leo.bras@arm.com>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Thanks, LGTM, so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Also tested locally and all good, with pre-fault self tests all passing, so:

Tested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
> This depends on Lorenzo's "KVM: arm64: Unconditionally top up the mmu
> memcache on user fault" [1]. Without it, a permission fault that has to
> install a new mapping can find the memcache empty, as it already can
> with 40, and a smaller capacity makes that easier to hit.

Thanks!

>
> v3 -> v4: https://lore.kernel.org/all/20261207144504.1408220-1-usama.arif@linux.dev/
> - Retitle, as the patch doesn't use kvm_mmu_cache_min_pages() (Lorenzo).
> - Move kvm_get_vtcr()'s minimum of 2 levels, and its comment, into
>   stage2_pgtable_levels() (Lorenzo).
> - State the dependency on [1] (Lorenzo).
>
> v2 -> v3: https://lore.kernel.org/all/20261130143039.867874-1-usama.arif@linux.dev/
> - One capacity per host from kvm_ipa_limit, computed at top-up, instead
>   of one per VM in struct kvm_arch (Leo).
> - Cover one map instead of two. 2x and 4x were no faster than 1x [2].
>
> [1] https://lore.kernel.org/all/20261203-fix-nv-cache-topup-v2-1-afc8fc1f87a2@kernel.org/
> [2] https://lore.kernel.org/all/25bc8bdf-53b4-40ad-ad56-db71aedd0d23@linux.dev/
> ---
>  arch/arm64/include/asm/stage2_pgtable.h |  6 +++++-
>  arch/arm64/kvm/hyp/pgtable.c            |  6 ------
>  arch/arm64/kvm/mmu.c                    | 17 ++++++++++++++---
>  3 files changed, 19 insertions(+), 10 deletions(-)
>
> diff --git a/arch/arm64/include/asm/stage2_pgtable.h b/arch/arm64/include/asm/stage2_pgtable.h
> index cf57da90b5d152..40544920170250 100644
> --- a/arch/arm64/include/asm/stage2_pgtable.h
> +++ b/arch/arm64/include/asm/stage2_pgtable.h
> @@ -8,6 +8,7 @@
>  #ifndef __ARM64_S2_PGTABLE_H_
>  #define __ARM64_S2_PGTABLE_H_
>
> +#include <linux/minmax.h>
>  #include <linux/pgtable.h>
>
>  /*
> @@ -19,8 +20,11 @@
>   * IPA_SHIFT at stage2 expected by the hardware can be calculated using
>   * the same logic used for the (non-collapsible) stage1 page tables but for
>   * (IPA_SHIFT - 4).
> + *
> + * Use a minimum 2 level page table to prevent splitting host PMD huge pages
> + * at stage2.
>   */
> -#define stage2_pgtable_levels(ipa)	ARM64_HW_PGTABLE_LEVELS((ipa) - 4)
> +#define stage2_pgtable_levels(ipa)	max(ARM64_HW_PGTABLE_LEVELS((ipa) - 4), 2)
>  #define kvm_stage2_levels(mmu)		VTCR_EL2_LVLS((mmu)->vtcr)
>
>  /*
> diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
> index 45bb3247312c42..9fe6c0a3b09d28 100644
> --- a/arch/arm64/kvm/hyp/pgtable.c
> +++ b/arch/arm64/kvm/hyp/pgtable.c
> @@ -621,13 +621,7 @@ u64 kvm_get_vtcr(u64 mmfr0, u64 mmfr1, u32 phys_shift)
>
>  	vtcr |= FIELD_PREP(VTCR_EL2_PS, kvm_get_parange(mmfr0));
>  	vtcr |= FIELD_PREP(VTCR_EL2_T0SZ, (UL(64) - phys_shift));
> -	/*
> -	 * Use a minimum 2 level page table to prevent splitting
> -	 * host PMD huge pages at stage2.
> -	 */
>  	lvls = stage2_pgtable_levels(phys_shift);
> -	if (lvls < 2)
> -		lvls = 2;
>
>  	/*
>  	 * When LPA2 is enabled, the HW supports an extra level of translation
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index d95465b86fa626..0d5dedd5390b6d 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -994,6 +994,16 @@ static int kvm_init_ipa_range(struct kvm_s2_mmu *mmu, unsigned long type)
>  	return 0;
>  }
>
> +/*
> + * A memcache's capacity can't change once used, and a vCPU's memcache also
> + * feeds the shadow stage-2s, so cover a map on the deepest stage-2 the host
> + * supports: the one for kvm_ipa_limit.
> + */
> +static int kvm_mmu_cache_capacity(void)
> +{
> +	return stage2_pgtable_levels(get_kvm_ipa_limit()) - 1;
> +}
> +
>  /*
>   * Assume that @pgt is valid and unlinked from the KVM MMU to free the
>   * page-table without taking the kvm_mmu_lock and without performing any
> @@ -1317,8 +1327,8 @@ int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
>  	guest_ipa &= PAGE_MASK;
>
>  	for (addr = guest_ipa; addr < guest_ipa + size; addr += PAGE_SIZE) {
> -		ret = kvm_mmu_topup_memory_cache(&cache,
> -						 kvm_mmu_cache_min_pages(mmu));
> +		ret = __kvm_mmu_topup_memory_cache(&cache, kvm_mmu_cache_capacity(),
> +						   kvm_mmu_cache_min_pages(mmu));
>  		if (ret)
>  			break;
>
> @@ -1671,7 +1681,8 @@ static int topup_mmu_memcache(struct kvm_s2_mmu *mmu, void *memcache)
>  	int min_pages = kvm_mmu_cache_min_pages(mmu);
>
>  	if (!is_protected_kvm_enabled())
> -		return kvm_mmu_topup_memory_cache(memcache, min_pages);
> +		return __kvm_mmu_topup_memory_cache(memcache, kvm_mmu_cache_capacity(),
> +						    min_pages);
>
>  	return topup_hyp_memcache(memcache, min_pages);
>  }
> --
> 2.53.1-Meta
>

--
Cheers, Lorenzo

