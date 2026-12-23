Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DFD606A337
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eSyOoy2t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=M5sEjxGF;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=D5hKfL3v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vGKy8kZhTxt0Q/6Nv/zQtP1IKfUEFTEtrqGMbYXgm10=; b=eSyOoy2tLMPa7O+i7MiXuQwRLr
	rWkCThnIV6wlH/yRhhE/psAg/qArN0gANMqYW7d3iSP8hEu6Cn9drYh++HlTG4cjRBkY3KrBLqnEn
	gCm3C4hhpZVmpoCXgQ6pq8B2GebkckrB9weS/gQq7jVTjHN0PLGwJFltH95zYertMZ54I02wcMrT5
	OiveLj3s50uy9M3SAMfKO5dwHC5u99LvV0VJqWfFUvTvBrcMka0wRIw+qGVqe4T4Vtta4ymmkp27B
	WXvTPoWeCk9fERdM3SFRIC5hRnsW1OYEBlVxg1VlswaYiXUTFzVdjdJ9jkhBVQtVm27zmMSaP80YK
	N6w+NEtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDD1-0000000CB2e-02EC;
	Wed, 23 Dec 2026 03:40:11 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5o-0000000C6TW-0vtC
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:32:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=vGKy8kZhTxt0Q/6Nv/zQtP1IKfUEFTEtrqGMbYXgm10=; b=M5sEjxGFsktTEk5ga6GBzzEpPL
	X6FOd5eSieze9rSKPMC6N8jaaVx7caYQPPxiamx60lr9S7E7xAa7fu6fXDsFlOG2wGZdR/lf/aZb9
	1K4CbKL1TBtiJWMR/6HxNvLmvp267gHmyRSVLzBPRwfM+5oOZgYLsusSpQnbFyVAMU3QyPsXdp7RR
	856xCZrc3ffp8G3sqEdvhit1FaYZ2WbXKNmLCxa/daPSsYgWLfk8cW9BfEB1HPeM/vgWk14o83QF9
	ZQ+rxFviLTNcTMhn++OYZaj+/UUGKLso5A/f59PSWt6LNGs6sL3x2GkndOrB1GAieQkoJgoIeG/c7
	L2XjYEOQ==;
Received: from canpmsgout09.his.huawei.com ([113.46.200.224])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5k-000000073GN-0TBw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:42 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=vGKy8kZhTxt0Q/6Nv/zQtP1IKfUEFTEtrqGMbYXgm10=;
	b=D5hKfL3vCC9k9eS/ZDfEPbtxdrMGakb3G/9IPs88S27qGibgT+93sXSJvvBmFf+9GdCB3gf2h
	HCbv9VXUd13N5lIfXmnP6XJKly7qnu3uUYpEckR6ZqKE2/O3SA+mMFSYctmt2xzkhDQOcOIHde5
	T5C5sdJEdfPZ1Vh9dFINEE8=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZg5J69z1cyPd;
	Wed, 23 Dec 2026 11:30:51 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id A70F64058F;
	Wed, 23 Dec 2026 11:32:34 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:32 +0800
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
Subject: [RFC PATCH 69/86] KVM: arm64: pvm: Handle common sysreg traps in the vCPU run loop
Date: Wed, 23 Dec 2026 11:29:17 +0800
Message-ID: <20261223032939.2588-70-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033240_716825_B5615911 
X-CRM114-Status: GOOD (  17.81  )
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

A guest kernel read of ELR_EL1 traps with EC=UNKNOWN. KVM leaves the
run loop to look up the register even though the return address is
already in the vCPU context.

Emulate common guest kernel accesses to CurrentEL, SP_EL0, the
exception state and thread ID registers in hyp. Match the descriptor
path's privilege checks and SPSR_EL1.BTYPE mask. Leave other registers
and unsupported access directions to that path.

Advance the PC immediately on success as fixup_guest_exit() resumes
the guest without applying a pending PC increment.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/include/hyp/switch.h | 95 +++++++++++++++++++++++++
 1 file changed, 95 insertions(+)

diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index af56ea5eeb28..d6983ce60a79 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -23,6 +23,7 @@
 #include <asm/cpufeature.h>
 #include <asm/extable.h>
 #include <asm/kprobes.h>
+#include <asm/insn.h>
 #include <asm/kvm_asm.h>
 #include <asm/kvm_emulate.h>
 #include <asm/kvm_hyp.h>
@@ -1132,6 +1133,96 @@ static __always_inline int kvm_pvm_guest_insn_read(u32 *insnp)
 	return 0;
 }
 
+/*
+ * A PVM guest kernel runs at physical EL0, so the privileged system-register
+ * accesses it performs on every exception entry and exit trap as EC=UNKNOWN.
+ * They are plain reads and writes with no side effects, yet each one would
+ * otherwise exit to the host for a full system-register table walk.  Under a
+ * timer-tick workload these are the hottest trapped instructions, and the
+ * exits alone can keep a vCPU from making progress, to the point where the
+ * guest never reports a quiescent state and RCU stalls.  Emulate them in the
+ * hypervisor and resume the guest instead.
+ *
+ * Advance the PC here because fixup_guest_exit() resumes the guest
+ * without processing the pending PC increment from kvm_incr_pc().
+ */
+static bool kvm_pvm_try_fast_sysreg(struct kvm_vcpu *vcpu, u32 insn)
+{
+	bool is_read = aarch64_insn_is_mrs(insn);
+	enum vcpu_sysreg reg;
+	u32 sysreg, rt;
+
+	if (!is_read && !aarch64_insn_is_msr_reg(insn))
+		return false;
+
+	/* Decode the accessed system register from the instruction. */
+	sysreg = (u32)aarch64_insn_decode_immediate(AARCH64_INSN_IMM_16,
+						    insn) << 5;
+	rt = aarch64_insn_decode_register(AARCH64_INSN_REGTYPE_RT, insn);
+
+	switch (sysreg) {
+	case SYS_CurrentEL:
+		if (!is_read)
+			return false;
+		vcpu_set_reg(vcpu, rt, CurrentEL_EL1);
+		__kvm_skip_instr(vcpu);
+		return true;
+	case SYS_SP_EL0:
+		/* Backed by gp_regs.sp, which the guest exit path has saved. */
+		if (is_read)
+			vcpu_set_reg(vcpu, rt, *vcpu_sp(vcpu));
+		else
+			*vcpu_sp(vcpu) = vcpu_get_reg(vcpu, rt);
+		__kvm_skip_instr(vcpu);
+		return true;
+	case SYS_TPIDRRO_EL0:
+		/*
+		 * Backed by hardware, since guest userspace reads it directly
+		 * at EL0.  Those reads do not trap, so only a guest kernel
+		 * write lands here; leave any other access to the host path.
+		 */
+		if (is_read)
+			return false;
+		write_sysreg_s(vcpu_get_reg(vcpu, rt), SYS_TPIDRRO_EL0);
+		__kvm_skip_instr(vcpu);
+		return true;
+	case SYS_TPIDR_EL1:
+		reg = TPIDR_EL1;
+		break;
+	case SYS_ELR_EL1:
+		reg = ELR_EL1;
+		break;
+	case SYS_SPSR_EL1:
+		reg = SPSR_EL1;
+		break;
+	case SYS_ESR_EL1:
+		reg = ESR_EL1;
+		break;
+	case SYS_FAR_EL1:
+		reg = FAR_EL1;
+		break;
+	default:
+		return false;
+	}
+
+	/*
+	 * These only ever live in the context, as PVM does not restore the EL1
+	 * state to hardware for the guest.
+	 */
+	if (is_read) {
+		vcpu_set_reg(vcpu, rt, ctxt_sys_reg(&vcpu->arch.ctxt, reg));
+	} else {
+		u64 val = vcpu_get_reg(vcpu, rt);
+
+		if (reg == SPSR_EL1)
+			val = pvm_sanitize_pstate(val);
+		ctxt_sys_reg(&vcpu->arch.ctxt, reg) = val;
+	}
+
+	__kvm_skip_instr(vcpu);
+	return true;
+}
+
 static inline bool kvm_hyp_handle_unknown(struct kvm_vcpu *vcpu,
 					  u64 *exit_code)
 {
@@ -1153,6 +1244,10 @@ static inline bool kvm_hyp_handle_unknown(struct kvm_vcpu *vcpu,
 	if (kvm_pvm_guest_insn_read(&insn))
 		return false;
 
+	/* Absorb the hot exception entry and exit system registers. */
+	if (kvm_pvm_try_fast_sysreg(vcpu, insn))
+		return true;
+
 	/* Hand the opcode to the host without reading guest memory again. */
 	vcpu->arch.trapped_insn = insn;
 	vcpu->arch.trapped_insn_valid = true;

