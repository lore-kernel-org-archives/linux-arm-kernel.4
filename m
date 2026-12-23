Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9FE606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tj52H90N;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0rEG6XEO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T3pwyBRv9ZH3D0o8tiSNcWABeXvsHeSYfbJVR54xs0M=; b=Tj52H90NpriFNJY81vlYM53zXo
	e0mk8TciXCEY/u8dZkhcqMbxzlu8vCGLdJdEj3h5Eshr4TjyWHXOPgeUNT4M2k/amQ+/qNi3vIKYW
	VOrdKtjE83MDj+CUVnlJH+joMUiP1yBjayWQ3l8kFeBjMSIGr+Dq/awGgoiEdi/+yVP6zDx3uFP6W
	4aohfVfWEKq6TeppABRWFLy4DnSUnKWD1tSIs4QbCIKWDbGiHad6C4UKRzk/pb9tML3tJJfajXLUH
	X2Zji5SVmvJaYrBEXAkdVb1+Qu7oTVsSYonTOLYjteMNVcyxu/djGTlMFWr4OKs7Pt3gkeQ9R4rL0
	Piam1YeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD7W-0000000C7s4-0AwU;
	Wed, 23 Dec 2026 03:34:30 +0000
Received: from canpmsgout04.his.huawei.com ([113.46.200.219])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5O-0000000C6FX-2OAL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:20 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=T3pwyBRv9ZH3D0o8tiSNcWABeXvsHeSYfbJVR54xs0M=;
	b=0rEG6XEOsoM9r8g33aFYLsUm2w6EbLTVsfavXdPBZnKhesyXNM1e+t6TYNnU2OBUe73gr7J7V
	bFFn8K39HQ9ZSMZKkdbWKFt1Mc4vRvUCrMGCCO/5HzloZVR4KqgHzcpoKmowgK+QuO9YXty0X0h
	Y1n1SMvniAvxX0Bgptgk64g=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZQ5jjxz1prM0;
	Wed, 23 Dec 2026 11:30:38 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 2547E40575;
	Wed, 23 Dec 2026 11:32:15 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:12 +0800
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
Subject: [RFC PATCH 60/86] KVM: arm64: pvm: Emulate AT S1E1R with the guest walker
Date: Wed, 23 Dec 2026 11:29:08 +0800
Message-ID: <20261223032939.2588-61-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193218_925301_E8D193E9 
X-CRM114-Status: GOOD (  23.73  )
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

Linux uses AT S1E1R in its fault handler. Executing it at host EL1
would test the host's translations and permissions.

Walk the guest tables and check guest EL1 read permission (DDI0487M.c
C5.4.8). Record the IPA and attributes or the fault in the guest's
PAR_EL1. Let the guest read the result and write back the value it
saved before AT.

PAR_EL1.NS is UNKNOWN for a result from a Non-secure translation
regime (DDI0487M.c D24.2.141). Set NS to one on success, including for
identity translations with the guest MMU off.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/insn.h |   1 +
 arch/arm64/kvm/Makefile       |   2 +-
 arch/arm64/kvm/handle_exit.c  |   3 +
 arch/arm64/kvm/pvm/at.c       | 103 ++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/pvm.h      |   1 +
 arch/arm64/kvm/sys_regs.c     |   3 +-
 6 files changed, 111 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm64/kvm/pvm/at.c

diff --git a/arch/arm64/include/asm/insn.h b/arch/arm64/include/asm/insn.h
index 6a9255897722..f0ce18d2f15d 100644
--- a/arch/arm64/include/asm/insn.h
+++ b/arch/arm64/include/asm/insn.h
@@ -453,6 +453,7 @@ __AARCH64_INSN_FUNCS(clrex,	0xFFFFF0FF, 0xD503305F)
 __AARCH64_INSN_FUNCS(ssbb,	0xFFFFFFFF, 0xD503309F)
 __AARCH64_INSN_FUNCS(pssbb,	0xFFFFFFFF, 0xD503349F)
 __AARCH64_INSN_FUNCS(bti,	0xFFFFFF3F, 0xD503241f)
+__AARCH64_INSN_FUNCS(at_s1e1r,	0xFFFFFFE0, 0xD5087800)
 __AARCH64_INSN_FUNCS(tlbi,	0xFFF8E000, 0xD5088000)
 
 #undef	__AARCH64_INSN_FUNCS
diff --git a/arch/arm64/kvm/Makefile b/arch/arm64/kvm/Makefile
index cac942053ba4..96b05d83387f 100644
--- a/arch/arm64/kvm/Makefile
+++ b/arch/arm64/kvm/Makefile
@@ -28,7 +28,7 @@ kvm-y += arm.o mmu.o mmio.o psci.o hypercalls.o pvtime.o \
 	 vgic-sys-reg-v5.o
 
 kvm-y += pvm/pvm.o pvm/exception.o pvm/vgic.o pvm/rv_timer.o \
-	 pvm/mmu.o pvm/walk.o pvm/tlbi.o
+	 pvm/mmu.o pvm/walk.o pvm/tlbi.o pvm/at.o
 
 kvm-$(CONFIG_HW_PERF_EVENTS)  += pmu-emul.o pmu.o
 kvm-$(CONFIG_ARM64_PTR_AUTH)  += pauth.o
diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index 4ad8cb0c16ba..0fbdb4a606f3 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -297,6 +297,9 @@ static int kvm_handle_unknown(struct kvm_vcpu *vcpu)
 		return 1;
 	}
 
+	if (aarch64_insn_is_at_s1e1r(insn))
+		return kvm_pvm_emulate_at(vcpu, insn);
+
 	if (aarch64_insn_is_tlbi(insn)) {
 		ret = kvm_pvm_emulate_tlbi(vcpu, insn);
 		if (ret)
diff --git a/arch/arm64/kvm/pvm/at.c b/arch/arm64/kvm/pvm/at.c
new file mode 100644
index 000000000000..17a944bbc6ee
--- /dev/null
+++ b/arch/arm64/kvm/pvm/at.c
@@ -0,0 +1,103 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+#include <linux/kvm_host.h>
+
+#include <asm/esr.h>
+#include <asm/insn.h>
+#include <asm/kvm_emulate.h>
+#include <asm/kvm_mmu.h>
+#include <asm/kvm_pvm.h>
+#include <asm/sysreg.h>
+
+#include "mmu.h"
+#include "pvm.h"
+
+static u64 kvm_pvm_par_fault(u32 fsc)
+{
+	return SYS_PAR_EL1_F | SYS_PAR_EL1_RES1 |
+	       ((u64)(fsc & ESR_ELx_FSC) << 1);
+}
+
+static u64 kvm_pvm_par_success(struct kvm_vcpu *vcpu,
+			       const struct kvm_s1_trans *trans)
+{
+	u64 attr_index = FIELD_GET(PTE_ATTRINDX_MASK, trans->desc);
+	u64 mair = ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1);
+	u64 attr = (mair >> (attr_index * 8)) & GENMASK_ULL(7, 0);
+	u64 sh = FIELD_GET(GENMASK_ULL(9, 8), trans->desc);
+
+	if ((attr & 0xf0) && !(ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1) & SCTLR_ELx_C))
+		attr = 0x44;
+
+	/* Device and fully non-cacheable Normal memory are Outer Shareable. */
+	if (!(attr & 0xf0) || attr == 0x44)
+		sh = 2;
+
+	return (trans->output & SYS_PAR_EL1_PA) |
+	       FIELD_PREP(SYS_PAR_EL1_ATTR, attr) |
+	       FIELD_PREP(SYS_PAR_EL1_SH, sh) |
+	       SYS_PAR_EL1_RES1 | SYS_PAR_EL1_NS;
+}
+
+/*
+ * Support the S1E1R operation used by the Linux fault path. Other AT
+ * variants remain unsupported; this is not a complete AT implementation.
+ */
+int kvm_pvm_emulate_at(struct kvm_vcpu *vcpu, u32 insn)
+{
+	struct kvm_s1_trans trans = {};
+	u64 par, va;
+	u32 fsc, rt;
+	int idx;
+	int ret;
+
+	if (!is_pvm_mode() || !vcpu_mode_priv(vcpu) ||
+	    !aarch64_insn_is_at_s1e1r(insn))
+		return 0;
+
+	rt = aarch64_insn_decode_register(AARCH64_INSN_REGTYPE_RT, insn);
+	va = vcpu_get_reg(vcpu, rt);
+
+	/*
+	 * With the guest MMU off the read resolves by identity: the
+	 * address is the output with Device-nGnRnE, Outer Shareable
+	 * attributes.  Anything above the IPA limit reports an
+	 * address-size fault.
+	 */
+	if (!kvm_pvm_vcpu_mmu_enabled(vcpu)) {
+		if (va >= kvm_phys_size(&vcpu->kvm->arch.mmu))
+			par = kvm_pvm_par_fault(0);
+		else
+			par = (va & SYS_PAR_EL1_PA) | SYS_PAR_EL1_RES1 |
+			      SYS_PAR_EL1_NS |
+			      FIELD_PREP(SYS_PAR_EL1_SH, 2);
+		goto out;
+	}
+
+	/* The walk reads guest page-table pages through the L1 slots. */
+	idx = srcu_read_lock(&vcpu->kvm->srcu);
+
+	ret = kvm_pvm_walk_shadow_s1(vcpu, va, &trans);
+	srcu_read_unlock(&vcpu->kvm->srcu, idx);
+	if (ret == -EAGAIN)
+		return 1;
+	if (ret) {
+		fsc = trans.esr & ESR_ELx_FSC;
+		par = kvm_pvm_par_fault(fsc);
+	} else if (!trans.pr) {
+		par = kvm_pvm_par_fault(ESR_ELx_FSC_PERM |
+					     (trans.level & ESR_ELx_FSC_LEVEL));
+	} else {
+		par = kvm_pvm_par_success(vcpu, &trans);
+	}
+
+out:
+	vcpu_write_sys_reg(vcpu, par, PAR_EL1);
+	kvm_incr_pc(vcpu);
+
+	return 1;
+}
diff --git a/arch/arm64/kvm/pvm/pvm.h b/arch/arm64/kvm/pvm/pvm.h
index 7862b5eb7efb..a9ef7de15c5b 100644
--- a/arch/arm64/kvm/pvm/pvm.h
+++ b/arch/arm64/kvm/pvm/pvm.h
@@ -9,6 +9,7 @@
 #include <linux/kvm_host.h>
 
 int kvm_pvm_emulate_sysreg(struct kvm_vcpu *vcpu, u32 insn);
+int kvm_pvm_emulate_at(struct kvm_vcpu *vcpu, u32 insn);
 int kvm_pvm_read_guest_insn(struct kvm_vcpu *vcpu, u32 *insn);
 
 void kvm_pvm_emulate_eret(struct kvm_vcpu *vcpu);
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 9a73db3ae8d3..ceb10618567c 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -4079,7 +4079,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 
 	{ SYS_DESC(SYS_FAR_EL1), access_vm_reg, reset_unknown, FAR_EL1,
 	  .pvm_access = access_rw },
-	{ SYS_DESC(SYS_PAR_EL1), NULL, reset_unknown, PAR_EL1 },
+	{ SYS_DESC(SYS_PAR_EL1), NULL, reset_unknown, PAR_EL1,
+	  .pvm_access = access_rw },
 
 	{ SYS_DESC(SYS_PMSCR_EL1), undef_access },
 	{ SYS_DESC(SYS_PMSNEVFR_EL1), undef_access },

