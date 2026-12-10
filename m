Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FA0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TcmAZ7PG;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LKKUzeuc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vdt0QIeREVu7ZCTMmnFp0I1lM/e47aw9a+D4I3q3nR4=; b=TcmAZ7PGYkUGPCeF4lCTrP72Qz
	zlDVEtGvcg8CYWXQVf+I2fDL5zYTagT3eKMRSPKYNrwLy1W9Tc3g/cQQcYRpN3Y0yRERilDotOTP+
	NmZPpmNhfDECg9cDV4OQsvFyzWpMd/n6tvGyCrmlrX/HX8NnR53qLcoGAS3WHntBsHcUzmc8qkqZj
	lMUQC/mHP+hyYWX3DzYfJcqZV4DZezgWvsIMn4cLiAn2H9Pb4rH3PUnBFMUJhjibMUHvT/ld30ywC
	MFAdODqu+TiyVie9tSSh5wInhMY/FDGwDNJ4bo59qwAKrTxiJ7fzkF4ikOXlmGBvZkw7O0IhjqmwH
	1qTJrLuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc2n-0000000EgwZ-2uw0;
	Thu, 10 Dec 2026 11:10:37 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc2e-0000000Egr4-0QJF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:10:29 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E5BA01476;
	Thu, 10 Dec 2026 03:10:24 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6C96A3F7B4;
	Thu, 10 Dec 2026 03:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796901027; bh=9H/sDvieOUJfOHbQWiL7vft4n81YvUCQSXs7jdhgenk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=LKKUzeucHnaICG8gm4p8Bgsme3Gl55AQ+dmOA7ojUhUkgFhiTXAiKlG2ubf+SmE5q
	 aIInry6sZQuTCwXy75w+xmNnK2B513LYrC5hTboRVkR9ntEHYH1DpbZtQUgA6EoXFu
	 DVohsP5J01PnbKSxJFJqa37PqZ1RbpUwf98XrC+o=
Date: Thu, 10 Dec 2026 11:10:21 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Atish Patra <atish.patra@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Raghavendra Rao Ananta <rananta@google.com>,
	Shaoqin Huang <shahuang@redhat.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	Atish Patra <atishp@meta.com>
Subject: Re: [PATCH] KVM: arm64: Skip deferred TLB invalidation for empty
 unmaps
Message-ID: <axqInVyv9uf2RYjh@arm.com>
References: <20261210-kvm-arm64-s2-empty-unmap-tlbi-v1-1-5bc8ec92fd4e@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-kvm-arm64-s2-empty-unmap-tlbi-v1-1-5bc8ec92fd4e@meta.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_031028_222079_4144E33A 
X-CRM114-Status: GOOD (  30.23  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Atish,

On Thu, Dec 10, 2026 at 12:42:59AM -0800, Atish Patra wrote:
> From: Atish Patra <atishp@meta.com>
> 
> Since commit 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions
> for unmap"), kvm_pgtable_stage2_unmap() on CPUs with FEAT_TLBIRANGE and
> stage-2 FWB defers the invalidation to one range TLBI after the walk.
> But it gets issued even if the walk did not find a valid PTE.
> Before that commit and CPUs without the above features doesn't issue
> a TLBI if PTE is not cleared.
> 
> This is costly in the usecase where guest memory was never touched and
> has no stage-2 mapping. As unmapping still pays a broadcast TLBI and DSB.
> For example, a VMM that discards ballooned pages hits this for every page
> the guest has not used.
> 
> Only issue the range TLBI if the walk found a valid PTE.
> 
> Here are some test results On NVIDIA Grace with this patch on
> top of 7.4-rc5+(kvmarm/next). The VMs are configured with a 6GB initial
> inflated virtio-balloon and init_on_alloc was set to zero.
> 
>                  kvmarm/next   patched
>   wall time       494/517 ms    345 ms
>   VMM CPU time   1.26/1.28 s    0.76 s
>   range TLBIs          98304        68

I have a similar patch measuring a VM snapshot restore performance. This
reduced the restore-to-vsock-response time by about 19% (Graviton 5).
With heavier workloads the improvement was closer to 3%, depending on
how much CoW the VM triggered. In our case, fault-around installed host
PTEs in the VMM before the guest had corresponding stage-2 mappings.
Later CoW triggered KVM unmaps that often found no stage-2 leaf to
remove.

In our scenario (short-lived VMs), we expect most of the savings to come
early, around restore, when CoW triggers many of these empty stage-2
unmaps. As the VM runs longer, those savings account for a smaller
fraction of the total elapsed time.

> Fixes: 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions for unmap")

Fixes I guess it's fine, maybe even cc stable if we can show some
numbers for the regression introduced by the commit above.

> Signed-off-by: Atish Patra <atishp@meta.com>
> ---
>  arch/arm64/kvm/hyp/pgtable.c | 22 +++++++++++++++++-----
>  1 file changed, 17 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
> index 3ae165789ba85..45bb3247312c4 100644
> --- a/arch/arm64/kvm/hyp/pgtable.c
> +++ b/arch/arm64/kvm/hyp/pgtable.c
> @@ -914,11 +914,17 @@ static bool stage2_unmap_defer_tlb_flush(struct kvm_pgtable *pgt)
>  	return system_supports_tlb_range() && cpus_have_final_cap(ARM64_HAS_STAGE2_FWB);
>  }
>  
> +struct stage2_unmap_data {
> +	struct kvm_pgtable	*pgt;
> +	bool			flush_required;
> +};
> +
>  static void stage2_unmap_put_pte(const struct kvm_pgtable_visit_ctx *ctx,
>  				struct kvm_s2_mmu *mmu,
>  				struct kvm_pgtable_mm_ops *mm_ops)
>  {
> -	struct kvm_pgtable *pgt = ctx->arg;
> +	struct stage2_unmap_data *data = ctx->arg;
> +	struct kvm_pgtable *pgt = data->pgt;
>  
>  	/*
>  	 * Clear the existing PTE, and perform break-before-make if it was
> @@ -931,7 +937,9 @@ static void stage2_unmap_put_pte(const struct kvm_pgtable_visit_ctx *ctx,
>  		if (kvm_pte_table(ctx->old, ctx->level)) {
>  			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
>  				     TLBI_TTL_UNKNOWN);
> -		} else if (!stage2_unmap_defer_tlb_flush(pgt)) {
> +		} else if (stage2_unmap_defer_tlb_flush(pgt)) {
> +			data->flush_required = true;
> +		} else {
>  			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
>  				     ctx->level);
>  		}
> @@ -1178,7 +1186,8 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
>  static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
>  			       enum kvm_pgtable_walk_flags visit)
>  {
> -	struct kvm_pgtable *pgt = ctx->arg;
> +	struct stage2_unmap_data *data = ctx->arg;
> +	struct kvm_pgtable *pgt = data->pgt;
>  	struct kvm_s2_mmu *mmu = pgt->mmu;
>  	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
>  	kvm_pte_t *childp = NULL;
> @@ -1221,14 +1230,17 @@ static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
>  int kvm_pgtable_stage2_unmap(struct kvm_pgtable *pgt, u64 addr, u64 size)
>  {
>  	int ret;
> +	struct stage2_unmap_data data = {
> +		.pgt = pgt,
> +	};
>  	struct kvm_pgtable_walker walker = {
>  		.cb	= stage2_unmap_walker,
> -		.arg	= pgt,
> +		.arg	= &data,
>  		.flags	= KVM_PGTABLE_WALK_LEAF | KVM_PGTABLE_WALK_TABLE_POST,
>  	};
>  
>  	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
> -	if (stage2_unmap_defer_tlb_flush(pgt))
> +	if (data.flush_required)
>  		/* Perform the deferred TLB invalidations */
>  		kvm_tlb_flush_vmid_range(pgt->mmu, addr, size);

The patch looks good to me. It skips the deferred range TLBI when the
walk removed no valid leaf mappings.

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

