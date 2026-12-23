Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49967606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fpRPYbjI;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=FQiymMzh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4Nuk5GiiCH4RwCSGAciJCly2TR3djpufHZXKJzi/kd8=; b=fpRPYbjI5pwuPw17tNH5jMxqtv
	ANDP1ptVsCu1+MzXj5f9CbI+lRsi6IQovXYQ6eSAQgMcBbv3wYf2O1deP9WLfWlrbOzGwg3XKSCuE
	Cf1QsSSHmkrTWeTnALd3IWY8QaE+pyC35d0WF7GHYDh1FBnWlUP5hAVmxLlNxCCPyIcaOuxCi5Vgj
	wlmTadcnt5VnR/XqcN4UuYlwxZsFafauP2YbyOKt00ESI+fPHlCZMgqYJLIbVvdqOEuTICuKj6v8V
	clNW/hRMxmh93jh2yrHSTd/aUOsAjJabaSKOLW1mj0ixHuQSQkhXc1bsTLg7ZwIz8mFuwlkpniWQc
	8D9YE5qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCh-0000000CASD-3WLa;
	Wed, 23 Dec 2026 03:39:51 +0000
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD43-0000000C4sp-0yAK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:30:58 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=4Nuk5GiiCH4RwCSGAciJCly2TR3djpufHZXKJzi/kd8=;
	b=FQiymMzhUeML02WspnU1TEggJHIBO4Zs2B+vGDbVGSaY0E/u1eYX6ktB2KctV95+90tDuXtKl
	HfgOPf2Yoi50KtepYd64xNb7qhHNjdgy4/lGLaXzTpH27wp2wU6pGZvjDtd4wRmdgvtWywyqB2Z
	Hz3IYsZIBm28+0n7QGfFn3I=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXv0NzNz12LDM;
	Wed, 23 Dec 2026 11:29:19 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id A4E8340561;
	Wed, 23 Dec 2026 11:30:52 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:50 +0800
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
Subject: [RFC PATCH 22/86] KVM: arm64: pvm: Handle system register traps and SYS instructions
Date: Wed, 23 Dec 2026 11:28:30 +0800
Message-ID: <20261223032939.2588-23-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193057_566280_03C324BD 
X-CRM114-Status: GOOD (  18.53  )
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

kvm_handle_sys_reg() expects a SYS64 syndrome. At physical EL0, a
guest kernel MRS, MSR or SYS can trap as UNKNOWN, leaving KVM without
the register encoding.

Reconstruct the SYS64 syndrome from the instruction, including the
direction and Rt (DDI0487M.c D24.2.45). This lets PVM reuse KVM's trap
triage and descriptor lookup.

Some accessors assume EL2 is available. Dispatch only to an explicit
.pvm_access callback in perform_access(). Inject UNDEF if it is
missing or if guest EL0 attempts an access with Op1 other than 3
(DDI0487M.c C5.1.1). Advance the PC only on success.

The decoder can also see a read of a write-only register or a write to
a read-only register. Inject UNDEF directly for both, leaving
bad_trap() to warn about unexpected traps.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/esr.h         |  9 +++++++++
 arch/arm64/include/asm/insn.h        |  1 +
 arch/arm64/include/asm/kvm_emulate.h |  6 ++++++
 arch/arm64/kvm/handle_exit.c         |  4 ++++
 arch/arm64/kvm/pvm/exception.c       | 20 ++++++++++++++++++++
 arch/arm64/kvm/pvm/pvm.h             |  2 ++
 arch/arm64/kvm/sys_regs.c            | 28 ++++++++++++++++++++++++++++
 arch/arm64/kvm/sys_regs.h            |  5 +++++
 8 files changed, 75 insertions(+)

diff --git a/arch/arm64/include/asm/esr.h b/arch/arm64/include/asm/esr.h
index a584f88dbaf9..cb59698bc04f 100644
--- a/arch/arm64/include/asm/esr.h
+++ b/arch/arm64/include/asm/esr.h
@@ -242,6 +242,15 @@
 					 ((crn) << ESR_ELx_SYS64_ISS_CRN_SHIFT) | \
 					 ((crm) << ESR_ELx_SYS64_ISS_CRM_SHIFT))
 
+#ifndef __ASSEMBLY__
+static inline u64 sysreg_to_esr_sys64_iss(u32 reg)
+{
+	return ESR_ELx_SYS64_ISS_SYS_VAL(sys_reg_Op0(reg), sys_reg_Op1(reg),
+					 sys_reg_Op2(reg), sys_reg_CRn(reg),
+					 sys_reg_CRm(reg));
+}
+#endif
+
 #define ESR_ELx_SYS64_ISS_SYS_OP_MASK	(ESR_ELx_SYS64_ISS_SYS_MASK | \
 					 ESR_ELx_SYS64_ISS_DIR_MASK)
 #define ESR_ELx_SYS64_ISS_RT(esr) \
diff --git a/arch/arm64/include/asm/insn.h b/arch/arm64/include/asm/insn.h
index 1ce75a442638..1bfcf0edb939 100644
--- a/arch/arm64/include/asm/insn.h
+++ b/arch/arm64/include/asm/insn.h
@@ -443,6 +443,7 @@ __AARCH64_INSN_FUNCS(eret_auth,	0xFFFFFBFF, 0xD69F0BFF)
 __AARCH64_INSN_FUNCS(mrs,	0xFFF00000, 0xD5300000)
 __AARCH64_INSN_FUNCS(msr_imm,	0xFFF8F01F, 0xD500401F)
 __AARCH64_INSN_FUNCS(msr_reg,	0xFFF00000, 0xD5100000)
+__AARCH64_INSN_FUNCS(sys,	0xFFF80000, 0xD5080000)
 __AARCH64_INSN_FUNCS(dmb,	0xFFFFF0FF, 0xD50330BF)
 __AARCH64_INSN_FUNCS(dsb_base,	0xFFFFF0FF, 0xD503309F)
 __AARCH64_INSN_FUNCS(dsb_nxs,	0xFFFFF3FF, 0xD503323F)
diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index c1c83bcfb8b1..ded6bd7ce40b 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -443,6 +443,12 @@ static inline bool vcpu_mode_priv(const struct kvm_vcpu *vcpu)
 	return mode != PSR_MODE_EL0t;
 }
 
+/* Both guest modes run at physical EL0. Use the virtual PSTATE. */
+static __always_inline bool pvm_vcpu_in_user_ctxt(const struct kvm_vcpu *vcpu)
+{
+	return is_pvm_mode() && !vcpu_mode_priv(vcpu);
+}
+
 /* Resolve the guest's FP/SIMD permission for its current virtual EL. */
 static __always_inline bool pvm_vcpu_fp_enabled(const struct kvm_vcpu *vcpu)
 {
diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index 6b8635140440..6a61a76e73fd 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -273,6 +273,10 @@ static int kvm_handle_unknown(struct kvm_vcpu *vcpu)
 		return 1;
 	}
 
+	if (aarch64_insn_is_mrs(insn) || aarch64_insn_is_msr_reg(insn) ||
+	    aarch64_insn_is_msr_imm(insn) || aarch64_insn_is_sys(insn))
+		return kvm_pvm_emulate_sysreg(vcpu, insn);
+
 	return kvm_handle_unknown_ec(vcpu);
 }
 
diff --git a/arch/arm64/kvm/pvm/exception.c b/arch/arm64/kvm/pvm/exception.c
index 08c90ff126de..1065d195b38a 100644
--- a/arch/arm64/kvm/pvm/exception.c
+++ b/arch/arm64/kvm/pvm/exception.c
@@ -7,10 +7,30 @@
 #include <linux/kvm_host.h>
 
 #include <asm/kvm_asm.h>
+#include <asm/insn.h>
 #include <asm/kvm_emulate.h>
 
 #include <pvm/pvm.h>
 
+/* The caller classifies MRS/MSR/SYS; supply the missing SYS64 syndrome. */
+int kvm_pvm_emulate_sysreg(struct kvm_vcpu *vcpu, u32 insn)
+{
+	u32 sysreg, rt;
+	u64 esr;
+
+	sysreg = (u32)aarch64_insn_decode_immediate(AARCH64_INSN_IMM_16,
+						    insn) << 5;
+	rt = aarch64_insn_decode_register(AARCH64_INSN_REGTYPE_RT, insn);
+	esr = ESR_ELx_IL | (ESR_ELx_EC_SYS64 << ESR_ELx_EC_SHIFT) |
+	      sysreg_to_esr_sys64_iss(sysreg) |
+	      (rt << ESR_ELx_SYS64_ISS_RT_SHIFT) |
+	      (aarch64_insn_is_mrs(insn) ? ESR_ELx_SYS64_ISS_DIR_READ :
+					ESR_ELx_SYS64_ISS_DIR_WRITE);
+	vcpu->arch.fault.esr_el2 = esr;
+
+	return kvm_handle_sys_reg(vcpu);
+}
+
 void kvm_pvm_emulate_eret(struct kvm_vcpu *vcpu)
 {
 	u64 spsr = ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
diff --git a/arch/arm64/kvm/pvm/pvm.h b/arch/arm64/kvm/pvm/pvm.h
index 6067c3416b8e..2a38df3343dc 100644
--- a/arch/arm64/kvm/pvm/pvm.h
+++ b/arch/arm64/kvm/pvm/pvm.h
@@ -8,6 +8,8 @@
 
 #include <linux/kvm_host.h>
 
+int kvm_pvm_emulate_sysreg(struct kvm_vcpu *vcpu, u32 insn);
+
 void kvm_pvm_emulate_eret(struct kvm_vcpu *vcpu);
 void kvm_pvm_inject_serror(struct kvm_vcpu *vcpu);
 
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index c7d91138a6d4..35ab7bf4a9c9 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -70,6 +70,9 @@ static bool read_from_write_only(struct kvm_vcpu *vcpu,
 				 struct sys_reg_params *params,
 				 const struct sys_reg_desc *r)
 {
+	if (is_pvm_mode())
+		return undef_access(vcpu, params, r);
+
 	return bad_trap(vcpu, params, r,
 			"sys_reg read to write-only register");
 }
@@ -78,6 +81,9 @@ static bool write_to_read_only(struct kvm_vcpu *vcpu,
 			       struct sys_reg_params *params,
 			       const struct sys_reg_desc *r)
 {
+	if (is_pvm_mode())
+		return undef_access(vcpu, params, r);
+
 	return bad_trap(vcpu, params, r,
 			"sys_reg write to read-only register");
 }
@@ -4871,6 +4877,28 @@ static void perform_access(struct kvm_vcpu *vcpu,
 		return;
 	}
 
+	/*
+	 * Only system registers with Op1 == 3 are architecturally accessible
+	 * from EL0.  Refuse any other access from a PVM guest's userspace, as
+	 * the hardware would, rather than emulate it with kernel privilege.
+	 */
+	if (pvm_vcpu_in_user_ctxt(vcpu) && params->Op1 != 3) {
+		kvm_inject_undefined(vcpu);
+		return;
+	}
+
+	if (is_pvm_mode()) {
+		if (!r->pvm_access) {
+			print_sys_reg_msg(params, "%s", "Unsupported PVM sys_reg access");
+			kvm_inject_undefined(vcpu);
+			return;
+		}
+
+		if (likely(r->pvm_access(vcpu, params, r)))
+			kvm_incr_pc(vcpu);
+		return;
+	}
+
 	/*
 	 * Not having an accessor means that we have configured a trap
 	 * that we don't know how to handle. This certainly qualifies
diff --git a/arch/arm64/kvm/sys_regs.h b/arch/arm64/kvm/sys_regs.h
index a3cccad2766f..532b5e12e2ae 100644
--- a/arch/arm64/kvm/sys_regs.h
+++ b/arch/arm64/kvm/sys_regs.h
@@ -102,6 +102,11 @@ struct sys_reg_desc {
 	/* Return mask of REG_* runtime visibility overrides */
 	unsigned int (*visibility)(const struct kvm_vcpu *vcpu,
 				   const struct sys_reg_desc *rd);
+
+	/* PVM-specific trapped access, if non-NULL. */
+	bool (*pvm_access)(struct kvm_vcpu *vcpu,
+			   struct sys_reg_params *params,
+			   const struct sys_reg_desc *r);
 };
 
 #define REG_HIDDEN		(1 << 0) /* hidden from userspace and guest */

