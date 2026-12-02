Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86590606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 03:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tVqvLQd8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOsDFjmF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HUulmf2joHlZuynAeSDDYRAyCIrtoU3eBFvUOd8Bc+w=; b=tVqvLQd8wuZR3T1+kA+0J80eEk
	Q2gXjVYHxwhh5F55V5VNCUKTwQjrPhA2daWo6V/b4WLZ/Hb/4IM5pIuzNM9KYuigLcmbHJXwS5LO8
	6W+yfgoeX6qQMRHe6hq0Wp+wGADFY7lqhr6UA/Q5IeQnkJ67kpr/z8bYGZ53xXDPvzS1J8Qi56+1A
	oT64p0+vOXQbHEP6N5irD9M6kmOCB5XfHS1GXKOYIHHCl/7F3/RIhVuNkFIbFVU6P/f/VP/nwWC4T
	ejbllIuyWYmeVOgTkWEgwzKbzJKzNfgRYI0QKLZO4SbwhTknxVWeJ4QzDewVgTYv2fZKPdEEMYk8y
	LHxwQNKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbMS-0000000A8gz-49OA;
	Wed, 02 Dec 2026 03:50:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbMR-0000000A8dd-04hm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 03:50:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 96E414197C;
	Wed,  2 Dec 2026 03:50:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304141F00893;
	Wed,  2 Dec 2026 03:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796183418;
	bh=HUulmf2joHlZuynAeSDDYRAyCIrtoU3eBFvUOd8Bc+w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XOsDFjmFOawHRDCl52hsFa8yX2/oe62t1OqwzbuxllrP0Ksb8KFxFxnxXFBCJ3seH
	 OpT886Bt+Af9vclpY0acqdOrJpxL/zXTMIRaaJb0SChGdw9hKBMtymEnfCpe11/CR3
	 xZ/4e+x+sEdT2Ha/xMfaVxBGbWBDsgzAaIF4DEz/9DU3EtLGVclo+hnFe41bQazug/
	 /a0HSpnYoMlTaMoc5EHqUYUprWXAK3g/4QzSnHZaNkBR/bMDCIYussl5E9Vq0cHvg4
	 j1hJJMm/qrrmPJsQevp9HhfaaksU/7lclrEz5jZdc6bH5WIxsygWJEIdhtSXbJZGsK
	 MyN0bMk7qdtzw==
Date: Tue, 1 Dec 2026 19:50:17 -0800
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
Subject: Re: [PATCH v10 16/33] KVM: arm64: Set up MDCR_EL2 to handle a
 Partitioned PMU
Message-ID: <aw-VeT2KvcuBsjHG@kernel.org>
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-17-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119185215.632334-17-coltonlewis@google.com>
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

On Thu, Nov 19, 2026 at 06:51:58PM +0000, Colton Lewis wrote:
> Configure MDCR_EL2 for a Partitioned PMU in kvm_arm_setup_mdcr_el2():
> set HPME, HPMD, and HCCD (plus HLP on FEAT_PMUv3p5 so host counters
> retain 64-bit overflow width), program HPMN to the guest's general
> purpose counter count, and clear coarse-grained TPM and TPMCR traps when
> FEAT_FGT is available. Protect MDCR_EL2 updates with local_daif_save()
> so GICv3 pseudo-NMI PMU handlers toggling MDCR_EL2.HPME cannot race with
> kvm_arm_setup_mdcr_el2().
> 
> Update kvm_nested_setup_mdcr_el2() for the two nested execution contexts:
> - Nested guest context (is_nested_ctxt(vcpu), L2 at vEL1/vEL0):
>   NV_MDCR_GUEST_INCLUDE already propagates L1's virtual TPM and TPMCR.
>   When L1 sub-partitions its counters (vHPMN < nr_pmu_counters, so
>   kvm_pmu_hyp_counter_mask(vcpu) is non-zero), physical MDCR_EL2.HPMN
>   still equals nr_pmu_counters, so hardware alone cannot stop L2 from
>   accessing L1's hypervisor counters (vHPMN..nr_pmu_counters-1) or
>   reading nr_pmu_counters from PMCR_EL0.N. Force TPM and TPMCR so L0
>   emulates 0..vHPMN-1 locally and forwards hypervisor counter traps to
>   L1.
> - Nested hypervisor context (else branch, L1): under VHE, both L1 vEL2
>   (physical EL1) and VHE host EL0 (physical EL0) run in this context
>   without exiting to L0 across ERET and SVC. When L1's PMUSERENR_EL0 is
>   0, hardware traps EL0 PMU accesses directly to L1 vEL2, allowing TPM
>   and TPMCR to stay clear for untrapped L1 vEL2 access. When L1 enables
>   EL0 access in PMUSERENR_EL0, propagate L1's virtual TPM/TPMCR (and set
>   TPM/TPMCR if L1 sub-partitions counters) so VHE host EL0 cannot bypass
>   L1's traps or vHPMN boundary.
> 
> Signed-off-by: Colton Lewis <coltonlewis@google.com>
> ---
>  arch/arm64/kvm/debug.c  | 41 +++++++++++++++++++++++++++++++++++++++--
>  arch/arm64/kvm/nested.c | 35 ++++++++++++++++++++++++-----------
>  2 files changed, 63 insertions(+), 13 deletions(-)
> 
> diff --git a/arch/arm64/kvm/debug.c b/arch/arm64/kvm/debug.c
> index 89c9fb0cfeee2..a1cb4c076bdb4 100644
> --- a/arch/arm64/kvm/debug.c
> +++ b/arch/arm64/kvm/debug.c
> @@ -11,6 +11,7 @@
>  #include <linux/hw_breakpoint.h>
>  
>  #include <asm/arm_pmuv3.h>
> +#include <asm/daifflags.h>
>  #include <asm/debug-monitors.h>
>  #include <asm/kvm_asm.h>
>  #include <asm/kvm_arm.h>
> @@ -37,9 +38,10 @@ static int cpu_has_spe(u64 dfr0)
>   */
>  static void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
>  {
> +	unsigned long daif;
>  	u64 mdcr;
>  
> -	preempt_disable();
> +	daif = local_daif_save();
>  
>  	/*
>  	 * This also clears MDCR_EL2_E2PB_MASK and MDCR_EL2_E2TB_MASK
> @@ -53,6 +55,41 @@ static void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
>  		 MDCR_EL2_TDRA |
>  		 MDCR_EL2_TDOSA);
>  
> +	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
> +		u8 nr_host_cntr = *host_data_ptr(nr_event_counters);
> +		u8 nr_guest_cntr = vcpu->kvm->arch.nr_pmu_counters;
> +
> +		if (cpumask_test_cpu(smp_processor_id(),
> +				     vcpu->kvm->arch.supported_cpus) &&
> +		    nr_guest_cntr < nr_host_cntr &&
> +		    (cpus_have_final_cap(ARM64_HAS_HPMN0) || nr_guest_cntr > 0)) {

nr_pmu_counters <= *host_data_ptr(nr_event_counters) should be a
precondition of running on a supported CPU... IOW, the number of guest
counters must already be supported by the selected PMU implementation.

> +			u64 hpmn = FIELD_GET(MDCR_EL2_HPMN, read_sysreg(mdcr_el2));
> +			bool hpme;
> +
> +			if (hpmn < nr_host_cntr)
> +				hpme = !!(read_sysreg(mdcr_el2) & MDCR_EL2_HPME);
> +			else
> +				hpme = !!(read_sysreg(pmcr_el0) & ARMV8_PMU_PMCR_E);

This bit is extremely confusing. MDCR_EL2.HPME needs to always follow
the host enable/disable of the PMU. We already have the PMU driver
publish information into KVM for percpu state, this might be another
example of where that makes sense.

It shouldn't ever be the case that on vcpu_load() the canonical bit for
the host PMU is MDCR_EL2.HPME.

> +			mdcr |= (MDCR_EL2_HPMD | MDCR_EL2_HCCD);
> +			if (is_pmuv3p5(read_pmuver()))

read_pmuver() reads the ID register for every invocation which will be a
trap to the L0 hypervisor every time under nested. If you need this sort
of percpu state, set it up in kvm_init_host_debug_data().

> +				mdcr |= MDCR_EL2_HLP;
> +			if (hpme)
> +				mdcr |= MDCR_EL2_HPME;
> +
> +			/*
> +			 * Take out the coarse grain traps if we are using
> +			 * fine grain traps and enforce counter access with
> +			 * HPMN.
> +			 */
> +			mdcr &= ~MDCR_EL2_HPMN;
> +			mdcr |= FIELD_PREP(MDCR_EL2_HPMN, nr_guest_cntr);
> +
> +			if (cpus_have_final_cap(ARM64_HAS_FGT))
> +				mdcr &= ~(MDCR_EL2_TPM | MDCR_EL2_TPMCR);
> +		}
> +	}
> +
>  	/* Is the VM being debugged by userspace? */
>  	if (vcpu->guest_debug)
>  		/* Route all software debug exceptions to EL2 */
> @@ -73,7 +110,7 @@ static void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
>  	if (has_vhe())
>  		write_sysreg(mdcr, mdcr_el2);
>  
> -	preempt_enable();
> +	local_daif_restore(daif);
>  }
>  
>  void kvm_init_host_debug_data(void)
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index b80d90ede9004..06a535c54b708 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -2241,16 +2241,29 @@ void kvm_nested_setup_mdcr_el2(struct kvm_vcpu *vcpu, u64 *mdcr)
>  {
>  	u64 guest_mdcr = __vcpu_sys_reg(vcpu, MDCR_EL2);
>  
> -	if (is_nested_ctxt(vcpu))
> +	if (is_nested_ctxt(vcpu)) {
>  		*mdcr |= (guest_mdcr & NV_MDCR_GUEST_INCLUDE);
> -	/*
> -	 * In yet another example where FEAT_NV2 is fscking broken, accesses
> -	 * to MDSCR_EL1 are redirected to the VNCR despite having an effect
> -	 * at EL2. Use a big hammer to apply sanity.
> -	 *
> -	 * Unless of course we have FEAT_FGT, in which case we can precisely
> -	 * trap MDSCR_EL1.
> -	 */
> -	else if (!cpus_have_final_cap(ARM64_HAS_FGT))
> -		*mdcr |= MDCR_EL2_TDA;
> +		if (kvm_pmu_is_partitioned(vcpu->kvm) &&
> +		    kvm_pmu_hyp_counter_mask(vcpu))
> +			*mdcr |= MDCR_EL2_TPM | MDCR_EL2_TPMCR;

This could use a comment, because there's a rather load bearing detail
here: you're emulating the effects of HPMN because the architecture
doesn't nest.

> +	} else {
> +		/*
> +		 * In yet another example where FEAT_NV2 is fscking broken,
> +		 * accesses to MDSCR_EL1 are redirected to the VNCR despite
> +		 * having an effect at EL2. Use a big hammer to apply sanity.
> +		 *
> +		 * Unless of course we have FEAT_FGT, in which case we can
> +		 * precisely trap MDSCR_EL1.
> +		 */
> +		if (!cpus_have_final_cap(ARM64_HAS_FGT))
> +			*mdcr |= MDCR_EL2_TDA;
> +
> +		if (kvm_pmu_is_partitioned(vcpu->kvm) &&
> +		    (__vcpu_sys_reg(vcpu, PMUSERENR_EL0) &
> +		     ARMV8_PMU_USERENR_MASK)) {
> +			*mdcr |= guest_mdcr & (MDCR_EL2_TPM | MDCR_EL2_TPMCR);
> +			if (kvm_pmu_hyp_counter_mask(vcpu))
> +				*mdcr |= MDCR_EL2_TPM | MDCR_EL2_TPMCR;

Why do we need to do this in a hyp context?

Thanks,
Oliver

