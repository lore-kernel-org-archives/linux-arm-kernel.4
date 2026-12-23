Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830E8606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e77kX4yI;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=BOMbF0at
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D9FtXLTOR673hvR77DpNbzPiBQt7GixdfvnLoHo68Qw=; b=e77kX4yI5Oxax04+cyUFU08+pz
	plN3Jm75T7PK7a7CEMUEmaz3SqK3ln0Qpm6g9fmyhiaXewB0M+LOe+r1IGgdG+51jSath6seP61Qj
	175GxO7qobj7+3JYormPYWemaB03XkFSWhVaT1dN5gxbaKePzaSZnPR/vUifnj5SO829HdA12n7YB
	NccQYxKyq6AOpjpstYJSt0F8QHL3VEdIfZCAfJ0jpnvo61e4OrKPDnKeGWoJ4szcQVsbZKOqyuRSA
	KOoLhJ2W8hlxHE0i4ejmt6512yBW1XSblU63Upi4thxMDGXP5slnr+9rB3cmmjYHtEVsLn1C6TKy3
	vgomtxhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD3z-0000000C4oV-1VCO;
	Wed, 23 Dec 2026 03:30:51 +0000
Received: from [113.46.200.222] (helo=canpmsgout07.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD3Y-0000000C4aF-0cd0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:30:25 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=D9FtXLTOR673hvR77DpNbzPiBQt7GixdfvnLoHo68Qw=;
	b=BOMbF0atBMW8f8Omn7M9h4raNe91He1T1PdaXct0wZxzwRb2hICW3m+DYBg19/7QOecPD2Ir7
	zhybNKzGs/d23Nf/XAiF7KzzeVlk7mV5HiGBulA9EMUT9Og3wEJMcueSaPI/uIDEZDVb4DOc2S8
	NGCvHyowJSzI8TI0xP5kFQM=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jvHX04qSszLlYC;
	Wed, 23 Dec 2026 11:28:32 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id AC4C94058F;
	Wed, 23 Dec 2026 11:30:15 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:13 +0800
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
Subject: [RFC PATCH 05/86] KVM: arm64: pvm: Use EL1 state for exception recovery and panic
Date: Wed, 23 Dec 2026 11:28:13 +0800
Message-ID: <20261223032939.2588-6-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193024_494514_1B4E5AB4 
X-CRM114-Status: GOOD (  14.50  )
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

From: Qinxiong Yang <yangqinxiong@huawei.com>

On a PVM host, ELR_EL1 holds the exception return address used for
the KVM exception table lookup. Use the hyp register accessors to
read that address and write the fixup address back to ELR_EL1.

Without a fixup, the vector unwinds its frame and executes ERET to reach
the panic path. A legal return makes ELR_EL1 and SPSR_EL1 UNKNOWN (Arm
ARM, R_BWCFK). The same applies to ESR_EL1 and FAR_EL1 on return from
EL1 (DDI0487M.c D24.2.44 and D24.2.47).

Save these registers in the per-CPU hyp context before redirecting the
return. Restore them only on that path, as an invalid vector branches
directly to the panic handler with its exception state still live.

Report the EL1 syndrome and fault address. Omit HPFAR_EL2, which an
EL1 host cannot read.

Mark the new panic entry with NOKPROBE() as it introduces another
symbol boundary in the guest switch.

Signed-off-by: Yuyi Hu <huyuyi1@huawei.com>
Signed-off-by: Qinxiong Yang <yangqinxiong@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kernel/asm-offsets.c         |  4 ++++
 arch/arm64/kvm/hyp/include/hyp/switch.h | 24 +++++++++++++++++++-----
 arch/arm64/kvm/hyp/pvm-switch.S         | 12 ++++++++++++
 arch/arm64/kvm/hyp/vhe/switch.c         |  5 +++++
 4 files changed, 40 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/asm-offsets.c b/arch/arm64/kernel/asm-offsets.c
index 9d603317eeb9..953912b7ac5e 100644
--- a/arch/arm64/kernel/asm-offsets.c
+++ b/arch/arm64/kernel/asm-offsets.c
@@ -126,6 +126,10 @@ int main(void)
   DEFINE(NVHE_INIT_HCR_EL2,	offsetof(struct kvm_nvhe_init_params, hcr_el2));
   DEFINE(NVHE_INIT_VTTBR,	offsetof(struct kvm_nvhe_init_params, vttbr));
   DEFINE(NVHE_INIT_VTCR,	offsetof(struct kvm_nvhe_init_params, vtcr));
+
+	DEFINE(CPU_SPSR_EL2,	offsetof(struct kvm_cpu_context, sys_regs[SPSR_EL2]));
+	DEFINE(CPU_ESR_EL2,	offsetof(struct kvm_cpu_context, sys_regs[ESR_EL2]));
+	DEFINE(CPU_FAR_EL2,	offsetof(struct kvm_cpu_context, sys_regs[FAR_EL2]));
 #endif
 #ifdef CONFIG_CPU_PM
   DEFINE(CPU_CTX_SP,		offsetof(struct cpu_suspend_ctx, sp));
diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index 22c15e7fef0f..4b40c0461b37 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -967,9 +967,10 @@ static inline bool __fixup_guest_exit(struct kvm_vcpu *vcpu, u64 *exit_code,
 static __always_inline void __kvm_unexpected_el2_exception(void)
 {
 	extern char __guest_exit_restore_elr_and_panic[];
+	struct kvm_cpu_context *ctxt;
 	unsigned long addr, fixup;
 	struct kvm_exception_table_entry *entry, *end;
-	unsigned long elr_el2 = read_sysreg(elr_el2);
+	unsigned long elr = read_sysreg_el2(SYS_ELR);
 
 	entry = &__start___kvm_ex_table;
 	end = &__stop___kvm_ex_table;
@@ -978,18 +979,31 @@ static __always_inline void __kvm_unexpected_el2_exception(void)
 		addr = (unsigned long)&entry->insn + entry->insn;
 		fixup = (unsigned long)&entry->fixup + entry->fixup;
 
-		if (addr != elr_el2) {
+		if (addr != elr) {
 			entry++;
 			continue;
 		}
 
-		write_sysreg(fixup, elr_el2);
+		write_sysreg_el2(fixup, SYS_ELR);
 		return;
 	}
 
 	/* Trigger a panic after restoring the hyp context. */
-	this_cpu_ptr(&kvm_hyp_ctxt)->sys_regs[ELR_EL2] = elr_el2;
-	write_sysreg(__guest_exit_restore_elr_and_panic, elr_el2);
+	ctxt = this_cpu_ptr(&kvm_hyp_ctxt);
+	ctxt->sys_regs[ELR_EL2] = elr;
+
+	if (is_pvm_mode()) {
+		extern char __pvm_guest_exit_restore_elr_and_panic[];
+
+		/* ERET to the panic path makes the EL1 exception state UNKNOWN. */
+		ctxt->sys_regs[SPSR_EL2] = read_sysreg_el2(SYS_SPSR);
+		ctxt->sys_regs[ESR_EL2] = read_sysreg_el2(SYS_ESR);
+		ctxt->sys_regs[FAR_EL2] = read_sysreg_el2(SYS_FAR);
+		write_sysreg_el2(__pvm_guest_exit_restore_elr_and_panic, SYS_ELR);
+		return;
+	}
+
+	write_sysreg_el2(__guest_exit_restore_elr_and_panic, SYS_ELR);
 }
 
 #endif /* __ARM64_KVM_HYP_SWITCH_H__ */
diff --git a/arch/arm64/kvm/hyp/pvm-switch.S b/arch/arm64/kvm/hyp/pvm-switch.S
index 2ddcc17f3310..5671b2558ca5 100644
--- a/arch/arm64/kvm/hyp/pvm-switch.S
+++ b/arch/arm64/kvm/hyp/pvm-switch.S
@@ -53,6 +53,17 @@ alternative_else_nop_endif
 	eret
 	sb
 
+SYM_INNER_LABEL(__pvm_guest_exit_restore_elr_and_panic, SYM_L_GLOBAL)
+	adr_this_cpu x0, kvm_hyp_ctxt, x1
+	ldr	x1, [x0, #CPU_ELR_EL2]
+	msr	elr_el1, x1
+	ldr	x1, [x0, #CPU_SPSR_EL2]
+	msr	spsr_el1, x1
+	ldr	x1, [x0, #CPU_ESR_EL2]
+	msr	esr_el1, x1
+	ldr	x1, [x0, #CPU_FAR_EL2]
+	msr	far_el1, x1
+
 SYM_INNER_LABEL(__pvm_guest_exit_panic, SYM_L_GLOBAL)
 	/*
 	 * The vector has already unwound its frame. The normal guest exit
@@ -134,5 +145,6 @@ alternative_endif
 	ret
 SYM_FUNC_END(__pvm_guest_enter)
 NOKPROBE(__pvm_guest_enter)
+NOKPROBE(__pvm_guest_exit_restore_elr_and_panic)
 NOKPROBE(__pvm_guest_exit_panic)
 NOKPROBE(__pvm_guest_exit)
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 537903a7ec7e..2178bdd5da05 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -704,6 +704,11 @@ static void __noreturn __hyp_call_panic(u64 spsr, u64 elr, u64 par)
 		__deactivate_traps(vcpu);
 	sysreg_restore_host_state_vhe(host_ctxt);
 
+	if (is_pvm_mode())
+		panic("PVM panic at EL1:\n"
+		      "PS:%08llx PC:%016llx ESR_EL1:%08llx\nFAR_EL1:%016llx PAR_EL1:%016llx\nVCPU:%p\n",
+		      spsr, elr, read_sysreg_el2(SYS_ESR), read_sysreg_el2(SYS_FAR), par, vcpu);
+
 	panic("HYP panic:\nPS:%08llx PC:%016llx ESR:%08llx\nFAR:%016llx HPFAR:%016llx PAR:%016llx\nVCPU:%p\n",
 	      spsr, elr,
 	      read_sysreg_el2(SYS_ESR), read_sysreg_el2(SYS_FAR),

