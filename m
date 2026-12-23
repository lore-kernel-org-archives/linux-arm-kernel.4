Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E66B606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n6ITtgZP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=qyTbjCgE;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nwQx3Nsl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JHGLNUf2V1mcxgrUosUuZbSrT/4flEtqwF+QrhGT0FU=; b=n6ITtgZPcX+RYbr8wlgCS+sq7i
	I4jS/fPgQwE8szEfA3o4QnxCvwTx7NenccLTg9yhDpKUamG171lqhX4H2G2FCEOmOUbXjMsJfYQ7B
	pGipFOEvzobDG0b0hXiZFT1o6WonL4BfHa5idObbTdo5cX/YgULvFZp6FDHTE5wsMF1e856q52Nrb
	c8ENbVueIrqQO44g1+XXuO38N5WqrTcqpXfho2yo8onfiuaj9QQm7kHAJ9YgqwOzTMzzC2fq2PMeT
	Y3SSGvO1VGN04Fmc0q3J65PC7MN9KM5HbLofSRYSCWBBtnLAykgrV83YQerDNgdKZh8NI39bpialy
	UCqKfzEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCb-0000000CAKx-3YTo;
	Wed, 23 Dec 2026 03:39:45 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5r-0000000C6Tk-1ewb
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:32:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=JHGLNUf2V1mcxgrUosUuZbSrT/4flEtqwF+QrhGT0FU=; b=qyTbjCgEwNP2z28x4PbBq1z2/w
	8iWphBfwT2+k++e7vP4ZYUk83uNWmAtttoZu9ClPU1dIBuwRWguxfs0tFMaBFmlQW1iNRasWywQ5X
	fZn+L6Hrd2axuknFhppf9GbBONSSd3DPDpnIBx43S6wgfWUVCyzgeIoVEAHgdogpkmIw85yn3ubQ1
	nPAMHhh90y5qEMC6/2L8JYHSRLpTJNWMkBRVhWlUoVJ2DZ5fYgLPQCwGL/fBFXIirRzmC+7lVmLVw
	6JTGOu6/ehKFICkl+9kUZUFwuuStgzMBKoPwiEZ57iPM/7s9Ld9Viuf9xiGaToGpTRaDwGHd5zUMp
	u8BUpAmw==;
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5m-0000000Bro6-260t
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:45 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=JHGLNUf2V1mcxgrUosUuZbSrT/4flEtqwF+QrhGT0FU=;
	b=nwQx3NslfnWHqH90MSLzjrnIZIufbviQ1r/+/jQHT4yaAq6eJjxqM8dF+XzucxWspaTJNSJEg
	hm6nXhzgmkH5JC51oropB+oeJHtdsUikkhcIvMOmNp0/bLFHYOItTRqgfLLr2CEnyY+QSzap0O8
	dqh7juJIqW1oohjQluiy7jU=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZs0jQyzKmSx;
	Wed, 23 Dec 2026 11:31:01 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 041484058F;
	Wed, 23 Dec 2026 11:32:39 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:36 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 71/86] KVM: arm64: pvm: Deliver guest SVCs in the vCPU run loop
Date: Wed, 23 Dec 2026 11:29:19 +0800
Message-ID: <20261223032939.2588-72-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_033243_503427_0C5D69D7 
X-CRM114-Status: GOOD (  21.64  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On an SVC, ELR_EL1 already points past the instruction (Arm ARM,
R_DKWPP and R_DQXFW). Queuing the exception in fixup_guest_exit()
would resume the guest there and skip the system call. Only the outer
host path calls __kvm_adjust_pc() to deliver pending exceptions.

For PVM guests, deliver the SVC in the run loop. The vCPU's saved PC
is stale, so copy the return address from ELR_EL1. Save it with the
synchronized guest PSTATE and syndrome in the virtual EL1 registers.

Use the common AArch64 helpers to select the vector and entry PSTATE.
Write the handler PC and PSTATE to both the vCPU context and the
hardware return registers so the next ERET enters the guest handler.

An SVC from userspace switches the guest to EL1 while it still runs at
physical EL0. Adjust FP/SIMD access for the new mode. Refresh E0PD on
each entry so the guest kernel can reach its mappings. Recompute SA0,
UCI and DZE on entry as well, leaving the common SCTLR_EL1 setup
outside the loop.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/include/hyp/switch.h | 57 +++++++++++++++++++++++++
 arch/arm64/kvm/hyp/vhe/switch.c         | 49 +++++++++++++++------
 2 files changed, 92 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index d6983ce60a79..e97bb2396751 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -1223,6 +1223,29 @@ static bool kvm_pvm_try_fast_sysreg(struct kvm_vcpu *vcpu, u32 insn)
 	return true;
 }
 
+/* A fast return changes only the EL0 FP/SIMD enable in CPACR_EL1. */
+static inline void kvm_pvm_sync_fpen(struct kvm_vcpu *vcpu)
+{
+	sysreg_clear_set(cpacr_el1, CPACR_EL1_FPEN_EL0EN,
+			 pvm_vcpu_fp_enabled(vcpu) ? CPACR_EL1_FPEN_EL0EN : 0);
+}
+
+/*
+ * The fixup loop resumes the guest without restoring its system registers.
+ * Update the live return state as well as the virtual PC and PSTATE, then
+ * adjust FP/SIMD access for the new virtual mode.
+ */
+static inline void kvm_pvm_hyp_set_pc_pstate(struct kvm_vcpu *vcpu,
+					     u64 pc, u64 pstate)
+{
+	*vcpu_pc(vcpu) = pc;
+	*vcpu_cpsr(vcpu) = pstate;
+
+	write_sysreg_el2(pc, SYS_ELR);
+	kvm_write_guest_pstate(pstate);
+	kvm_pvm_sync_fpen(vcpu);
+}
+
 static inline bool kvm_hyp_handle_unknown(struct kvm_vcpu *vcpu,
 					  u64 *exit_code)
 {
@@ -1255,4 +1278,38 @@ static inline bool kvm_hyp_handle_unknown(struct kvm_vcpu *vcpu,
 	return false;
 }
 
+/*
+ * An SVC from a PVM guest, typically from its userspace, is the inverse of the
+ * emulated ERET: it moves the guest to virtual EL1 and delivers a synchronous
+ * exception to the guest kernel.  Together with ERET it accounts for most
+ * guest exits under load, so deliver it in the hypervisor as well.
+ *
+ * Deliver the exception here because __kvm_adjust_pc() runs outside the
+ * fixup_guest_exit() loop. Use the hardware return address, which already
+ * points past the SVC, because the vCPU context PC has not been updated.
+ * synchronize_vcpu_pstate() has already saved the trapped PSTATE.
+ */
+static inline bool kvm_hyp_handle_svc(struct kvm_vcpu *vcpu, u64 *exit_code)
+{
+	struct kvm_cpu_context *ctxt = &vcpu->arch.ctxt;
+	u64 old, mode;
+
+	if (!is_pvm_mode())
+		return false;
+
+	old = *vcpu_cpsr(vcpu);
+	mode = old & (PSR_MODE_MASK | PSR_MODE32_BIT);
+
+	ctxt_sys_reg(ctxt, ELR_EL1) = read_sysreg_el2(SYS_ELR);
+	ctxt_sys_reg(ctxt, SPSR_EL1) = old;
+	ctxt_sys_reg(ctxt, ESR_EL1) = kvm_vcpu_get_esr(vcpu);
+
+	kvm_pvm_hyp_set_pc_pstate(vcpu,
+		ctxt_sys_reg(ctxt, VBAR_EL1) + except_type_sync +
+		kvm_exception64_offset(mode, PSR_MODE_EL1h),
+		kvm_exception64_pstate(vcpu, old, ctxt_sys_reg(ctxt, SCTLR_EL1),
+				       PSR_MODE_EL1h));
+	return true;
+}
+
 #endif /* __ARM64_KVM_HYP_SWITCH_H__ */
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index b706d93c2c27..bfbe82360ed4 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -681,6 +681,7 @@ static bool kvm_hyp_handle_impdef(struct kvm_vcpu *vcpu, u64 *exit_code)
 static const exit_handler_fn hyp_exit_handlers[] = {
 	[0 ... ESR_ELx_EC_MAX]		= NULL,
 	[ESR_ELx_EC_UNKNOWN]		= kvm_hyp_handle_unknown,
+	[ESR_ELx_EC_SVC64]		= kvm_hyp_handle_svc,
 	[ESR_ELx_EC_PC_ALIGN]		= kvm_hyp_handle_pc_align,
 	[ESR_ELx_EC_CP15_32]		= kvm_hyp_handle_cp15_32,
 	[ESR_ELx_EC_SYS64]		= kvm_hyp_handle_sysreg_vhe,
@@ -784,35 +785,53 @@ static __always_inline void __pvm_load_stage1(struct kvm_vcpu *vcpu,
 	isb();
 }
 
-/*
- * Both guest modes run at EL0, so use SA0 to enforce the SP alignment
- * check for the current virtual EL without changing the host's SA.
- */
-static __always_inline void __pvm_load_sctlr(struct kvm_vcpu *vcpu,
-					     struct kvm_cpu_context *host_ctxt)
+static u64 __pvm_prepare_sctlr(struct kvm_vcpu *vcpu,
+			       struct kvm_cpu_context *host_ctxt)
 {
 	u64 host = ctxt_sys_reg(host_ctxt, SCTLR_EL1);
 	u64 guest = ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1);
-	u64 mask = SCTLR_EL1_SA0 | SCTLR_EL1_UCI | SCTLR_EL1_DZE;
 	u64 sctlr;
 
 	if (!kvm_has_feat(vcpu->kvm, ID_AA64MMFR2_EL1, AT, IMP))
 		guest &= ~SCTLR_EL1_nAA;
 
 	sctlr = (host & ~PVM_SCTLR_GUEST_MASK) | (guest & PVM_SCTLR_GUEST_MASK);
-	sctlr = (sctlr | PVM_SCTLR_SET) & ~PVM_SCTLR_CLEAR;
+	return (sctlr | PVM_SCTLR_SET) & ~PVM_SCTLR_CLEAR;
+}
+
+/*
+ * Hyp fixups can change the virtual EL without leaving the run loop.
+ * Both guest modes run at EL0, so use SA0 to enforce the SP alignment
+ * check for the current virtual EL without changing the host's SA.
+ * E0PD only affects EL0 accesses and needs no TLB maintenance. The
+ * guest-entry ERET synchronizes the update.
+ */
+static __always_inline void __pvm_load_el0_controls(struct kvm_vcpu *vcpu,
+						    u64 sctlr)
+{
+	u64 guest_tcr = kvm_pvm_vcpu_mmu_enabled(vcpu) ?
+		ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1) : 0;
+	u64 tcr = read_sysreg_el2(SYS_TCR);
+	u64 val = tcr & ~(TCR_E0PD0 | TCR_E0PD1);
+	u64 guest_sctlr = ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1);
+	u64 mask = SCTLR_EL1_SA0 | SCTLR_EL1_UCI | SCTLR_EL1_DZE;
 
 	sctlr &= ~mask;
 	if (vcpu_mode_priv(vcpu)) {
-		if (guest & SCTLR_ELx_SA)
+		if (guest_sctlr & SCTLR_ELx_SA)
 			sctlr |= SCTLR_EL1_SA0;
 
 		/* Allow guest EL1 to maintain caches by VA and issue DC ZVA. */
 		sctlr |= SCTLR_EL1_UCI | SCTLR_EL1_DZE;
 	} else {
-		sctlr |= guest & mask;
+		sctlr |= guest_sctlr & mask;
+		val |= guest_tcr & TCR_E0PD0;
+		val |= TCR_E0PD1;
 	}
 
+	if (val != tcr)
+		write_sysreg_el2(val, SYS_TCR);
+
 	write_sysreg_el2(sctlr, SYS_SCTLR);
 	isb();
 }
@@ -880,7 +899,7 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 {
 	struct kvm_cpu_context *host_ctxt;
 	struct kvm_cpu_context *guest_ctxt;
-	u64 exit_code;
+	u64 exit_code, run_sctlr = 0;
 
 	host_ctxt = host_data_ptr(host_ctxt);
 	guest_ctxt = &vcpu->arch.ctxt;
@@ -908,15 +927,17 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 		/* A pending exception may have changed the virtual mode. */
 		__pvm_load_cpacr(vcpu, ctxt_sys_reg(host_ctxt, CPACR_EL1));
 		__pvm_load_stage1(vcpu, host_ctxt);
-		__pvm_load_sctlr(vcpu, host_ctxt);
+		run_sctlr = __pvm_prepare_sctlr(vcpu, host_ctxt);
 	}
 
 	do {
 		/* Jump in the fire! */
-		if (is_pvm_mode())
+		if (is_pvm_mode()) {
+			__pvm_load_el0_controls(vcpu, run_sctlr);
 			exit_code = __pvm_guest_enter(vcpu);
-		else
+		} else {
 			exit_code = __guest_enter(vcpu);
+		}
 
 		/* And we're baaack! */
 	} while (fixup_guest_exit(vcpu, &exit_code));

