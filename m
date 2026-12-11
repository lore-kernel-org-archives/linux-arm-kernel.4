Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF12606B502
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z+bTNn+o;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+LT/RZ/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PF7OOpjClVeY6mYsnRFgSVl1N13HFeVXJh+6pI3QTL8=; b=Z+bTNn+ozSLuQJ93hDvomktFIl
	mHuRWEljNUchvAkCQri1MiJ+aa4X0XrqLo1VllksIm1nRRlIHOPo1BTS4bQwVO394yq//TqtCxezA
	QYIlNMCs/UIoalA90x0iV4fTGLa8YQFxfY6FneWtWyH6FjdFMRg4YZ1UTuNFbFRHkWdvBLRsafNZp
	lIJOjToM3F1sviEOfKTYkwpZKx8NObDWCyg9j8qA9nUcMAryehpqNTURaBqxDnvEmaG4YTHjcmkN8
	l8ZKGpV4VqwoDd9If1rFWc7oH3+g1/Tjnb6dh9/BOioGmEX5ZgYLEPxMmn66V4czIvdHv87W8ZP5l
	Lm4VVd7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5HC-00000001dpB-199f;
	Fri, 11 Dec 2026 18:23:26 +0000
Received: from mail-oa1-x47.google.com ([2001:4860:4864:20::47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Gm-00000001dJq-1ySY
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:23:01 +0000
Received: by mail-oa1-x47.google.com with SMTP id 586e51a60fabf-45e6091d8a1so852171fac.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013379; x=1797618179; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PF7OOpjClVeY6mYsnRFgSVl1N13HFeVXJh+6pI3QTL8=;
        b=D+LT/RZ/16r1UkMouglZDsRMTFqRgtymllVqcFgybTbXHYUdTK6jAQd1bbM61naL5u
         BeOE870hSBay8MZ6JHYXLITwE4JH3+Ax6zRDx+5BKG0OQiL/NLaxrWSvg+60eHQlDlBp
         pwavOyAsmB9HlxDMUdMmDcfQ4Ex3ZVurlKoXR8kPM5jCbxlv8O3pZpzftfynhnBTD1oi
         MrTg16hNjzvOZ5smJEIykprAd7MsPqlk5PFj6QwlkjlqwguxKl8sMjI2ONHWOKHz6Zz5
         5rzEC+bmZkBmMVv5eSOj/mzELdRVXZHm9Q8FKHkSJeA9KwRHK+p9/4Ap2rd33RH+SFgM
         zO5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013379; x=1797618179;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PF7OOpjClVeY6mYsnRFgSVl1N13HFeVXJh+6pI3QTL8=;
        b=oD9wLtBCft8tTOfRFxGD7onXW6IRVyjtSTw7LUBV8vom7200nqP8KXuL+ZgdlHFSby
         K1dKKpbb+iADr7ddMuYFcG7u8r83l+B5hJUMD3BlsggDzG0ZPD8KEZJOXm/e1j9mEWx7
         sxEAOkD7bASF7/DYNPn5N2gr9MWZSlbZOi6TC53aB0aDKLIKfGU0PgJYZF0l0SFBvhCi
         1K2Ree4XDdcEe76nO2n6SRACktmm6j0mbFUnIEK5fbUBXSd5ftKi8brXEVW0y3OC1fPj
         0EhHkmrPWd8f6ZTMVea9eO3jBV63iqSi9lBfGJOiwqXkTqWorMA29Ph+4/UEski4JyVJ
         0AaQ==
X-Forwarded-Encrypted: i=1; AL+hErFG+dNXSMrOUuHsCjtPno0cGgBLtZq7eKmEzPWPAdTiG5zCPiWCG5iSgiqkvd7h5VnCevXpmwDQAVZOLRLUeJ8u@lists.infradead.org
X-Gm-Message-State: APuU4Z9TgE/fDNGicX76fWQob3meWaU+KNECk+r/MgBCIdgPAiUpnhqC
	EijfqjT47FPzWUrxFGPlm7xwiY7+5Cyefk3owk1be94Nh12iSkZpmi/7ebYQfmaKa+6z+CL3gkf
	WzNUjW3fx0pMXiSr7pYJhaSGUhw==
X-Received: from jahd23.prod.google.com ([2002:a05:6638:86d7:b0:624:4ecc:508d])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1a16:b0:571:ceaa:3e29 with SMTP id 5614622812f47-57fc5c9993emr3261975b6e.0.1797013378719;
 Fri, 11 Dec 2026 10:22:58 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:23 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-17-coltonlewis@google.com>
Subject: [PATCH v11 16/31] KVM: arm64: Enforce PMU event filter at vcpu_load()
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
X-CRM114-CacheID: sfid-20261211_102300_533490_A6684424 
X-CRM114-Status: GOOD (  16.44  )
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

The KVM PMU event filter uAPI requires disallowed events not to count.
Because userspace can install or update the event filter independently
of guest register writes, re-apply the filter on every vCPU load as well
as on trapped PMEVTYPER<n>_EL0 and PMCCFILTR_EL0 writes, excluding all
exception levels in hardware whenever the selected event is blocked.

Teach kvm_pmc_counts_at_el2() to honor MDCR_EL2.HCCD for PMCCNTR_EL0 in
addition to MDCR_EL2.HPMD for non-hypervisor event counters, and reuse
kvm_pmc_counts_at_el{0,1,2}() in kvm_pmu_apply_single_event_filter() to
compute the physical EL0 and EL1 exclusion bits (remapping guest EL2
counting onto physical EL1 when is_hyp_ctxt(vcpu) is true).

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/pmu-direct.c | 76 +++++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pmu.c        |  7 +++-
 2 files changed, 82 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
index 30aa8c628b811..f941f1d377d6f 100644
--- a/arch/arm64/kvm/pmu-direct.c
+++ b/arch/arm64/kvm/pmu-direct.c
@@ -266,6 +266,65 @@ u64 kvm_pmu_direct_reg_read(struct kvm_vcpu *vcpu, unsigned int reg)
 	}
 }
 
+static void kvm_pmu_apply_single_event_filter(struct kvm_vcpu *vcpu, u8 idx)
+{
+	struct kvm_pmc *pmc;
+	u64 guest_counters;
+	bool count_el0, count_el1;
+	u64 val, evsel;
+
+	guard(preempt)();
+
+	if (!kvm_pmu_part_on_cpu(vcpu))
+		return;
+
+	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+	if (KVM_BUG_ON(idx >= KVM_ARMV8_PMU_MAX_COUNTERS ||
+		       !(guest_counters & BIT_ULL(idx)), vcpu->kvm))
+		return;
+
+	pmc = kvm_vcpu_idx_to_pmc(vcpu, idx);
+
+	if (idx == ARMV8_PMU_CYCLE_IDX) {
+		val = __vcpu_sys_reg(vcpu, PMCCFILTR_EL0);
+		val &= kvm_pmu_evtyper_mask(vcpu->kvm) &
+		       ~kvm_pmu_event_mask(vcpu->kvm);
+		evsel = ARMV8_PMUV3_PERFCTR_CPU_CYCLES;
+	} else {
+		val = __vcpu_sys_reg(vcpu, PMEVTYPER0_EL0 + idx);
+		val &= kvm_pmu_evtyper_mask(vcpu->kvm);
+		evsel = val & kvm_pmu_event_mask(vcpu->kvm);
+	}
+
+	if (vcpu->kvm->arch.pmu_filter &&
+	    evsel != ARMV8_PMUV3_PERFCTR_SW_INCR &&
+	    evsel != ARMV8_PMUV3_PERFCTR_CHAIN &&
+	    !test_bit(evsel, vcpu->kvm->arch.pmu_filter)) {
+		count_el0 = false;
+		count_el1 = false;
+	} else {
+		count_el0 = kvm_pmc_counts_at_el0(pmc);
+		if (is_hyp_ctxt(vcpu))
+			count_el1 = kvm_pmc_counts_at_el2(pmc);
+		else
+			count_el1 = kvm_pmc_counts_at_el1(pmc);
+	}
+
+	val &= ~(ARMV8_PMU_INCLUDE_EL2 |
+		 ARMV8_PMU_EXCLUDE_EL0 | ARMV8_PMU_EXCLUDE_EL1 |
+		 ARMV8_PMU_EXCLUDE_NS_EL0 | ARMV8_PMU_EXCLUDE_NS_EL1 |
+		 ARMV8_PMU_EXCLUDE_EL3);
+	if (!count_el0)
+		val |= ARMV8_PMU_EXCLUDE_EL0;
+	if (!count_el1)
+		val |= ARMV8_PMU_EXCLUDE_EL1;
+
+	if (idx == ARMV8_PMU_CYCLE_IDX)
+		write_pmccfiltr(val);
+	else
+		write_pmevtypern(idx, val);
+}
+
 /**
  * kvm_pmu_direct_reg_write() - Write a guest PMU register for Partitioned PMU
  * @vcpu: Pointer to vcpu struct
@@ -304,6 +363,7 @@ void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu, unsigned int reg,
 		if (reg == PMCCFILTR_EL0)
 			mask &= ~kvm_pmu_event_mask(vcpu->kvm);
 		__vcpu_assign_sys_reg(vcpu, reg, val & mask);
+		kvm_pmu_apply_single_event_filter(vcpu, reg - PMEVTYPER0_EL0);
 		break;
 	case PMCNTENSET_EL0:
 		val &= kvm_vcpu_pmu_guest_counter_mask(vcpu);
@@ -365,6 +425,21 @@ u64 kvm_pmu_guest_counter_mask(void)
 	return kvm_vcpu_pmu_guest_counter_mask(kvm_get_running_vcpu());
 }
 
+static void kvm_pmu_apply_event_filter(struct kvm_vcpu *vcpu)
+{
+	struct arm_pmu *pmu = vcpu->kvm->arch.arm_pmu;
+	unsigned long guest_counters;
+	u8 i;
+
+	if (!pmu)
+		return;
+
+	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+
+	for_each_set_bit(i, &guest_counters, ARMPMU_MAX_HWEVENTS)
+		kvm_pmu_apply_single_event_filter(vcpu, i);
+}
+
 /**
  * kvm_pmu_load() - Load untrapped PMU registers
  * @vcpu: Pointer to struct kvm_vcpu
@@ -396,6 +471,7 @@ void kvm_pmu_load(struct kvm_vcpu *vcpu)
 	}
 
 	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+	kvm_pmu_apply_event_filter(vcpu);
 
 	for_each_set_bit(i, &guest_counters, ARMPMU_MAX_HWEVENTS) {
 		val = __vcpu_sys_reg(vcpu, PMEVCNTR0_EL0 + i);
diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index 29e65a314a8a5..8d8cfc71408db 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -970,8 +970,13 @@ bool kvm_pmc_counts_at_el2(struct kvm_pmc *pmc)
 	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
 	u64 mdcr = __vcpu_sys_reg(vcpu, MDCR_EL2);
 
-	if (!kvm_pmu_counter_is_hyp(vcpu, pmc->idx) && (mdcr & MDCR_EL2_HPMD))
+	if (pmc->idx == ARMV8_PMU_CYCLE_IDX) {
+		if (mdcr & MDCR_EL2_HCCD)
+			return false;
+	} else if (!kvm_pmu_counter_is_hyp(vcpu, pmc->idx) &&
+		   (mdcr & MDCR_EL2_HPMD)) {
 		return false;
+	}
 
 	return kvm_pmc_read_evtreg(pmc) & ARMV8_PMU_INCLUDE_EL2;
 }
-- 
2.56.1.987.g2ec0ab4260-goog


