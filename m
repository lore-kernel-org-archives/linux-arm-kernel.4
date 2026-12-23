Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9082F606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dRSK9K+O;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=sJDEPsuH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3L1rnFJN0YJCmamkN0GRQ6xUmqjL1LTVbf2dX44c+Xo=; b=dRSK9K+O1NVF78YwaUjTJ37Pwl
	/F6HkSBrdeYEFxiZnlXwBn3XAmuhEebaIjPfi2/c+oo8ZnTzAd7CovLbAtZKdcC9uvwPweRI1JjxS
	3Gd0tmpIqW0xfJSpitz1x1L1fOU+6847gj22YB+n9LInohRjBEWqyph4SAVMJhMem7N60/j5s/tCt
	JFZf42zRlOlf3n1n4f5GTrNvrLQ5ziMyxMei36Z06iQYHPT7l8Zt9LOWnaXpQwb4IXKSnkFdFMvOd
	t89KBP5TCz9rJUZ/AlceWiAT4LCoZaom4p9bWdHbKG/YwcTQH4IzCDyYPnWjTt1LiZEvvTTLRdnmj
	+svL6t8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD3z-0000000C4ox-2ZM8;
	Wed, 23 Dec 2026 03:30:51 +0000
Received: from [113.46.200.216] (helo=canpmsgout01.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD3Z-0000000C4aE-2tYv
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:30:27 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=3L1rnFJN0YJCmamkN0GRQ6xUmqjL1LTVbf2dX44c+Xo=;
	b=sJDEPsuHTbB5S0V+jmxuRGcoP/HcC1JkhTNqBp7ynFtaHpJ8A2osnfYdO3EPn4X0sWhxcG2kH
	EYY6iga9d0HdonP1Vg6zJx/DUimtJN3yRrzEIHTKd/hEYJ88TMZvzPjxwdLfcQkU27hG+SUO8l1
	JsTtclH93vHdQ2STRzBxV9Y=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jvHX9574Hz1T4h9;
	Wed, 23 Dec 2026 11:28:41 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 3D0A64057F;
	Wed, 23 Dec 2026 11:30:11 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:09 +0800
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
Subject: [RFC PATCH 03/86] KVM: arm64: pvm: Add guest context-switch assembly for EL1 hosts
Date: Wed, 23 Dec 2026 11:28:11 +0800
Message-ID: <20261223032939.2588-4-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193026_098237_DE710A0B 
X-CRM114-Status: GOOD (  16.01  )
X-Spam-Score: -3.6 (---)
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

Add __pvm_guest_enter() as the EL1 counterpart to __guest_enter().
Save the host's callee-saved registers and SP_EL0, load the guest
registers and enter EL0 with ERET.

On a normal exit, save x2 and x3 before using them to recover the
guest's x0 and x1 from the vector's stack frame. The panic path
restores the host registers directly because the vector has already
unwound that frame.

An SError can arrive while KVM is saving the guest registers. On CPUs
with RAS, check DISR_EL1 for an SError deferred by the vector's ESB
(Arm ARM, R_NPPGJ).

Without RAS, save ELR_EL1, ESR_EL1 and SPSR_EL1 before unmasking
SError. An SError taken at EL1 overwrites all three (Arm ARM,
R_DQXFW). Restore them in the fixup and return the original exit
reason with the SError flag set.

Keep kprobes out of the switch and hyp_panic() while the host
registers are only partially restored. Annotate each inner label as
kallsyms ends the preceding symbol there.

Signed-off-by: Yuyi Hu <huyuyi1@huawei.com>
Signed-off-by: Qinxiong Yang <yangqinxiong@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_hyp.h |   1 +
 arch/arm64/kvm/hyp/pvm-switch.S  | 138 +++++++++++++++++++++++++++++++
 arch/arm64/kvm/hyp/vhe/Makefile  |   2 +
 arch/arm64/kvm/hyp/vhe/switch.c  |   1 +
 4 files changed, 142 insertions(+)
 create mode 100644 arch/arm64/kvm/hyp/pvm-switch.S

diff --git a/arch/arm64/include/asm/kvm_hyp.h b/arch/arm64/include/asm/kvm_hyp.h
index b0e42be3d9ee..39298239c78a 100644
--- a/arch/arm64/include/asm/kvm_hyp.h
+++ b/arch/arm64/include/asm/kvm_hyp.h
@@ -126,6 +126,7 @@ void __debug_restore_host_buffers_nvhe(struct kvm_vcpu *vcpu);
 #endif
 
 u64 __guest_enter(struct kvm_vcpu *vcpu);
+u64 __pvm_guest_enter(struct kvm_vcpu *vcpu);
 
 bool kvm_host_psci_handler(struct kvm_cpu_context *host_ctxt, u32 func_id);
 
diff --git a/arch/arm64/kvm/hyp/pvm-switch.S b/arch/arm64/kvm/hyp/pvm-switch.S
new file mode 100644
index 000000000000..2ddcc17f3310
--- /dev/null
+++ b/arch/arm64/kvm/hyp/pvm-switch.S
@@ -0,0 +1,138 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * PVM guest context switching at physical EL1.
+ *
+ * Copyright (C) 2015 - ARM Ltd
+ * Based on entry.S by Marc Zyngier <marc.zyngier@arm.com>.
+ */
+
+#include <linux/linkage.h>
+
+#include <asm/alternative.h>
+#include <asm/assembler.h>
+#include <asm/kvm.h>
+#include <asm/kvm_arm.h>
+#include <asm/kvm_asm.h>
+#include <asm/ptrace.h>
+
+	.text
+
+/* x0: vcpu, x1-x17: scratch, x29: guest context. */
+SYM_FUNC_START(__pvm_guest_enter)
+	adr_this_cpu x1, kvm_hyp_ctxt, x2
+	save_callee_saved_regs x1
+	save_sp_el0	x1, x2
+
+	/* Defer entry if an asynchronous exception is already pending. */
+alternative_if ARM64_HAS_RAS_EXTN
+	dsb	nshst
+	isb
+alternative_else_nop_endif
+	mrs	x1, isr_el1
+	cbz	x1, 1f
+	isb
+	mov	x0, #ARM_EXCEPTION_IRQ
+	ret
+1:
+	set_loaded_vcpu x0, x1, x2
+	add	x29, x0, #VCPU_CONTEXT
+
+	restore_sp_el0 x29, x0
+	ldp	x0, x1,   [x29, #CPU_XREG_OFFSET(0)]
+	ldp	x2, x3,   [x29, #CPU_XREG_OFFSET(2)]
+	ldp	x4, x5,   [x29, #CPU_XREG_OFFSET(4)]
+	ldp	x6, x7,   [x29, #CPU_XREG_OFFSET(6)]
+	ldp	x8, x9,   [x29, #CPU_XREG_OFFSET(8)]
+	ldp	x10, x11, [x29, #CPU_XREG_OFFSET(10)]
+	ldp	x12, x13, [x29, #CPU_XREG_OFFSET(12)]
+	ldp	x14, x15, [x29, #CPU_XREG_OFFSET(14)]
+	ldp	x16, x17, [x29, #CPU_XREG_OFFSET(16)]
+	restore_callee_saved_regs x29
+
+	/* Do not touch any register after restoring the guest state. */
+	eret
+	sb
+
+SYM_INNER_LABEL(__pvm_guest_exit_panic, SYM_L_GLOBAL)
+	/*
+	 * The vector has already unwound its frame. The normal guest exit
+	 * expects x0/x1 on the stack, so restore the host registers here.
+	 */
+	get_loaded_vcpu x0, x1
+	cbz	x0, 1f
+	ALTERNATIVE(nop, SET_PSTATE_PAN(1), ARM64_HAS_PAN)
+	restore_sp_el0 x1, x2
+	restore_callee_saved_regs x1
+	set_loaded_vcpu xzr, x1, x2
+1:	b	hyp_panic
+
+SYM_INNER_LABEL(__pvm_guest_exit, SYM_L_GLOBAL)
+	/* x0: exit code, x1: vcpu; guest x0-x1 are on the host stack. */
+	add	x1, x1, #VCPU_CONTEXT
+	ALTERNATIVE(nop, SET_PSTATE_PAN(1), ARM64_HAS_PAN)
+	stp	x2, x3,   [x1, #CPU_XREG_OFFSET(2)]
+	ldp	x2, x3, [sp], #16
+	stp	x2, x3,   [x1, #CPU_XREG_OFFSET(0)]
+	stp	x4, x5,   [x1, #CPU_XREG_OFFSET(4)]
+	stp	x6, x7,   [x1, #CPU_XREG_OFFSET(6)]
+	stp	x8, x9,   [x1, #CPU_XREG_OFFSET(8)]
+	stp	x10, x11, [x1, #CPU_XREG_OFFSET(10)]
+	stp	x12, x13, [x1, #CPU_XREG_OFFSET(12)]
+	stp	x14, x15, [x1, #CPU_XREG_OFFSET(14)]
+	stp	x16, x17, [x1, #CPU_XREG_OFFSET(16)]
+	save_callee_saved_regs x1
+
+	save_sp_el0	x1, x2
+	adr_this_cpu x2, kvm_hyp_ctxt, x3
+	restore_sp_el0 x2, x3
+	restore_callee_saved_regs x2
+	set_loaded_vcpu xzr, x2, x3
+
+alternative_if ARM64_HAS_RAS_EXTN
+	/* The vector ESB consumed any pending guest SError. */
+	mrs_s	x2, SYS_DISR_EL1
+	str	x2, [x1, #(VCPU_FAULT_DISR - VCPU_CONTEXT)]
+	cbz	x2, 1f
+	msr_s	SYS_DISR_EL1, xzr
+	orr	x0, x0, #(1 << ARM_EXIT_WITH_SERROR_BIT)
+1:	ret
+alternative_else
+	dsb	sy
+	isb
+	mrs	x2, isr_el1
+	tbnz	x2, #ISR_EL1_A_SHIFT, 2f
+	ret
+	nop
+2:
+alternative_endif
+	/*
+	 * PVM takes guest exits at EL1. A pending SError is taken at the
+	 * same EL and overwrites ELR_EL1, ESR_EL1 and SPSR_EL1. Save the
+	 * original exit state before unmasking SError.
+	 */
+	mrs	x2, elr_el1
+	mrs	x3, esr_el1
+	mrs	x4, spsr_el1
+	mov	x5, x0
+	msr	daifclr, #4
+.Lpvm_abort_guest_exit_start:
+	isb
+.Lpvm_abort_guest_exit_end:
+	msr	daifset, #4
+	ret
+
+	_kvm_extable	.Lpvm_abort_guest_exit_start, 9997f
+	_kvm_extable	.Lpvm_abort_guest_exit_end, 9997f
+9997:
+	msr	daifset, #4
+	mov	x0, #(1 << ARM_EXIT_WITH_SERROR_BIT)
+	/* Return the original exit to KVM with the SError flag set. */
+	msr	elr_el1, x2
+	msr	esr_el1, x3
+	msr	spsr_el1, x4
+	orr	x0, x0, x5
+	ret
+SYM_FUNC_END(__pvm_guest_enter)
+NOKPROBE(__pvm_guest_enter)
+NOKPROBE(__pvm_guest_exit_panic)
+NOKPROBE(__pvm_guest_exit)
diff --git a/arch/arm64/kvm/hyp/vhe/Makefile b/arch/arm64/kvm/hyp/vhe/Makefile
index d6b3475145c0..0c2790eb12c3 100644
--- a/arch/arm64/kvm/hyp/vhe/Makefile
+++ b/arch/arm64/kvm/hyp/vhe/Makefile
@@ -11,3 +11,5 @@ CFLAGS_switch.o += -Wno-override-init
 obj-y := timer-sr.o sysreg-sr.o debug-sr.o switch.o tlb.o
 obj-y += ../vgic-v3-sr.o ../aarch32.o ../vgic-v2-cpuif-proxy.o ../entry.o \
 	 ../hyp-entry.o ../exception.o ../vgic-v5-sr.o
+
+obj-y += ../pvm-switch.o
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 3f2390a13173..9758c97c4bd2 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -719,6 +719,7 @@ void __noreturn hyp_panic(void)
 
 	__hyp_call_panic(spsr, elr, par);
 }
+NOKPROBE_SYMBOL(hyp_panic);
 
 asmlinkage void kvm_unexpected_el2_exception(void)
 {

