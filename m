Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD810606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 20:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Ou+Ro7i;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XySr9vmJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JxWXUUPofOnwQrv//LTxTWDmOcXHROG3qppRmxaIe7o=; b=3Ou+Ro7iZGUlgMrMCifitNj2sp
	7kSRFfKlarKe5HVqunCPuaLVGKOT6MeRm0JKmRxi+DWa5LXK7b2mazoaWvNmFOehZMIubTT1YUAhC
	bal6ZBzHIyVA73+6dPULpSeni4Ip+NH8yZfkVnzKewrM4XZflhk/4L36R/9yDPZnQkA0oRs3KxUp7
	DbK9xyJ9ooh6RhX6cYqDfg9Gmxs7uT1hnPYbYuxlST5Xg+cI1Q8HUAFV74Zqh426EP/n/h1LWQN8b
	oIvBaHI0lh44wJcp+hGzO7BezYk5vBfdoLP/PFtn25wad7YgASZPLgngv5uyz399FbRf2KmKqi45f
	Q9PrroaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrA9-0000000ClZ7-3di3;
	Wed, 02 Dec 2026 20:42:49 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrA7-0000000ClYV-0br2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 20:42:48 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso164811225e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 12:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796244165; x=1796848965; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JxWXUUPofOnwQrv//LTxTWDmOcXHROG3qppRmxaIe7o=;
        b=XySr9vmJ4IeV+EjL92FHhJio5ect1aWIcdSit9+QrlT8cUBrdZeWZqt/zgI/uURjT9
         c/5Si0oTZUYRGMv9Gu12zUzadXwh2waISAfXuF+yZYUpsj7eTyoFCIn4ioqxjDJca9xk
         tJmC/PMJKRo3n28hvSLDPfVUyczleVVdlDEOeEuTGx4kfWsiE4GblVE6+jQYNd4x3oKA
         dd2fAdMihvK7zavDWbglWIQWUenDryWpxIZkzSG1Hr/45e0TQF0/lE12eREb4AhpS2q2
         xIDFg1TPZPSPlrni5qEMbg75ksRpShPD9ldDZLUpP/0mMFXsURAfIWTtdSnHCYoSlQut
         CxQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244165; x=1796848965;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JxWXUUPofOnwQrv//LTxTWDmOcXHROG3qppRmxaIe7o=;
        b=IGbfhyPY6C8vbZNHMbWrHJ1+Za3JPsXOw5x8BKaqK9uZA7b1RRHss3jDUPc9YWPpWK
         y1dihCmwByMC4PLYlNSELlVQX3I3B5l96JRF8om9m3Biu5LY8XUf6Czo7KDEQNsO1dI+
         JjCR3EJAen/wtEqdDPL7XaiG/pleoKDdJ4Xx2sl81A6OIuq3N9q9hTSUzxZef/EbXjhO
         Gdurpep1+R298Fmg3i8q0G7ezL1QbKomdzJLu3VIV7nk6lRGItyvTWRssKiMCcxLQFnm
         yGWYYugwhM7WE1umush4qp2HYTkwkonBFCley7rMgDBA48YsoWYU1ltBwe8HYvsoUXgz
         CLkA==
X-Forwarded-Encrypted: i=1; AL+hErFGVNWhoxF6D1lC5KhChB4/Qs7lh5xzumqJVaB3YhCvu9GfYm73f3wljC/TF4i1968hHLXn7Zey3tsN2mDCyAhv@lists.infradead.org
X-Gm-Message-State: APuU4Z+6sGFi3vaJYj3+AvJJIOtFe9C6bxX3oS2x7kvB6hmnW+1otimv
	Yzf+Igw+I8XEydICkdX9rm4983AWyHmpmkXHfTSLU2r3l9PBSKPqsv7L/i0ZWsDUHQ==
X-Gm-Gg: AZFdTZdWUAKk0TX0KfjbDUDayWYdHPnCeAX0R+rYOgRdCIaR6RLCIitG7c5TUG0UaXC
	9c8FrIl0ktODBUfFQzoRpNpGcc1XdyoGb8EXCH3a5fI0YPH2OGrG/bUVqS9jcuoOHYNssrMj6EX
	mwfTholn086FLd8JLvs5x5ibaveOEuaY1NZyzVOd4P5HtSO6bzAU1imw2LA94VT6CjcF8cdBFHf
	yP+3kk9CpqNa/LN1hGRhm3plr7rOrjjSWA4PMBdDBtfHzFMOI1blHNsf8ft33G8y3N+z6ZCHgLo
	QKrbHowvMSdQsEZ113nLLYlor0VThL/UGurizIz1dEUcjVMYhc2xL8gscoJenDesz81TR37vFQi
	tMKz3gmhgaJ7br9So36yHnkZho0T+so7GL1SFR785Algv3DGEYChjCegUi/57AKchLlsrill487
	MrM8iBiRRRY27CPyxRAP9Ga6QFApcpFEKFXqqLQ5VYk5jpqb1aUIYR/4z2PudC+aw68t9gvTIin
	ci8sbWYCA3pvh78f2ahICAIVBUNem9eLgibVWt9kvOU0GoafkHhV1QlwYIC3VuS9XlnHiBPNVuY
	+0PN/XQ7Ptl81dEpV7UHHg25GVP2cVxQfJIvV7RRhQCGq1DYrZR0S/bl/5Ld1L3OvvH40JlPGHg
	eKqj49gIVuSBIu8CYJF09OQlgTe3faxUOsCgYVkTZVA==
X-Received: by 2002:a05:600c:5246:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bb887fe892mr862902315e9.7.1796244164847;
        Wed, 02 Dec 2026 12:42:44 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c50sm77836280f8f.37.2026.12.02.12.42.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:42:44 -0800 (PST)
Date: Wed, 2 Dec 2026 20:42:41 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>, Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] KVM: arm64: Honour the requested IPA size under
 pKVM
Message-ID: <axCCwQqUs0TEN7MS@google.com>
References: <20261105075606.367005-1-fuad.tabba@linux.dev>
 <20261105075606.367005-4-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261105075606.367005-4-fuad.tabba@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_124247_255475_0DB9D556 
X-CRM114-Status: GOOD (  28.87  )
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
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 05, 2026 at 07:56:06AM +0000, Fuad Tabba wrote:
> pKVM gives every VM the host's IPA limit, whatever size the VMM
> requested with KVM_VM_TYPE_ARM_IPA_SIZE, so the vgic_init selftest fails
> on any pKVM host whose limit exceeds 40 bits: the addresses it expects a
> 40-bit VM to reject are in range. EL2 also sizes the guest's stage 2
> from the host stage 2's VTCR, which on a 64K kernel built for 48-bit PAs
> on a 52-bit part is 48 bits where the limit is 52. KVM_RUN then returns
> -ERANGE on the guest's first access to a memslot above 2^48 that the
> host accepted.
> 
> Have EL2 take the IPA size from the VM's VTCR, the one the host sized
> the donated PGD from, and drop the host-side override, so the request
> is checked and honoured as on any other host. A VMM passing the default
> type then gets 40 bits, and -EINVAL on a host whose limit is below 40,
> as without pKVM. EL2 rejects a size below 32 bits or beyond the host's
> IPA limit, which kvm_hyp_init_symbols() copies to EL2 before the host
> drops its privileges.
> 
> Fixes: 60dfe093ec13 ("KVM: arm64: Instantiate guest stage-2 page-tables at EL2")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/include/asm/kvm_hyp.h |  1 +
>  arch/arm64/kvm/arm.c             |  1 +
>  arch/arm64/kvm/hyp/nvhe/pkvm.c   | 20 ++++++++++++++++----
>  arch/arm64/kvm/mmu.c             |  4 +---
>  4 files changed, 19 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_hyp.h b/arch/arm64/include/asm/kvm_hyp.h
> index b0e42be3d9eef..8cffdf614af46 100644
> --- a/arch/arm64/include/asm/kvm_hyp.h
> +++ b/arch/arm64/include/asm/kvm_hyp.h
> @@ -154,6 +154,7 @@ extern u64 kvm_nvhe_sym(id_aa64smfr0_el1_sys_val);
>  
>  extern unsigned long kvm_nvhe_sym(__icache_flags);
>  extern unsigned int kvm_nvhe_sym(kvm_arm_vmid_bits);
> +extern u32 kvm_nvhe_sym(kvm_ipa_limit);
>  extern enum mitigation_state kvm_nvhe_sym(spectre_v2_state);
>  extern enum mitigation_state kvm_nvhe_sym(spectre_v4_state);
>  extern enum mitigation_state kvm_nvhe_sym(spectre_bhb_state);
> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 157bf4b812020..81262193ffaca 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -2836,6 +2836,7 @@ static void kvm_hyp_init_symbols(void)
>  	kvm_nvhe_sym(id_aa64smfr0_el1_sys_val) = read_sanitised_ftr_reg(SYS_ID_AA64SMFR0_EL1);
>  	kvm_nvhe_sym(__icache_flags) = __icache_flags;
>  	kvm_nvhe_sym(kvm_arm_vmid_bits) = kvm_arm_vmid_bits;
> +	kvm_nvhe_sym(kvm_ipa_limit) = get_kvm_ipa_limit();
>  
>  	kvm_nvhe_sym(spectre_v2_state) = arm64_get_spectre_v2_state();
>  	kvm_nvhe_sym(spectre_v4_state) = arm64_get_spectre_v4_state();
> diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> index 820baf9ff74a2..0cbe15b15d08b 100644
> --- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
> +++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> @@ -30,6 +30,8 @@ unsigned long __icache_flags;
>  /* Used by kvm_get_vttbr(). */
>  unsigned int kvm_arm_vmid_bits;
>  
> +u32 kvm_ipa_limit;

Nit: I think we have __ro_after_init in the hypervisor.

> +
>  unsigned int kvm_host_sve_max_vl;
>  
>  /*
> @@ -505,7 +507,8 @@ static void unpin_host_vcpus(struct pkvm_hyp_vcpu *hyp_vcpus[],
>  }
>  
>  static void init_pkvm_hyp_vm(struct kvm *host_kvm, struct pkvm_hyp_vm *hyp_vm,
> -			     unsigned int nr_vcpus, pkvm_handle_t handle)
> +			     unsigned int nr_vcpus, pkvm_handle_t handle,
> +			     u64 vtcr)
>  {
>  	struct kvm_s2_mmu *mmu = &hyp_vm->kvm.arch.mmu;
>  	int idx = vm_handle_to_idx(handle);
> @@ -525,7 +528,7 @@ static void init_pkvm_hyp_vm(struct kvm *host_kvm, struct pkvm_hyp_vm *hyp_vm,
>  	/* VMID 0 is reserved for the host */
>  	atomic64_set(&mmu->vmid.id, idx + 1);
>  
> -	mmu->vtcr = host_mmu.arch.mmu.vtcr;
> +	mmu->vtcr = vtcr;
>  	mmu->arch = &hyp_vm->kvm.arch;
>  	mmu->pgt = &hyp_vm->pgt;
>  }
> @@ -908,6 +911,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  	unsigned int nr_vcpus;
>  	pkvm_handle_t handle;
>  	void *pgd = NULL;
> +	u32 phys_shift;
> +	u64 vtcr;
>  	int ret;
>  
>  	ret = hyp_pin_shared_mem(host_kvm, host_kvm + 1);
> @@ -926,8 +931,15 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  		goto err_unpin_kvm;
>  	}
>  
> +	phys_shift = VTCR_EL2_IPA(READ_ONCE(host_kvm->arch.mmu.vtcr));
> +	if (phys_shift < ARM64_MIN_PARANGE_BITS || phys_shift > kvm_ipa_limit) {
> +		ret = -EINVAL;
> +		goto err_unpin_kvm;
> +	}
> +
> +	vtcr = kvm_get_vtcr(id_aa64mmfr0_el1_sys_val, id_aa64mmfr1_el1_sys_val, phys_shift);
>  	vm_size = pkvm_get_hyp_vm_size(nr_vcpus);
> -	pgd_size = kvm_pgtable_stage2_pgd_size(host_mmu.arch.mmu.vtcr);
> +	pgd_size = kvm_pgtable_stage2_pgd_size(vtcr);
>  	if (!IS_ALIGNED((unsigned long)pgd_hva, pgd_size)) {
>  		ret = -EINVAL;
>  		goto err_unpin_kvm;
> @@ -945,7 +957,7 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  	if (!pgd)
>  		goto err_free_hyp_vm;
>  
> -	init_pkvm_hyp_vm(host_kvm, hyp_vm, nr_vcpus, handle);
> +	init_pkvm_hyp_vm(host_kvm, hyp_vm, nr_vcpus, handle, vtcr);
>  
>  	ret = kvm_guest_prepare_stage2(hyp_vm, pgd);
>  	if (ret)
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db73..861d10983d0d0 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -972,9 +972,7 @@ static int kvm_init_ipa_range(struct kvm_s2_mmu *mmu, unsigned long type)
>  	u32 phys_shift;
>  
>  	phys_shift = KVM_VM_TYPE_ARM_IPA_SIZE(type);
> -	if (is_protected_kvm_enabled()) {
> -		phys_shift = kvm_ipa_limit;
> -	} else if (phys_shift) {
> +	if (phys_shift) {
>  		if (phys_shift > kvm_ipa_limit ||
>  		    phys_shift < ARM64_MIN_PARANGE_BITS)
>  			return -EINVAL;
> -- 
> 2.47.3
> 

Reviewed-by: Vincent Donnefort <vdonnefort@google.com>

-- 
Vincent

