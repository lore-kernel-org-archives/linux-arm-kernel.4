Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BB0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xo371VCP;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I9jvDE0Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aTH9bTOKNPU2T90RWOUnQcseve7j1+zwtnt5VWOj8Lg=; b=Xo371VCPn0D4f2OS/lZzUtu541
	vqMy9R7NfyBSuAj/0BpDtKlVzcBMGJ0DI7YP4ng8WU8vWGuIZjX2lNGAN8rd52A3fxWjrUcyzYsQ4
	EjuULkTivwvWwVOdiTJbVSC2GL6KS8bWyRZa+sPy8rfdG+R0uuS2ZSJRW7HCDgWUqNziKJx1uxwvD
	tV/4iAL17jaQsjn1ED5b+ba3RIfauisFJDmQUBXJsmyhPd4QSHXRh2XXdHo8uFe9uwk0l7PIveJG7
	fOHyZvWvI1jYH5jMxPxsiLHtpzFKf8YlFUhsWMu4rMw6ab+9uf2/XPf2mzrripkx/H8PA/1UGptpS
	G0z0ZyxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5IP-00000001fI1-1BWd;
	Fri, 11 Dec 2026 18:24:41 +0000
Received: from mail-oi1-x246.google.com ([2607:f8b0:4864:20::246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5H3-00000001ddZ-2LFy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:23:23 +0000
Received: by mail-oi1-x246.google.com with SMTP id 5614622812f47-4ab8b4887d4so1087412b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013396; x=1797618196; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aTH9bTOKNPU2T90RWOUnQcseve7j1+zwtnt5VWOj8Lg=;
        b=I9jvDE0ZEwPwWWbfSNgdrpotF2puKpKcPc/vWrcfzwI2VrwfHKW47bXhSNeFA9qROc
         sey9yn+k5og9jtLUgUB61fTntJuWgxSUYT0UaJT+NhjCafRyfvaAmkt+gAYU/f6SUrIT
         +J6o9d2b8MMXWWTht4NO2ZWgg3sv284Q3wSYn/bqg9V9adNu/gpBceDXqjY5NCVQVnwY
         HcFxQEVN5isHawVzOicDmHOd3jZOUUsh84BXhTvPnfibBelBLAap2zJaTwdZUlqtPCPk
         ybRQGuHb6Nl7eD+RP0OIpVq72oivRd03keGIE93gOy1MN6KHqwKb5NtETyZKwAHYOpGw
         OEog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013396; x=1797618196;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTH9bTOKNPU2T90RWOUnQcseve7j1+zwtnt5VWOj8Lg=;
        b=D7yD7fSjUK7L8zag7zvaWm62VRqwcVJH6Jh/JJnFWodsbFOBABSkMkSr8uAwrIqOfp
         MplSqK8yh1M6KYanZ1p6aAZVNgBF3wpk3JOBH7W01qCoPfYPq8NPxLWH+ai+6CxB3cqN
         UrswagIlWZliW0MTKV3P/kOHlC/rwspzoit/Pqgo+GHx3ZA8jrPlYqu6X/XrJBR9q4TG
         G+yGG16uGj7UM5uuKP+LhSoNqQhyy71SMRaL9LFlLSENf8Uki4CoA/eLEc361vgrEKEn
         eLaKD7tHRotrNY0nQme2NLFW0S0/rGedvno9qnmePJNjq2XRT+DsGi8Y1vBkDpyvCf2c
         9/xg==
X-Forwarded-Encrypted: i=1; AL+hErF2ZKiIu6oYvoSFzzdlbN5bgi6NEDQJRNsbOEzLUOLWjExdklZQtAsC3/UlU3ZrMp7ecKBHvBMWFGFf2x2Em49X@lists.infradead.org
X-Gm-Message-State: APuU4Z+VKQlopeNa/hc6dJj5TPD9m1FUgo/Du/HTc9j9HcJkohCY4R76
	f4MyAiGSEcqOKvFympgp8gjO9Hs7cGLjUx492jFj5FnGxV0Z1GCdICcajsEBbqfZwhYpkWYA6DJ
	Fns+ChW3wxurgxycE4PLtEqD/dw==
X-Received: from iobgl19.prod.google.com ([2002:a05:6602:4f13:b0:9ea:45a0:994])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:5143:b0:57f:965a:fed6 with SMTP id 5614622812f47-57fc63c92b4mr3842807b6e.67.1797013395609;
 Fri, 11 Dec 2026 10:23:15 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:31 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-25-coltonlewis@google.com>
Subject: [PATCH v11 24/31] KVM: arm64: Multiplex PMCR_EL0.E and MDCR_EL2.HPME
 for sub-partitioned L1
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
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
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_102317_639553_B643D277 
X-CRM114-Status: GOOD (  19.44  )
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an L1 hypervisor sub-partitions its counters (vHPMN < N_L1, so
kvm_pmu_hyp_counter_mask(vcpu) is non-zero), all N_L1 guest counters lie
below physical MDCR_EL2.HPMN == N_L1 and are gated in hardware by
physical PMCR_EL0.E. Architecturally, however, counters 0..vHPMN-1 and
PMCCNTR_EL0 are gated by vPMCR_EL0.E while L1's hypervisor counters
vHPMN..N_L1-1 are gated independently by vMDCR_EL2.HPME.

Multiplex both domain enables onto physical PMCNTENSET_EL0 and
PMCR_EL0.E whenever L1 sub-partitions its counters (leaving
non-sub-partitioned guests completely untrapped):
- Keep MDCR_EL2.TPMCR and HDFG{R,W}TR_EL2.PMCNTEN enabled when
  kvm_pmu_hyp_counter_mask(vcpu) is non-zero.
- Maintain architectural guest PMCR_EL0 and PMCNTENSET_EL0 values in
  sys_regs[], set physical PMCR_EL0.E when either vPMCR_EL0.E or
  vMDCR_EL2.HPME is set, and program physical PMCNTENSET_EL0 with only
  those guest-enabled counters whose domain enable is active.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/config.c     |   6 ++
 arch/arm64/kvm/debug.c      |  11 ++-
 arch/arm64/kvm/pmu-direct.c | 166 +++++++++++++++++++++++++++---------
 include/kvm/arm_pmu.h       |   1 +
 4 files changed, 140 insertions(+), 44 deletions(-)

diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
index 53b753e81de85..81769e153dd49 100644
--- a/arch/arm64/kvm/config.c
+++ b/arch/arm64/kvm/config.c
@@ -1908,6 +1908,9 @@ static void __compute_hdfgrtr(struct kvm_vcpu *vcpu)
 		    (__vcpu_sys_reg(vcpu, MDCR_EL2) & MDCR_EL2_TPM))
 			set |= HDFGRTR_EL2_PMUSERENR_EL0;
 
+		if (kvm_pmu_hyp_counter_mask(vcpu))
+			set |= HDFGRTR_EL2_PMCNTEN;
+
 		*vcpu_fgt(vcpu, HDFGRTR_EL2) |= set;
 	}
 }
@@ -1927,6 +1930,9 @@ static void __compute_hdfgwtr(struct kvm_vcpu *vcpu)
 		if (is_hyp_ctxt(vcpu))
 			set |= HDFGWTR_EL2_PMUSERENR_EL0;
 
+		if (kvm_pmu_hyp_counter_mask(vcpu))
+			set |= HDFGWTR_EL2_PMCNTEN;
+
 		*vcpu_fgt(vcpu, HDFGWTR_EL2) |= set;
 	}
 }
diff --git a/arch/arm64/kvm/debug.c b/arch/arm64/kvm/debug.c
index 629a85b8dcdd9..2a1e213d33fe1 100644
--- a/arch/arm64/kvm/debug.c
+++ b/arch/arm64/kvm/debug.c
@@ -81,15 +81,18 @@ void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
 			/*
 			 * Take out the coarse grain traps if we are using
 			 * fine grain traps and enforce counter access with
-			 * HPMN.
+			 * HPMN. Keep TPMCR when L1 sub-partitions its counters
+			 * so PMCR_EL0 reads and writes trap for multiplexing.
 			 */
 			vcpu->arch.mdcr_el2 &= ~MDCR_EL2_HPMN;
 			vcpu->arch.mdcr_el2 |= FIELD_PREP(MDCR_EL2_HPMN,
 							  nr_guest_cntr);
 
-			if (cpus_have_final_cap(ARM64_HAS_FGT))
-				vcpu->arch.mdcr_el2 &= ~(MDCR_EL2_TPM |
-							 MDCR_EL2_TPMCR);
+			if (cpus_have_final_cap(ARM64_HAS_FGT)) {
+				vcpu->arch.mdcr_el2 &= ~MDCR_EL2_TPM;
+				if (!kvm_pmu_hyp_counter_mask(vcpu))
+					vcpu->arch.mdcr_el2 &= ~MDCR_EL2_TPMCR;
+			}
 		}
 	}
 
diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
index c3d70fb477d4b..a78add78e6afe 100644
--- a/arch/arm64/kvm/pmu-direct.c
+++ b/arch/arm64/kvm/pmu-direct.c
@@ -91,6 +91,82 @@ static u64 kvm_vcpu_pmu_guest_counter_mask(struct kvm_vcpu *vcpu)
 
 static void kvm_pmu_set_guest_owned(struct kvm_vcpu *vcpu);
 
+static u64 kvm_pmu_part_active_cnten_mask(struct kvm_vcpu *vcpu)
+{
+	u64 guest_mask = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+	u64 hyp_mask = kvm_pmu_hyp_counter_mask(vcpu);
+	u64 pmcr = __vcpu_sys_reg(vcpu, PMCR_EL0);
+	u64 mdcr = __vcpu_sys_reg(vcpu, MDCR_EL2);
+	u64 active = 0;
+
+	if (pmcr & ARMV8_PMU_PMCR_E)
+		active |= guest_mask & ~hyp_mask;
+	if (mdcr & MDCR_EL2_HPME)
+		active |= hyp_mask;
+
+	return active;
+}
+
+static void kvm_pmu_part_sync_hw_enables(struct kvm_vcpu *vcpu)
+{
+	u64 guest_mask = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+	u64 cnten = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0) &
+		    kvm_pmu_part_active_cnten_mask(vcpu);
+	u64 pmcr = __vcpu_sys_reg(vcpu, PMCR_EL0);
+	u64 mdcr = __vcpu_sys_reg(vcpu, MDCR_EL2);
+	u64 pmcr_mask = ARMV8_PMU_PMCR_MASK &
+			~(ARMV8_PMU_PMCR_P | ARMV8_PMU_PMCR_C);
+
+	if (!kvm_has_feat(vcpu->kvm, ID_AA64DFR0_EL1, PMUVer, V3P5))
+		pmcr_mask &= ~ARMV8_PMU_PMCR_LP;
+
+	pmcr &= pmcr_mask;
+	if (mdcr & MDCR_EL2_HPME)
+		pmcr |= ARMV8_PMU_PMCR_E;
+
+	write_sysreg(~cnten & guest_mask, pmcntenclr_el0);
+	write_sysreg(cnten & guest_mask, pmcntenset_el0);
+	write_sysreg(pmcr, pmcr_el0);
+}
+
+static void kvm_pmu_direct_cnten_write(struct kvm_vcpu *vcpu, u64 val, bool set)
+{
+	u64 mask = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+
+	lockdep_assert_preemption_disabled();
+
+	val &= mask;
+	if (set) {
+		__vcpu_rmw_sys_reg(vcpu, PMCNTENSET_EL0, |=, val);
+		if (val)
+			kvm_pmu_set_guest_owned(vcpu);
+	} else {
+		__vcpu_rmw_sys_reg(vcpu, PMCNTENSET_EL0, &=, ~val);
+	}
+
+	if (!kvm_pmu_part_on_cpu(vcpu))
+		return;
+
+	if (vcpu->arch.pmu.multiplex_enables)
+		kvm_pmu_part_sync_hw_enables(vcpu);
+	else if (set)
+		write_sysreg(val, pmcntenset_el0);
+	else
+		write_sysreg(val, pmcntenclr_el0);
+}
+
+static u64 kvm_pmu_direct_cnten_read(struct kvm_vcpu *vcpu)
+{
+	u64 mask = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+
+	lockdep_assert_preemption_disabled();
+
+	if (kvm_pmu_part_on_cpu(vcpu) && !vcpu->arch.pmu.multiplex_enables)
+		return read_sysreg(pmcntenset_el0) & mask;
+
+	return __vcpu_sys_reg(vcpu, PMCNTENSET_EL0) & mask;
+}
+
 static void kvm_pmu_direct_pmcr_write(struct kvm_vcpu *vcpu, u64 val)
 {
 	bool reset_p = val & ARMV8_PMU_PMCR_P;
@@ -134,7 +210,10 @@ static void kvm_pmu_direct_pmcr_write(struct kvm_vcpu *vcpu, u64 val)
 			write_pmevcntrn(i, 0);
 	}
 
-	write_sysreg(val & pmcr_mask, pmcr_el0);
+	if (vcpu->arch.pmu.multiplex_enables)
+		kvm_pmu_part_sync_hw_enables(vcpu);
+	else
+		write_sysreg(val & pmcr_mask, pmcr_el0);
 }
 
 static u64 kvm_pmu_direct_pmcr_read(struct kvm_vcpu *vcpu)
@@ -148,6 +227,10 @@ static u64 kvm_pmu_direct_pmcr_read(struct kvm_vcpu *vcpu)
 		return kvm_vcpu_read_pmcr(vcpu);
 
 	pmcr = read_sysreg(pmcr_el0);
+	if (vcpu->arch.pmu.multiplex_enables) {
+		pmcr &= ~ARMV8_PMU_PMCR_MASK;
+		pmcr |= __vcpu_sys_reg(vcpu, PMCR_EL0) & ARMV8_PMU_PMCR_MASK;
+	}
 	if (!kvm_has_feat(vcpu->kvm, ID_AA64DFR0_EL1, PMUVer, V3P5))
 		pmcr &= ~ARMV8_PMU_PMCR_LP;
 
@@ -231,6 +314,7 @@ static u64 kvm_pmu_direct_cntr_read(struct kvm_vcpu *vcpu, u8 idx)
 
 	return read_pmevcntrn(idx);
 }
+
 static void kvm_pmu_direct_cntr_write(struct kvm_vcpu *vcpu, u8 idx, u64 val)
 {
 	lockdep_assert_preemption_disabled();
@@ -305,10 +389,7 @@ u64 kvm_pmu_direct_reg_read(struct kvm_vcpu *vcpu, unsigned int reg)
 	case PMEVTYPER0_EL0 ... PMCCFILTR_EL0:
 		return __vcpu_sys_reg(vcpu, reg);
 	case PMCNTENSET_EL0:
-		if (kvm_pmu_part_on_cpu(vcpu))
-			return read_sysreg(pmcntenset_el0) &
-			       kvm_vcpu_pmu_guest_counter_mask(vcpu);
-		return __vcpu_sys_reg(vcpu, reg);
+		return kvm_pmu_direct_cnten_read(vcpu);
 	case PMINTENSET_EL1:
 		if (kvm_pmu_part_on_cpu(vcpu))
 			return read_sysreg(pmintenset_el1) &
@@ -428,18 +509,7 @@ void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu, unsigned int reg,
 		kvm_pmu_apply_single_event_filter(vcpu, reg - PMEVTYPER0_EL0);
 		break;
 	case PMCNTENSET_EL0:
-		val &= kvm_vcpu_pmu_guest_counter_mask(vcpu);
-		if (set) {
-			__vcpu_rmw_sys_reg(vcpu, PMCNTENSET_EL0, |=, val);
-			if (val)
-				kvm_pmu_set_guest_owned(vcpu);
-			if (kvm_pmu_part_on_cpu(vcpu))
-				write_sysreg(val, pmcntenset_el0);
-		} else {
-			__vcpu_rmw_sys_reg(vcpu, PMCNTENSET_EL0, &=, ~val);
-			if (kvm_pmu_part_on_cpu(vcpu))
-				write_sysreg(val, pmcntenclr_el0);
-		}
+		kvm_pmu_direct_cnten_write(vcpu, val, set);
 		break;
 	case PMINTENSET_EL1:
 		val &= kvm_vcpu_pmu_guest_counter_mask(vcpu);
@@ -562,6 +632,7 @@ static void __kvm_pmu_load(struct kvm_vcpu *vcpu, bool reserve_counters)
 	isb();
 
 	vcpu->arch.pmu.loaded_on_cpu = true;
+	vcpu->arch.pmu.multiplex_enables = !!kvm_pmu_hyp_counter_mask(vcpu);
 	kvm_arm_setup_mdcr_el2(vcpu);
 	isb();
 
@@ -585,14 +656,6 @@ static void __kvm_pmu_load(struct kvm_vcpu *vcpu, bool reserve_counters)
 		write_sysreg(val, pmuserenr_el0);
 	}
 
-	/* Save only the stateful writable bits. */
-	val = __vcpu_sys_reg(vcpu, PMCR_EL0);
-	mask = ARMV8_PMU_PMCR_MASK &
-		~(ARMV8_PMU_PMCR_P | ARMV8_PMU_PMCR_C);
-	if (!kvm_has_feat(vcpu->kvm, ID_AA64DFR0_EL1, PMUVer, V3P5))
-		mask &= ~ARMV8_PMU_PMCR_LP;
-	write_sysreg(val & mask, pmcr_el0);
-
 	/*
 	 * When handling these:
 	 * 1. Apply only the bits for guest counters (indicated by mask)
@@ -608,9 +671,23 @@ static void __kvm_pmu_load(struct kvm_vcpu *vcpu, bool reserve_counters)
 	write_sysreg(mask, pmovsclr_el0);
 	isb();
 
-	val = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0);
-	write_sysreg(val & mask, pmcntenset_el0);
-	write_sysreg(~val & mask, pmcntenclr_el0);
+	if (vcpu->arch.pmu.multiplex_enables) {
+		kvm_pmu_part_sync_hw_enables(vcpu);
+	} else {
+		u64 pmcr_mask = ARMV8_PMU_PMCR_MASK &
+				~(ARMV8_PMU_PMCR_P | ARMV8_PMU_PMCR_C);
+
+		if (!kvm_has_feat(vcpu->kvm, ID_AA64DFR0_EL1, PMUVer, V3P5))
+			pmcr_mask &= ~ARMV8_PMU_PMCR_LP;
+
+		/* Save only the stateful writable bits. */
+		val = __vcpu_sys_reg(vcpu, PMCR_EL0);
+		write_sysreg(val & pmcr_mask, pmcr_el0);
+
+		val = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0);
+		write_sysreg(val & mask, pmcntenset_el0);
+		write_sysreg(~val & mask, pmcntenclr_el0);
+	}
 
 	val = __vcpu_sys_reg(vcpu, PMINTENSET_EL1);
 	write_sysreg(val & mask, pmintenset_el1);
@@ -674,8 +751,10 @@ static void __kvm_pmu_put(struct kvm_vcpu *vcpu, bool release_counters)
 	daif = local_daif_save();
 
 	/* Mask these to only save the guest relevant bits. */
-	val = read_sysreg(pmcntenset_el0);
-	__vcpu_assign_sys_reg(vcpu, PMCNTENSET_EL0, val & mask);
+	if (!vcpu->arch.pmu.multiplex_enables) {
+		val = read_sysreg(pmcntenset_el0);
+		__vcpu_assign_sys_reg(vcpu, PMCNTENSET_EL0, val & mask);
+	}
 
 	val = read_sysreg(pmintenset_el1);
 	__vcpu_assign_sys_reg(vcpu, PMINTENSET_EL1, val & mask);
@@ -707,12 +786,14 @@ static void __kvm_pmu_put(struct kvm_vcpu *vcpu, bool release_counters)
 		write_sysreg(ARMV8_PMU_USERENR_MASK, pmuserenr_el0);
 	}
 
-	val = read_sysreg(pmcr_el0);
-	pmcr_mask = ARMV8_PMU_PMCR_MASK;
-	if (!kvm_has_feat(vcpu->kvm, ID_AA64DFR0_EL1, PMUVer, V3P5))
-		pmcr_mask &= ~ARMV8_PMU_PMCR_LP;
-	__vcpu_rmw_sys_reg(vcpu, PMCR_EL0, &=, ~ARMV8_PMU_PMCR_MASK);
-	__vcpu_rmw_sys_reg(vcpu, PMCR_EL0, |=, val & pmcr_mask);
+	if (!vcpu->arch.pmu.multiplex_enables) {
+		pmcr_mask = ARMV8_PMU_PMCR_MASK;
+		if (!kvm_has_feat(vcpu->kvm, ID_AA64DFR0_EL1, PMUVer, V3P5))
+			pmcr_mask &= ~ARMV8_PMU_PMCR_LP;
+		val = read_sysreg(pmcr_el0);
+		__vcpu_rmw_sys_reg(vcpu, PMCR_EL0, &=, ~ARMV8_PMU_PMCR_MASK);
+		__vcpu_rmw_sys_reg(vcpu, PMCR_EL0, |=, val & pmcr_mask);
+	}
 
 	val = ARMV8_PMU_PMCR_LC;
 	if (host_data_test_flag(HAS_PMUV3P5))
@@ -725,6 +806,7 @@ static void __kvm_pmu_put(struct kvm_vcpu *vcpu, bool release_counters)
 	kvm_pmu_drain_pending_ovf(vcpu);
 
 	vcpu->arch.pmu.loaded_on_cpu = false;
+	vcpu->arch.pmu.multiplex_enables = false;
 	kvm_arm_setup_mdcr_el2(vcpu);
 	isb();
 
@@ -756,9 +838,9 @@ void kvm_pmu_put(struct kvm_vcpu *vcpu)
  * kvm_pmu_reload_part() - Reload partitioned PMU traps, filters, and state
  * @vcpu: Pointer to struct kvm_vcpu
  *
- * Refresh MDCR_EL2 trap bits, event filters, and hardware register state
- * without releasing the host counter reservation when the partitioned PMU is
- * already loaded on the CPU.
+ * Refresh fine-grained traps, MDCR_EL2 trap bits, event filters, and
+ * enable multiplexing without releasing the host counter reservation
+ * when the partitioned PMU is already loaded on the CPU.
  */
 void kvm_pmu_reload_part(struct kvm_vcpu *vcpu)
 {
@@ -913,7 +995,11 @@ bool kvm_pmu_part_overflow_status(struct kvm_vcpu *vcpu)
 
 	if (kvm_pmu_part_on_cpu(vcpu)) {
 		pmint = read_pmintenset();
-		pmcr = read_pmcr();
+		if (vcpu->arch.pmu.multiplex_enables)
+			pmcr = READ_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt,
+						      PMCR_EL0));
+		else
+			pmcr = read_pmcr();
 	} else {
 		pmint = READ_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt,
 					       PMINTENSET_EL1));
diff --git a/include/kvm/arm_pmu.h b/include/kvm/arm_pmu.h
index 9be7905080574..1d2af875b6b0e 100644
--- a/include/kvm/arm_pmu.h
+++ b/include/kvm/arm_pmu.h
@@ -47,6 +47,7 @@ struct kvm_pmu {
 	int irq_num;
 	bool created;
 	bool loaded_on_cpu;
+	bool multiplex_enables;
 	enum vcpu_pmu_register_access access;
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog


