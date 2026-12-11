Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA4C606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UKIyE2W6;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KvDo+PZJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TMWi6M43mmHxaEj45n6Zzp/RaNirycQLOkkvzJefh64=; b=UKIyE2W6fAr8602dlqCa4A9dLP
	pzVTAsz+09gPTKoR7F1fX2RVzGFIutksjP6Bo13Y4D9+cKA2dAXjeol34b+7JyFbShmkUhjyVJRWy
	mEDA2Fm8HbD4IeeiE6DwPD0tU+K6W9Eo2TWJ896G7pJwQWdynxwcaNQn1XgVYPnOzy3gwVfmmc+Iv
	dbIIYBVvi6+SJPehN0HwGCzoMUNZXBjxEnUll4LHbD60m+95/ZZ5R7I1MJ8V4luzxWtDytEAUULHE
	eDf2wkpROo8Od3PHho4s1odE73LD3YCEAyh8nyPNwud0k94yLnE8/b8/FbsR4Muv2j+MwygqF5ZJJ
	sUon8J/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5HJ-00000001e1i-0YU8;
	Fri, 11 Dec 2026 18:23:33 +0000
Received: from mail-oi1-x248.google.com ([2607:f8b0:4864:20::248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5H0-00000001db1-1XLS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:23:18 +0000
Received: by mail-oi1-x248.google.com with SMTP id 5614622812f47-4dc57e2a3f2so1959300b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013393; x=1797618193; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMWi6M43mmHxaEj45n6Zzp/RaNirycQLOkkvzJefh64=;
        b=KvDo+PZJBRCUvRr0zU7HmVhOassrj4nB3924uMGg5dqm7QShKl4dZ+7RT0kuk3hToD
         lAbGW8G/AAeK+Qg35yJbWbKYrSeVOE6HHzI3O1wmTSzjfrxlGxP/NMhHQHx1wdSSELhk
         oQKX9htcQ2gZOjnFJTAt56vPb55QgDN3rZf/JQf/1Fo3Mzh/GwwdXhvc8QV7139ORACh
         RtyuUZKrvI6hFv6CmiY8jreR3L0T91aQPZoqnQim+efl72FKfsFu/yuwwteFeRJg3/k0
         By4CUU08s1C71kszbXlfF3JPSSVOJN/puLVQvoL/Tr34RDzA1pxVOTvcC28DFgomDYhN
         SVIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013393; x=1797618193;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMWi6M43mmHxaEj45n6Zzp/RaNirycQLOkkvzJefh64=;
        b=i1CTK8XJUCCajRC1QacmZORkB/0xLvNAILyIaRzQa3/NQZTrBy9Q4sF500p3LfjLXs
         sB1W5MunUTi8hR66hBNshV5gjBXl9/XU1DpvGBXDlaH+Kl9SXsBC7Se5A1sSHqgOKVZ/
         WoD35D7+1NjaNcKWIF+bn4hct0UFGENp1bOd58wdbQP29isXebOPx9V3hwNlR9WPXgBn
         vHwQOhezKuhr+gseKjCy7qNMjUidRLpCPwYm+CLdX8VV1g8zYsPNmQTUqrFKbdAfv26w
         mbaC1pbvC9AxV56EeCldzvJ7d7pdgbDycsOuwV1rLZnX6/tcASl6n1GYIUrDVd4QuJuw
         Uf1A==
X-Forwarded-Encrypted: i=1; AL+hErGDCMZhpr/P6RvhA1Xpc5adBn8UJlS5jgSbAIdB1aSnmHIrwR0dDyfxvaOqAK3yiRDnlvBONbqITLN4J4Z7zP6u@lists.infradead.org
X-Gm-Message-State: APuU4Z9aXaoJNGCBe3EOnI0ZgcYTsNg24YndKLjkH1WHR9CwDPtwf4lV
	aHRp0RI97Zis/1nT+8xPTP/MQgTR300avk1paC8UPaFfKZ8hD6Usj8+SL2zrkOQRUgcgLZPdZGW
	J/p1S50v48DekzVURct26F0wSkw==
X-Received: from jabis8.prod.google.com ([2002:a05:6638:8508:b0:622:d468:1da5])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:5189:b0:573:4714:5d7c with SMTP id 5614622812f47-57fc62a70f5mr3974969b6e.66.1797013392503;
 Fri, 11 Dec 2026 10:23:12 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:30 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-24-coltonlewis@google.com>
Subject: [PATCH v11 23/31] KVM: arm64: Detect overflows for the Partitioned PMU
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
X-CRM114-CacheID: sfid-20261211_102314_851055_A08BBBB4 
X-CRM114-Status: GOOD (  20.63  )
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

Evaluate whether any enabled and unmasked guest counter has overflowed
in kvm_pmu_part_overflow_status() so KVM updates the virtual PMU
interrupt level in the vGIC (or userspace IRQ state) across VM entries
and host PMU overflow interrupts:
- Outside interrupt context (including kvm_pmu_flush_hwstate() before
  guest entry), drain live hardware guest overflows and pmovs_pending
  into shadow PMOVSSET_EL0; in interrupt/pseudo-NMI context, accumulate
  any extra hardware overflows into pmovs_pending and read
  PMOVSSET_EL0 | pmovs_pending without modifying sys_regs[].
- Check (PMOVSSET_EL0 & PMINTENSET_EL1) against PMCR_EL0.E for guest
  counters 0..HPMN-1 and PMCCNTR_EL0, and against MDCR_EL2.HPME for
  nested hypervisor counters HPMN..N-1.
- In kvm_pmu_handle_guest_irq(), raise KVM_REQ_IRQ_PENDING and kick the
  vCPU (or queue overflow_work when running in NMI context) when an
  unmasked guest overflow occurs.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/pmu-direct.c | 99 +++++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pmu-emul.c   |  4 +-
 arch/arm64/kvm/pmu.c        |  8 +++
 include/kvm/arm_pmu.h       |  2 +
 4 files changed, 111 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
index d7d54dccb9cb5..c3d70fb477d4b 100644
--- a/arch/arm64/kvm/pmu-direct.c
+++ b/arch/arm64/kvm/pmu-direct.c
@@ -841,6 +841,105 @@ void kvm_pmu_handle_guest_irq(u64 pmovsr)
 	write_pmovsclr(govf);
 	isb();
 	atomic64_or(govf, &vcpu->arch.pmu.pmovs_pending);
+
+	if (kvm_pmu_part_overflow_status(vcpu)) {
+		kvm_make_request(KVM_REQ_IRQ_PENDING, vcpu);
+
+		if (!in_nmi())
+			kvm_vcpu_kick(vcpu);
+		else
+			irq_work_queue(&vcpu->arch.pmu.overflow_work);
+	}
+}
+
+/**
+ * kvm_pmu_part_overflow_status() - Determine if any guest counters have overflowed
+ * @vcpu: Pointer to struct kvm_vcpu
+ *
+ * Determine if any guest counters have overflowed and therefore an
+ * IRQ needs to be injected into the guest. Outside interrupt context,
+ * drain live hardware overflows and pmovs_pending into shadow
+ * PMOVSSET_EL0 so guest-visible state is architectural before entry.
+ * If an overflow is detected while access is VCPU_PMU_ACCESS_FREE
+ * (for example, after state restoration via KVM_SET_ONE_REG),
+ * transition the vCPU to VCPU_PMU_ACCESS_GUEST_OWNED.
+ *
+ * Return: True if there was an overflow, false otherwise
+ */
+bool kvm_pmu_part_overflow_status(struct kvm_vcpu *vcpu)
+{
+	u64 mask = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+	u64 hyp_mask = kvm_pmu_hyp_counter_mask(vcpu);
+	bool in_irq = in_hardirq() || in_nmi();
+	bool irqs_saved = false;
+	bool running = false;
+	unsigned long flags = 0;
+	u64 pmovs, pmint, pmcr, reg;
+	bool overflow;
+
+	if (!in_irq) {
+		preempt_disable();
+		running = vcpu == kvm_get_running_vcpu();
+		if (kvm_pmu_part_on_cpu(vcpu)) {
+			local_irq_save(flags);
+			irqs_saved = true;
+			kvm_pmu_drain_pending_ovf(vcpu);
+		} else if (running) {
+			kvm_pmu_drain_pending_ovf(vcpu);
+		}
+	} else if (kvm_pmu_part_on_cpu(vcpu)) {
+		u64 hw_ovf = read_sysreg(pmovsset_el0) & mask;
+
+		if (hw_ovf) {
+			write_sysreg(hw_ovf, pmovsclr_el0);
+			isb();
+			atomic64_or(hw_ovf, &vcpu->arch.pmu.pmovs_pending);
+		}
+	}
+
+	pmovs = atomic64_read(&vcpu->arch.pmu.pmovs_pending);
+	if (in_irq || !running) {
+		/* Pairs with smp_wmb() in kvm_pmu_drain_pending_ovf(). */
+		smp_rmb();
+	}
+	pmovs |= READ_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt, PMOVSSET_EL0));
+	if (!(pmovs & mask)) {
+		if (irqs_saved)
+			local_irq_restore(flags);
+		if (!in_irq)
+			preempt_enable();
+		return false;
+	}
+
+	if (kvm_pmu_part_on_cpu(vcpu)) {
+		pmint = read_pmintenset();
+		pmcr = read_pmcr();
+	} else {
+		pmint = READ_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt,
+					       PMINTENSET_EL1));
+		pmcr = READ_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt, PMCR_EL0));
+	}
+
+	if (irqs_saved)
+		local_irq_restore(flags);
+	if (!in_irq)
+		preempt_enable();
+
+	reg = pmovs & pmint & mask;
+	if (!(pmcr & ARMV8_PMU_PMCR_E))
+		reg &= hyp_mask;
+	if (hyp_mask && !(__vcpu_sys_reg(vcpu, MDCR_EL2) & MDCR_EL2_HPME))
+		reg &= ~hyp_mask;
+
+	overflow = !!reg;
+
+	if (overflow && !in_irq &&
+	    kvm_pmu_get_access(vcpu) == VCPU_PMU_ACCESS_FREE) {
+		scoped_guard(preempt)
+			kvm_pmu_set_guest_owned(vcpu);
+	}
+
+	return overflow;
 }
 
 /**
diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 653a89b3f11f9..aa30b1c597c54 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -254,7 +254,7 @@ void kvm_pmu_reprogram_counter_mask(struct kvm_vcpu *vcpu, u64 val)
  * counter where the values of the global enable control, PMOVSSET_EL0[n], and
  * PMINTENSET_EL1[n] are all 1.
  */
-bool kvm_pmu_overflow_status(struct kvm_vcpu *vcpu)
+bool kvm_pmu_emul_overflow_status(struct kvm_vcpu *vcpu)
 {
 	u64 reg = __vcpu_sys_reg(vcpu, PMOVSSET_EL0);
 
@@ -386,7 +386,7 @@ static void kvm_pmu_perf_overflow(struct perf_event *perf_event,
 		kvm_pmu_counter_increment(vcpu, BIT(idx + 1),
 					  ARMV8_PMUV3_PERFCTR_CHAIN);
 
-	if (kvm_pmu_overflow_status(vcpu)) {
+	if (kvm_pmu_emul_overflow_status(vcpu)) {
 		kvm_make_request(KVM_REQ_IRQ_PENDING, vcpu);
 
 		if (!in_nmi())
diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index 2fa91264649e9..150bbeaa97013 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -409,6 +409,14 @@ u64 kvm_pmu_evtyper_mask(struct kvm *kvm)
 	return mask;
 }
 
+bool kvm_pmu_overflow_status(struct kvm_vcpu *vcpu)
+{
+	if (kvm_pmu_is_partitioned(vcpu->kvm))
+		return kvm_pmu_part_overflow_status(vcpu);
+
+	return kvm_pmu_emul_overflow_status(vcpu);
+}
+
 static void kvm_pmu_update_state(struct kvm_vcpu *vcpu)
 {
 	struct kvm_pmu *pmu = &vcpu->arch.pmu;
diff --git a/include/kvm/arm_pmu.h b/include/kvm/arm_pmu.h
index 67c6452bb6953..9be7905080574 100644
--- a/include/kvm/arm_pmu.h
+++ b/include/kvm/arm_pmu.h
@@ -93,6 +93,8 @@ bool kvm_set_pmuserenr(u64 val);
 void kvm_vcpu_pmu_restore_guest(struct kvm_vcpu *vcpu);
 void kvm_vcpu_pmu_restore_host(struct kvm_vcpu *vcpu);
 void kvm_vcpu_pmu_resync_el0(void);
+bool kvm_pmu_emul_overflow_status(struct kvm_vcpu *vcpu);
+bool kvm_pmu_part_overflow_status(struct kvm_vcpu *vcpu);
 
 #define kvm_vcpu_has_pmu(vcpu)					\
 	(vcpu_has_feature(vcpu, KVM_ARM_VCPU_PMU_V3))
-- 
2.56.1.987.g2ec0ab4260-goog


