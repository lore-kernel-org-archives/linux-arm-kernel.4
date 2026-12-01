Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EF0606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZFH23BHT;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kMHY9UbH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QFs758BNDbkXW8Y2BGcc9fOM9tMxuQMIFTMbTl/MQFQ=; b=ZFH23BHTHURwIuMLum+CGzJNc8
	1mlclg+1v7MCf90F+rsmDmqps2FLrg8jfhsly2K97Fn35gFYcf/vq8fXobfvEgW3/QCN0PGGCAhDI
	XWSs4ZyeuEWWn9MVLc6ymfNXNAl+Yb+n8v5pEdxiGe4u4Mx0WC0fWYDXMwGc4Sj2CF4XMDzc4WJ3c
	MSi4d/YtUrYELIDTg7HgE0S1mae5SKLoSy7/G1sAQgWQWu8eELbt4E6s6CxcZkynvjdmmSlS5oPE/
	A0s+xqNwhuqM0xZmu8oLqNNQZ2GEl/xfXxhAjgCk0pVWbmAbFs0kkoNeDDo4EHsaDSAEso9zcNucl
	7/bb+gRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJgS-0000000774K-3SyI;
	Tue, 01 Dec 2026 08:57:56 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJg7-000000076pz-1I6c
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:57:52 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2D86814BF;
	Tue,  1 Dec 2026 00:57:29 -0800 (PST)
Received: from thinkpad-e142931.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B555C3F86F;
	Tue,  1 Dec 2026 00:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796115452; bh=pdeJjGsPJU4PpyPhhVrQdE/NVkTdbfiyMigrjicyak0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=kMHY9UbHVLFmaWzP3fEBdEtJi5QETTyKezg9rpVlQOmDrrXBVeVaUL8EuO+HEfDdq
	 2Yq2R048jaUbTBcdkSOjT82pESMQAgeBwWV85Oxy7nzqx6Al15IZChgWQnRMKrYnXh
	 l0fo6grbaEi29sm9k3EAJAF/HwhCOOW0QUgEtSu4=
Date: Tue, 1 Dec 2026 08:57:16 +0000
From: Wei-Lin Chang <weilin.chang@arm.com>
To: Aashish Sharma <aashish@aashishsharma.net>, 
	Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Ricardo Koller <ricarkol@google.com>, Shaoqin Huang <shahuang@redhat.com>, 
	Gavin Shan <gshan@redhat.com>, kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] KVM: arm64: Do not free split_page_cache in
 kvm_arch_flush_shadow_all()
Message-ID: <c2tvglbejn3qtwzipopfqiysy3io3mszzfzhb3xnlgmelfp4bi@hxjig5x6jm7s>
References: <20261130221638.3810805-1-aashish@aashishsharma.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130221638.3810805-1-aashish@aashishsharma.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_005735_555796_6C307C8C 
X-CRM114-Status: GOOD (  22.20  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 02:16:38PM -0800, Aashish Sharma wrote:
> kvm_arch_flush_shadow_all() is called from the MMU notifier ->release()
> callback, which can run concurrently from __mmu_notifier_release() and
> mmu_notifier_unregister() when the last mm and KVM fd references are
> dropped at the same time. Calling kvm_uninit_stage2_mmu() there invokes
> kvm_mmu_free_memory_cache() without locking, which is not thread-safe
> and can double-free split_page_cache.
> 
> Remove kvm_uninit_stage2_mmu() and call kvm_free_stage2_pgd() directly
> in kvm_arch_flush_shadow_all() and on the kvm_arch_init_vm() error path
> (where split_page_cache is still empty). Keep freeing both the stage-2
> PGD and split_page_cache in kvm_arch_destroy_vm(), which runs once after
> mmu_notifier_unregister() completes and all VM references are gone (see
> commit a3ca3bfd01b7 ("KVM: arm64: Destroy stage-2 page-table in
> kvm_arch_destroy_vm()")).
> 
> Fixes: e7bf7a490c68 ("KVM: arm64: Split huge pages when dirty logging is enabled")
> Cc: <stable@vger.kernel.org> # 6.6.x: a3ca3bfd01b7: KVM: arm64: Destroy stage-2 page-table in kvm_arch_destroy_vm()
> Cc: <stable@vger.kernel.org> # 6.6.x
> Suggested-by: Wei-Lin Chang <weilin.chang@arm.com>
> Signed-off-by: Aashish Sharma <aashish@aashishsharma.net>

*Facepalm*
Sorry, I forgot to think about the backport and made this complex.
However v1 won't apply to 6.6.x either because of nested.

With this maybe we can take the v2 first, then provide the fix for
earlier versions later.

For the patch:
Reviewed-by: Wei-Lin Chang <weilin.chang@arm.com>

Thanks,
Wei-Lin Chang

> ---
> Changes in v2:
> - Remove kvm_uninit_stage2_mmu() completely (including its prototype in
>   kvm_mmu.h) and inline its remaining callers, as suggested by Wei-Lin
>   Chang.
> - Drop the inaccurate claim in the commit message that VM ioctls can
>   race with ->release() (pointed out by Wei-Lin Chang).
> - Link to v1: https://lore.kernel.org/all/20261124224959.685002-1-aashish@aashishsharma.net/
> 
>  arch/arm64/include/asm/kvm_mmu.h | 1 -
>  arch/arm64/kvm/arm.c             | 5 +++--
>  arch/arm64/kvm/mmu.c             | 6 ------
>  arch/arm64/kvm/nested.c          | 2 +-
>  4 files changed, 4 insertions(+), 10 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
> index 32392abf2e21..69de28228c7f 100644
> --- a/arch/arm64/include/asm/kvm_mmu.h
> +++ b/arch/arm64/include/asm/kvm_mmu.h
> @@ -189,7 +189,6 @@ void kvm_stage2_wp_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t e
>  
>  void stage2_unmap_vm(struct kvm *kvm);
>  int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type);
> -void kvm_uninit_stage2_mmu(struct kvm *kvm);
>  void kvm_free_stage2_pgd(struct kvm_s2_mmu *mmu);
>  int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
>  			  phys_addr_t pa, unsigned long size, bool writable);
> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 157bf4b81202..9dfa1a81e5c2 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -303,7 +303,7 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
>  	return 0;
>  
>  err_uninit_mmu:
> -	kvm_uninit_stage2_mmu(kvm);
> +	kvm_free_stage2_pgd(&kvm->arch.mmu);
>  	kvm_destroy_nested(kvm);
>  err_free_cpumask:
>  	free_cpumask_var(kvm->arch.supported_cpus);
> @@ -354,7 +354,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
>  	if (is_protected_kvm_enabled())
>  		pkvm_destroy_hyp_vm(kvm);
>  
> -	kvm_uninit_stage2_mmu(kvm);
> +	kvm_free_stage2_pgd(&kvm->arch.mmu);
> +	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
>  	kvm_destroy_mpidr_data(kvm);
>  
>  	kfree(kvm->arch.sysreg_masks);
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db7..8610c9d091c1 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1117,12 +1117,6 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
>  	return err;
>  }
>  
> -void kvm_uninit_stage2_mmu(struct kvm *kvm)
> -{
> -	kvm_free_stage2_pgd(&kvm->arch.mmu);
> -	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
> -}
> -
>  static void stage2_unmap_memslot(struct kvm *kvm,
>  				 struct kvm_memory_slot *memslot)
>  {
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 4d83281a7a28..2440ad9fed87 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -1472,7 +1472,7 @@ void kvm_arch_flush_shadow_all(struct kvm *kvm)
>  		if (!WARN_ON(atomic_read(&mmu->refcnt)))
>  			kvm_free_stage2_pgd(mmu);
>  	}
> -	kvm_uninit_stage2_mmu(kvm);
> +	kvm_free_stage2_pgd(&kvm->arch.mmu);
>  }
>  
>  /*
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> -- 
> 2.56.1.911.g883d8bcb20-goog
> 

