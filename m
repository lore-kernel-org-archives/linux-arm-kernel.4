Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3241606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 01:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=35PdXn4Q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLrK0rZO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fOlvshP/YcFsjcW7SJ5A5bn4Yu0bR1Gj+VKTnVrOK5I=; b=35PdXn4QdnLeg+P/HBiHbfMDCx
	cM32iGlGgHEP9hS1JUZP6VDjlltBJtsPPP0GlvdxP3OpTKHR9240ucGvjGUdEDJA3HgO9LvCReKIl
	zBUG5kr8m+sKmtzcmj/Z2V3Asmu7bBDL9wXHKxKQLROAMCM3T3DOoZisesG81r0vJXN+whCddqbd+
	dUjJhZwM9KlJyLL+QAKSLPm/DZN8lHw65mD/ePC90Jg6X4AnyxJPrwJ/NaoFNA3CZCwN/z+pOyOqd
	aqTGJqfswba+eFGegXAMEYdDS46k3c2ns96cGQhkaFIxx8eqTj0A9CVZY4WlP4In+Cx2LuYC///H2
	SnU39Btw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYuW-00000009qyk-3VcV;
	Wed, 02 Dec 2026 01:13:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYuV-00000009qyd-3QNi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 01:13:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E65EF611A0;
	Wed,  2 Dec 2026 01:13:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5504E1F00893;
	Wed,  2 Dec 2026 01:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796174006;
	bh=fOlvshP/YcFsjcW7SJ5A5bn4Yu0bR1Gj+VKTnVrOK5I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BLrK0rZONvzZ6ckaO6HJrKlaFW8GqdcgzN3qZHbZJQgWs+9YZBb0pHy6ddxUNIDOw
	 0Q33Ultuf7PYcLpUz2dK25cAdse7mGKvbvEYsFm7eTrC5LRsb5ZiV8s2/yjkcfkafO
	 mY6WXyo6PEGcuCR70bBUoPr9dek7hqT3zCI9of1RKbzuSNVJV1mLudRM32WnPh6kSj
	 w4RYkdeRw80ONuKVA92/vRsEtKAV4FUvlnSYFqYTS5VFGuTivb1DF/CkcLzT+FvxX+
	 J2zP6WlwYw8EfRhfHjG2vHblYfSfonxtcB8K3YGI0zFSnGcmaJ1ZEd7Pozk8MgLQSl
	 cmzI8fneb00kA==
Date: Tue, 1 Dec 2026 17:13:25 -0800
From: Oliver Upton <oupton@kernel.org>
To: Colton Lewis <coltonlewis@google.com>
Cc: Marc Zyngier <maz@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	James Clark <james.clark@linaro.org>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Mingwei Zhang <mizhang@google.com>,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org, linux-perf-users@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 15/33] KVM: arm64: Construct mdcr_el2 in a local
 variable in kvm_arm_setup_mdcr_el2()
Message-ID: <aw9wtWT-fnfK8UDP@kernel.org>
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-16-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119185215.632334-16-coltonlewis@google.com>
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

On Thu, Nov 19, 2026 at 06:51:57PM +0000, Colton Lewis wrote:
> Construct the new MDCR_EL2 value in a local variable before writing it
> once to vcpu->arch.mdcr_el2. This avoids exposing intermediate states in
> vcpu->arch.mdcr_el2 to interrupt or NMI handlers that may inspect it,
> and simplifies upcoming Partitioned PMU modifications to MDCR_EL2.
> 
> Signed-off-by: Colton Lewis <coltonlewis@google.com>

Is this actually necessary? The number of PMCs is fixed for the lifetime
of the VM.

Thanks,
Oliver

> ---
>  arch/arm64/include/asm/kvm_nested.h |  2 +-
>  arch/arm64/kvm/debug.c              | 27 +++++++++++++++------------
>  arch/arm64/kvm/nested.c             |  6 +++---
>  3 files changed, 19 insertions(+), 16 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_nested.h b/arch/arm64/include/asm/kvm_nested.h
> index 0f899addafa8b..a1ad046428a2d 100644
> --- a/arch/arm64/include/asm/kvm_nested.h
> +++ b/arch/arm64/include/asm/kvm_nested.h
> @@ -90,7 +90,7 @@ extern void check_nested_vcpu_requests(struct kvm_vcpu *vcpu);
>  extern void kvm_nested_flush_hwstate(struct kvm_vcpu *vcpu);
>  extern void kvm_nested_sync_hwstate(struct kvm_vcpu *vcpu);
>  
> -extern void kvm_nested_setup_mdcr_el2(struct kvm_vcpu *vcpu);
> +void kvm_nested_setup_mdcr_el2(struct kvm_vcpu *vcpu, u64 *mdcr);
>  
>  struct kvm_s2_trans {
>  	phys_addr_t output;
> diff --git a/arch/arm64/kvm/debug.c b/arch/arm64/kvm/debug.c
> index f4d7b12045e8f..89c9fb0cfeee2 100644
> --- a/arch/arm64/kvm/debug.c
> +++ b/arch/arm64/kvm/debug.c
> @@ -37,38 +37,41 @@ static int cpu_has_spe(u64 dfr0)
>   */
>  static void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
>  {
> +	u64 mdcr;
> +
>  	preempt_disable();
>  
>  	/*
>  	 * This also clears MDCR_EL2_E2PB_MASK and MDCR_EL2_E2TB_MASK
>  	 * to disable guest access to the profiling and trace buffers
>  	 */
> -	vcpu->arch.mdcr_el2 = FIELD_PREP(MDCR_EL2_HPMN,
> -					 *host_data_ptr(nr_event_counters));
> -	vcpu->arch.mdcr_el2 |= (MDCR_EL2_TPM |
> -				MDCR_EL2_TPMS |
> -				MDCR_EL2_TTRF |
> -				MDCR_EL2_TPMCR |
> -				MDCR_EL2_TDRA |
> -				MDCR_EL2_TDOSA);
> +	mdcr = FIELD_PREP(MDCR_EL2_HPMN, *host_data_ptr(nr_event_counters));
> +	mdcr |= (MDCR_EL2_TPM |
> +		 MDCR_EL2_TPMS |
> +		 MDCR_EL2_TTRF |
> +		 MDCR_EL2_TPMCR |
> +		 MDCR_EL2_TDRA |
> +		 MDCR_EL2_TDOSA);
>  
>  	/* Is the VM being debugged by userspace? */
>  	if (vcpu->guest_debug)
>  		/* Route all software debug exceptions to EL2 */
> -		vcpu->arch.mdcr_el2 |= MDCR_EL2_TDE;
> +		mdcr |= MDCR_EL2_TDE;
>  
>  	/*
>  	 * Trap debug registers if the guest doesn't have ownership of them.
>  	 */
>  	if (!kvm_guest_owns_debug_regs(vcpu))
> -		vcpu->arch.mdcr_el2 |= MDCR_EL2_TDA;
> +		mdcr |= MDCR_EL2_TDA;
>  
>  	if (vcpu_has_nv(vcpu))
> -		kvm_nested_setup_mdcr_el2(vcpu);
> +		kvm_nested_setup_mdcr_el2(vcpu, &mdcr);
> +
> +	WRITE_ONCE(vcpu->arch.mdcr_el2, mdcr);
>  
>  	/* Write MDCR_EL2 directly if we're already at EL2 */
>  	if (has_vhe())
> -		write_sysreg(vcpu->arch.mdcr_el2, mdcr_el2);
> +		write_sysreg(mdcr, mdcr_el2);
>  
>  	preempt_enable();
>  }
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 4d83281a7a28b..b80d90ede9004 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -2237,12 +2237,12 @@ void kvm_nested_sync_hwstate(struct kvm_vcpu *vcpu)
>  				 MDCR_EL2_TDCC	|	\
>  				 MDCR_EL2_TDOSA)
>  
> -void kvm_nested_setup_mdcr_el2(struct kvm_vcpu *vcpu)
> +void kvm_nested_setup_mdcr_el2(struct kvm_vcpu *vcpu, u64 *mdcr)
>  {
>  	u64 guest_mdcr = __vcpu_sys_reg(vcpu, MDCR_EL2);
>  
>  	if (is_nested_ctxt(vcpu))
> -		vcpu->arch.mdcr_el2 |= (guest_mdcr & NV_MDCR_GUEST_INCLUDE);
> +		*mdcr |= (guest_mdcr & NV_MDCR_GUEST_INCLUDE);
>  	/*
>  	 * In yet another example where FEAT_NV2 is fscking broken, accesses
>  	 * to MDSCR_EL1 are redirected to the VNCR despite having an effect
> @@ -2252,5 +2252,5 @@ void kvm_nested_setup_mdcr_el2(struct kvm_vcpu *vcpu)
>  	 * trap MDSCR_EL1.
>  	 */
>  	else if (!cpus_have_final_cap(ARM64_HAS_FGT))
> -		vcpu->arch.mdcr_el2 |= MDCR_EL2_TDA;
> +		*mdcr |= MDCR_EL2_TDA;
>  }
> -- 
> 2.56.1.708.g77570a6a1d-goog
> 

