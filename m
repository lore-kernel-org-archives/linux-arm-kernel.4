Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F230606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 21:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NGrMSd5l;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QNqSrp+P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1GdFaybE+mWJztt5kk0enGfYjPq1bIJhi+tGxKUstzU=; b=NGrMSd5ldMcliUl4W0JbW0Upjs
	SxD9roqER3fsKVCHsK5SB4hioCD85k+VzZUCP5EPBFvFD8QBoGnuJ+6jrI/CYAStzaOwGiXpufBTI
	gS50DLByj69SacMcyFmtIULqlBzeYz3+szFIgSAPJtTBqRWR8x8EL2+OcdF7tj9JUr7g1mjkXfbF9
	S8tQU/v80ClO5Cfrw1bAkpgZUsjd7CHGdzHVsFKH48e6X7Y7CTTgDQ/8gb5+wYPAJVOxfx8cr/9vv
	bShPZCr804OHMQuBciEqfylhDeptNKLiNX6FmuS31oVDPMXiS6AF+RltoVejOMYIFrjuI7Iw3APes
	NH3RDwOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZESl-0000000G1B3-2Gh1;
	Thu, 03 Dec 2026 21:35:35 +0000
Received: from mail-ot1-x346.google.com ([2607:f8b0:4864:20::346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZESh-0000000G1A2-2OHb
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 21:35:35 +0000
Received: by mail-ot1-x346.google.com with SMTP id 46e09a7af769-85d630e451aso349582a34.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 13:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796333730; x=1796938530; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1GdFaybE+mWJztt5kk0enGfYjPq1bIJhi+tGxKUstzU=;
        b=QNqSrp+P8oBJ6JLfq4voIc9Aq9UzwvfNF5C9BVD1J6svewPEhIyxixIMvxZZ0J6VPt
         ezeeP4/fx7tOPqbM6uMDwKTgI4dJo6IGHWPguxsi1t+h7MgKEa+cCxJzFhsB2qqhNERv
         w/ZXkORH8fzMSKubjcdLkh2gcpJ0gcESWEsUxiePj6bE8QXzZF8kYWFPKil7NNVhvbN0
         m5SdgiVSv/gfyN97V7LahzXdH3gRSR1CfFlQtQRaQREwemKyFUg2Fl2uZYHNbT3L6oOK
         t2ZPYnT1xZKp473iYnW3EGDMCxp0PE+iqYvEnIheJEvCfhmYUSrQIlusLinH9kQ3TrW5
         hRDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796333730; x=1796938530;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GdFaybE+mWJztt5kk0enGfYjPq1bIJhi+tGxKUstzU=;
        b=caNvzIGkUl4GluUrtnxTOpSeQpAAs1S2RJLy9gekCfBqI7g4hkAaiXdvjawOXTDnJ3
         BI7k2i2YWBKmD0rjwaFXUrb732Cve/v9M3Ugce1zouoOu4UvjsBs7qvyjBP9hsiwxi/T
         Pu0ojQ2V1FRBEADQ+3ZTxZtlDa87ky090MbsceoEe7n5LAw0xQq741+gwXuQ2tBG+JwZ
         1dlBloOsWw6X+ExGYLJ4gJMvKqWLYGJ8ps3lVW6jf6PKKCUe9babDXl0KJfNrdzPKnyT
         1nyHC01XXDpkV0sbGTImgFehn82NN/LC77Snov+zrLWZo7cKJLFNTh8dsafH5E5N1TTa
         7Kxw==
X-Forwarded-Encrypted: i=1; AL+hErESt2AM7qpbS96MVaO2RfZcEXZspoU9dN7zIxFwe+QRWXKpU+80UnOKzSrqKUuGF83oWX131HX73z5qfizc+cTI@lists.infradead.org
X-Gm-Message-State: APuU4Z/ptAlKek/SjD5FlXWXLGK/A82qw6R2ljxvHD2EghOzF1pFz7id
	OVQZU0QV+hXOc+z8LMNZ7i9WMzDwJFpmITWEKxrexydAvuxOimJA+qZ78Tc9Z0Zi2yQ7cuW6IB0
	eSDMob9BWCnSu6rNzxZPYwwfO3g==
X-Received: from iobcg20.prod.google.com ([2002:a05:6602:2554:b0:9ea:224b:fb62])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c44b:10b0:71a:f900:5348 with SMTP id 006d021491bc7-71b394816ddmr25826974eaf.32.1796333729661;
 Thu, 03 Dec 2026 13:35:29 -0800 (PST)
Date: Thu,  3 Dec 2026 21:35:29 +0000
In-Reply-To: <aw-VeT2KvcuBsjHG@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-17-coltonlewis@google.com> <aw-VeT2KvcuBsjHG@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203213529.2655236-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 16/33] KVM: arm64: Set up MDCR_EL2 to handle a
 Partitioned PMU
From: Colton Lewis <coltonlewis@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_133531_613248_7CF21435 
X-CRM114-Status: GOOD (  23.63  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Oliver Upton <oupton@kernel.org> writes:

> On Thu, Nov 19, 2026 at 06:51:58PM +0000, Colton Lewis wrote:
>> +		if (cpumask_test_cpu(smp_processor_id(),
>> +				     vcpu->kvm->arch.supported_cpus) &&
>> +		    nr_guest_cntr < nr_host_cntr &&
>> +		    (cpus_have_final_cap(ARM64_HAS_HPMN0) || nr_guest_cntr > 0)) {
>
> nr_pmu_counters <= *host_data_ptr(nr_event_counters) should be a
> precondition of running on a supported CPU... IOW, the number of guest
> counters must already be supported by the selected PMU implementation.

Ack, KVM_ARM_VCPU_PMU_V3_ENABLE_PARTITION and kvm_arm_pmu_v3_init()
already enforce that guest HPMN is strictly less than nr_event_counters
on supported_cpus, so I'll turn that into a KVM_BUG_ON() in v11 instead
of silently falling back.

>> +			u64 hpmn = FIELD_GET(MDCR_EL2_HPMN, read_sysreg(mdcr_el2));
>> +			bool hpme;
>> +
>> +			if (hpmn < nr_host_cntr)
>> +				hpme = !!(read_sysreg(mdcr_el2) & MDCR_EL2_HPME);
>> +			else
>> +				hpme = !!(read_sysreg(pmcr_el0) & ARMV8_PMU_PMCR_E);
>
> This bit is extremely confusing. MDCR_EL2.HPME needs to always follow
> the host enable/disable of the PMU. We already have the PMU driver
> publish information into KVM for percpu state, this might be another
> example of where that makes sense.
>
> It shouldn't ever be the case that on vcpu_load() the canonical bit for
> the host PMU is MDCR_EL2.HPME.

Agreed.

>> +			mdcr |= (MDCR_EL2_HPMD | MDCR_EL2_HCCD);
>> +			if (is_pmuv3p5(read_pmuver()))
>
> read_pmuver() reads the ID register for every invocation which will be a
> trap to the L0 hypervisor every time under nested. If you need this sort
> of percpu state, set it up in kvm_init_host_debug_data().

Good catch. kvm_init_host_debug_data() already extracts pmuver from
ID_AA64DFR0_EL1, so I'll record a host_data flag there.

>> +	if (is_nested_ctxt(vcpu)) {
>>  		*mdcr |= (guest_mdcr & NV_MDCR_GUEST_INCLUDE);
>> +		if (kvm_pmu_is_partitioned(vcpu->kvm) &&
>> +		    kvm_pmu_hyp_counter_mask(vcpu))
>> +			*mdcr |= MDCR_EL2_TPM | MDCR_EL2_TPMCR;
>
> This could use a comment, because there's a rather load bearing detail
> here: you're emulating the effects of HPMN because the architecture
> doesn't nest.

Will add a comment in v11.

>> +		if (kvm_pmu_is_partitioned(vcpu->kvm) &&
>> +		    (__vcpu_sys_reg(vcpu, PMUSERENR_EL0) &
>> +		     ARMV8_PMU_USERENR_MASK)) {
>> +			*mdcr |= guest_mdcr & (MDCR_EL2_TPM | MDCR_EL2_TPMCR);
>> +			if (kvm_pmu_hyp_counter_mask(vcpu))
>> +				*mdcr |= MDCR_EL2_TPM | MDCR_EL2_TPMCR;
>
> Why do we need to do this in a hyp context?

is_hyp_ctxt() covers L1's userspace (EL0 with HCR_EL2.TGE=1) as well as
vEL2, and L1 can switch between them without re-running
kvm_arm_setup_mdcr_el2() (via kvm_hyp_handle_eret() or FEAT_NV3 on ERET,
and natively on SVC).

MDCR_EL2.{TPM,TPMCR,HPMN} still apply to L1's userspace
(BEHAVE_FORWARD_IN_HOST_EL0). Emulated PMU leaves physical TPM and TPMCR
set unconditionally, while Partitioned PMU clears them on FEAT_FGT. If
L1 leaves PMUSERENR_EL0 zero, hardware traps EL0 PMU accesses directly
to L1 vEL2 so physical TPM/TPMCR can stay clear. Once L1 enables EL0
access in PMUSERENR_EL0, L0 needs to re-enable physical TPM/TPMCR when
L1 sets virtual TPM/TPMCR or sub-partitions HPMN, otherwise L1's
userspace would bypass L1's traps and access counters >= L1's HPMN
directly.

I'll add a comment explaining this.

