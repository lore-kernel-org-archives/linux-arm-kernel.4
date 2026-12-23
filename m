Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20614606A693
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bkJgCB6E;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=PEescwPw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6mUbhdXUH24FXL5Kf2QcQP9FEIvhHubimM3z5IhjEM4=; b=bkJgCB6E4AZQ+HrxNR7vNzy3lW
	JSCUOXL40d1pZ7YWo8quWPRLfM1swpaLsFhDsy6o8HnVdOcYyQpCJbO7441ESOM3jr+gTWR3067SY
	SgWy54l9n75tgIxSLZ2IHdqXiqMijtRMEkIEandzMojqsh+LIQ3LP9Xoqt0neE+19Uv8I5G5afVoP
	n8ny+ndSxru/kfRhOUHZ91mulEaoFPaXKQYKVwKkwgUtKI60xFztZboJE0ksMjrcITZN9Qe5RtW/M
	zg62SbMrA5rp7wM5RX1qKgl+uVwvwpLIlhfeLgQf9oaodFt1WnK2gh4yD2K4WPhQ1XZUTXcprKfre
	eVWHo12g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6l-0000000C6fd-1elR;
	Wed, 23 Dec 2026 03:33:43 +0000
Received: from canpmsgout10.his.huawei.com ([113.46.200.225])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD49-0000000C55Y-0Zx6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:03 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=6mUbhdXUH24FXL5Kf2QcQP9FEIvhHubimM3z5IhjEM4=;
	b=PEescwPwRT3R4VvFUQmGcThzFhKFo0owURLwLuzuVQc4sEX8H2ri5w86kklkLeqVFxMebL1va
	9v3SKpfrn6fQL1CZGJ5/r6AxQysGiyYNVKhm9czEOu2HU2PM4PxpO7YwIeUY2w62OXF+rXXtOfH
	iniHxqjG4LMLe3+WKWh7RFc=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXy4vS4z1K99M;
	Wed, 23 Dec 2026 11:29:22 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 2F33D40586;
	Wed, 23 Dec 2026 11:30:59 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:56 +0800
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
Subject: [RFC PATCH 25/86] KVM: arm64: pvm: Virtualize guest DAIF accesses
Date: Wed, 23 Dec 2026 11:28:33 +0800
Message-ID: <20261223032939.2588-26-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193102_145755_59E3C193 
X-CRM114-Status: GOOD (  17.54  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Masking IRQs in the guest must leave the host free to preempt the
vCPU. PVM traps DAIF accesses in both guest modes by clearing
SCTLR_EL1.UMA in hardware.

If the guest's UMA is clear, a DAIF access from guest EL0 traps
with EC=0x18 for both register and immediate forms (DDI0487M.c
C5.2.3 and J1.2.3.370). Reflect the SYS64 exception to guest EL1 at
the trapping PC.

Otherwise, emulate MRS and MSR DAIF, DAIFSet and DAIFClr in hyp using
the virtual PSTATE. Advance the PC before checking for interrupts.

If a write unmasks a pending SError or a potentially deliverable IRQ,
return to the host before the next guest instruction. For IRQs, hyp
only checks whether the VGIC active and pending list is empty. An
active or masked IRQ can cause an extra exit.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_emulate.h    | 34 +++++++++++++++
 arch/arm64/include/asm/sysreg.h         |  3 ++
 arch/arm64/kvm/hyp/include/hyp/switch.h | 56 +++++++++++++++++++++++++
 arch/arm64/kvm/sys_regs.c               |  6 +++
 4 files changed, 99 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 549b035b9c78..0db168a0fef9 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -171,6 +171,20 @@ static __always_inline __u32 *vcpu_fpcr(struct kvm_vcpu *vcpu)
 	return &vcpu->arch.ctxt.fp_regs.fpcr;
 }
 
+/*
+ * Whether the guest may have an interrupt to take, for the hypervisor, which
+ * does not query the vGIC itself.  Every pending and enabled interrupt is
+ * queued on the AP list, so an empty list rules one out.  The list may also
+ * hold interrupts the guest cannot take yet, such as active or masked ones;
+ * these only cost an exit to the host, which makes the exact decision.  As in
+ * kvm_vgic_flush_hwstate(), the check is lockless: an interrupt queued after
+ * it kicks the vCPU out of the guest.
+ */
+static __always_inline bool pvm_vcpu_irq_queued(const struct kvm_vcpu *vcpu)
+{
+	return !list_empty(&vcpu->arch.vgic_cpu.ap_list_head);
+}
+
 /*
  * The physical ERET always targets EL0t. Check the virtual return mode
  * before projecting it onto EL0t. EL1t is valid but unsupported by PVM.
@@ -232,6 +246,12 @@ static __always_inline unsigned long pvm_to_phys_pstate(unsigned long virt)
 	return (pvm_sanitize_pstate(virt) & ~PVM_PSTATE_VIRT_MASK) | PSR_MODE_EL0t;
 }
 
+static __always_inline unsigned long pvm_set_daif(unsigned long pstate,
+						  unsigned long daif)
+{
+	return (pstate & ~DAIF_MASK) | (daif & DAIF_MASK);
+}
+
 static __always_inline u64 kvm_read_guest_pstate(struct kvm_vcpu *vcpu)
 {
 	u64 pstate = read_sysreg_el2(SYS_SPSR);
@@ -454,6 +474,20 @@ static __always_inline bool pvm_vcpu_in_user_ctxt(const struct kvm_vcpu *vcpu)
 	return is_pvm_mode() && !vcpu_mode_priv(vcpu);
 }
 
+static __always_inline bool pvm_vcpu_traps_daif(const struct kvm_vcpu *vcpu)
+{
+	return pvm_vcpu_in_user_ctxt(vcpu) &&
+	       !(ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1) & SCTLR_EL1_UMA);
+}
+
+static inline bool pvm_sysreg_is_daif(u32 sysreg)
+{
+	u32 imm = sys_reg_CRm(sysreg);
+
+	return sysreg == SYS_DAIF || sysreg == SYS_DAIFSET(imm) ||
+	       sysreg == SYS_DAIFCLR(imm);
+}
+
 /* Resolve the guest's FP/SIMD permission for its current virtual EL. */
 static __always_inline bool pvm_vcpu_fp_enabled(const struct kvm_vcpu *vcpu)
 {
diff --git a/arch/arm64/include/asm/sysreg.h b/arch/arm64/include/asm/sysreg.h
index 143b65e176b9..a3d3dad33f5a 100644
--- a/arch/arm64/include/asm/sysreg.h
+++ b/arch/arm64/include/asm/sysreg.h
@@ -182,6 +182,9 @@
 
 #define SYS_SPSel_EL0			sys_reg(0, 0, 4, 0, 5)
 #define SYS_SPSel_EL1			sys_reg(0, 0, 4, 1, 5)
+#define SYS_DAIFSET(imm)		sys_reg(0, 3, 4, (imm), 6)
+#define SYS_DAIFCLR(imm)		sys_reg(0, 3, 4, (imm), 7)
+#define SYS_DAIF			sys_reg(3, 3, 4, 2, 1)
 #define SYS_SP_EL0			sys_reg(3, 0, 4, 1, 0)
 #define SYS_SPSel			sys_reg(3, 0, 4, 2, 0)
 #define SYS_CurrentEL			sys_reg(3, 0, 4, 2, 2)
diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index 95056f9bb3d7..2790b87e6e39 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -812,8 +812,64 @@ static bool handle_ampere1_tcr(struct kvm_vcpu *vcpu)
 	return true;
 }
 
+/*
+ * With SCTLR_EL1.UMA clear, DAIF accesses at physical EL0 trap to EL1.
+ * DAIFSet and DAIFClr encode their immediate in CRm. Update the virtual
+ * masks before __kvm_skip_instr() so it preserves them while clearing
+ * DAIF in the physical return state.
+ */
+static bool kvm_hyp_handle_daif(struct kvm_vcpu *vcpu, u64 *exit_code)
+{
+	u64 esr = kvm_vcpu_get_esr(vcpu);
+	u32 sysreg = esr_sys64_to_sysreg(esr);
+	u32 imm = sys_reg_CRm(sysreg);
+	u64 old = *vcpu_cpsr(vcpu);
+	u64 daif;
+
+	/* Let the host reflect traps caused by the guest's SCTLR_EL1.UMA. */
+	if (pvm_vcpu_traps_daif(vcpu))
+		return false;
+
+	if (sysreg == SYS_DAIF) {
+		int rt = kvm_vcpu_sys_get_rt(vcpu);
+
+		if (esr & ESR_ELx_SYS64_ISS_DIR_READ) {
+			vcpu_set_reg(vcpu, rt, old & DAIF_MASK);
+			__kvm_skip_instr(vcpu);
+			return true;
+		}
+		daif = vcpu_get_reg(vcpu, rt);
+	} else if (sysreg == SYS_DAIFSET(imm)) {
+		daif = old | FIELD_PREP(DAIF_MASK, imm);
+	} else if (sysreg == SYS_DAIFCLR(imm)) {
+		daif = old & ~FIELD_PREP(DAIF_MASK, imm);
+	} else {
+		return false;
+	}
+
+	*vcpu_cpsr(vcpu) = pvm_set_daif(old, daif);
+	__kvm_skip_instr(vcpu);
+
+	if (((old & PSR_I_BIT) && !(daif & PSR_I_BIT) &&
+	     pvm_vcpu_irq_queued(vcpu)) ||
+	    ((old & PSR_A_BIT) && !(daif & PSR_A_BIT) &&
+	     (*vcpu_hcr(vcpu) & HCR_EL2_VSE))) {
+		/*
+		 * The write has retired. Return to the host to deliver the
+		 * newly unmasked exception before the next instruction.
+		 */
+		*exit_code = ARM_EXCEPTION_IRQ;
+		return false;
+	}
+
+	return true;
+}
+
 static inline bool kvm_hyp_handle_sysreg(struct kvm_vcpu *vcpu, u64 *exit_code)
 {
+	if (is_pvm_mode() && kvm_hyp_handle_daif(vcpu, exit_code))
+		return true;
+
 	if (cpus_have_final_cap(ARM64_WORKAROUND_CAVIUM_TX2_219_TVM) &&
 	    handle_tx2_tvm(vcpu))
 		return true;
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5b64f3cc0874..aaa8ba000056 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -5538,6 +5538,12 @@ int kvm_handle_sys_reg(struct kvm_vcpu *vcpu)
 
 	trace_kvm_handle_sys_reg(esr);
 
+	if (pvm_vcpu_traps_daif(vcpu) &&
+	    pvm_sysreg_is_daif(esr_sys64_to_sysreg(esr))) {
+		kvm_inject_sync(vcpu, esr);
+		return 1;
+	}
+
 	if (triage_sysreg_trap(vcpu, &sr_idx))
 		return 1;
 

