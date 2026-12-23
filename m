Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E62A606A684
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xayarnL/;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=BrFL/5Cv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+0kFc1uH72QcY8B53CzMX2EokDYNIFryAoqfTwIsuKM=; b=xayarnL/nlOhVOAtbu76dAId0z
	AslPqRyZMI4VUyXKWhmn1DjSTjOTrTS4SRz8ZzP94tOzuqR3yJ/eZAAaR+/j06aU9QVi2xpbtE/Nn
	/XDeK64tgCFFfe6lzyiM8JCffdhzE/sLC0fKI6WWtcQx+djbZkKGUMbPI1TzmjWmpiMyxSUgPjjrn
	qeTFtx293cXxUQ8X6QteygdzEtZhK+5c406NcFzQTbuL9QFSQn15yfTpzAEd5umq+b/SVYUan+eKG
	LOEc7hB24rzsCbLntEwWb8z+z9QzaGm9h3QyKUcFhIRb1honba3Dv/kJquRsiPgBj3yk4zS9YXh5E
	Kox5WFKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD7U-0000000C7m7-0oWl;
	Wed, 23 Dec 2026 03:34:28 +0000
Received: from canpmsgout10.his.huawei.com ([113.46.200.225])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5L-0000000C6EA-0J6u
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:19 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=+0kFc1uH72QcY8B53CzMX2EokDYNIFryAoqfTwIsuKM=;
	b=BrFL/5Cv14OBccgIs75dx0egXuSA1LqqhAS8DnQtK7YCD+sc1QtT1g0OjsCcBymyu27KrV8lU
	V9nn7xiexe8LziPAd2akFOkc2gO4x9YHO2gzUUABcPojWVzt9j4+P7raFTtA0kDv58cc/f0W+rx
	YoUDVFVr3mJTTFiQcAl56uk=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZN3Jw5z1K99M;
	Wed, 23 Dec 2026 11:30:36 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id ECE4140586;
	Wed, 23 Dec 2026 11:32:12 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:10 +0800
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
Subject: [RFC PATCH 59/86] KVM: arm64: pvm: Emulate basic EL1 TLBI operations
Date: Wed, 23 Dec 2026 11:29:07 +0800
Message-ID: <20261223032939.2588-60-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193217_702384_AC94F5AA 
X-CRM114-Status: GOOD (  18.93  )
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

After a guest page table update, invalidating the hardware TLB alone
would allow stale shadow mappings to refill it. Handle the local and
Inner Shareable forms of the base EL1 TLBI instructions by discarding
the guest's user and kernel shadows and their cached translations.

The architecture allows a TLBI operation to invalidate additional
unlocked TLB entries (Arm ARM, R_KKDKL).

Preserve the identity mappings used with the guest MMU off, as they
do not depend on the guest page tables.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/insn.h |  1 +
 arch/arm64/kvm/Makefile       |  2 +-
 arch/arm64/kvm/handle_exit.c  |  7 +++++++
 arch/arm64/kvm/pvm/mmu.c      | 19 +++++++++++++++----
 arch/arm64/kvm/pvm/mmu.h      |  1 +
 arch/arm64/kvm/pvm/tlbi.c     | 34 ++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/tlbi.h     | 23 +++++++++++++++++++++++
 7 files changed, 82 insertions(+), 5 deletions(-)
 create mode 100644 arch/arm64/kvm/pvm/tlbi.c
 create mode 100644 arch/arm64/kvm/pvm/tlbi.h

diff --git a/arch/arm64/include/asm/insn.h b/arch/arm64/include/asm/insn.h
index 1bfcf0edb939..6a9255897722 100644
--- a/arch/arm64/include/asm/insn.h
+++ b/arch/arm64/include/asm/insn.h
@@ -453,6 +453,7 @@ __AARCH64_INSN_FUNCS(clrex,	0xFFFFF0FF, 0xD503305F)
 __AARCH64_INSN_FUNCS(ssbb,	0xFFFFFFFF, 0xD503309F)
 __AARCH64_INSN_FUNCS(pssbb,	0xFFFFFFFF, 0xD503349F)
 __AARCH64_INSN_FUNCS(bti,	0xFFFFFF3F, 0xD503241f)
+__AARCH64_INSN_FUNCS(tlbi,	0xFFF8E000, 0xD5088000)
 
 #undef	__AARCH64_INSN_FUNCS
 
diff --git a/arch/arm64/kvm/Makefile b/arch/arm64/kvm/Makefile
index 5478bcd9597d..cac942053ba4 100644
--- a/arch/arm64/kvm/Makefile
+++ b/arch/arm64/kvm/Makefile
@@ -28,7 +28,7 @@ kvm-y += arm.o mmu.o mmio.o psci.o hypercalls.o pvtime.o \
 	 vgic-sys-reg-v5.o
 
 kvm-y += pvm/pvm.o pvm/exception.o pvm/vgic.o pvm/rv_timer.o \
-	 pvm/mmu.o pvm/walk.o
+	 pvm/mmu.o pvm/walk.o pvm/tlbi.o
 
 kvm-$(CONFIG_HW_PERF_EVENTS)  += pmu-emul.o pmu.o
 kvm-$(CONFIG_ARM64_PTR_AUTH)  += pauth.o
diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index 5bbc61837b30..4ad8cb0c16ba 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -25,6 +25,7 @@
 
 #include <kvm/arm_hypercalls.h>
 #include <pvm/pvm.h>
+#include <pvm/tlbi.h>
 
 #define CREATE_TRACE_POINTS
 #include "trace_handle_exit.h"
@@ -296,6 +297,12 @@ static int kvm_handle_unknown(struct kvm_vcpu *vcpu)
 		return 1;
 	}
 
+	if (aarch64_insn_is_tlbi(insn)) {
+		ret = kvm_pvm_emulate_tlbi(vcpu, insn);
+		if (ret)
+			return ret;
+	}
+
 	if (aarch64_insn_is_mrs(insn) || aarch64_insn_is_msr_reg(insn) ||
 	    aarch64_insn_is_msr_imm(insn) || aarch64_insn_is_sys(insn))
 		return kvm_pvm_emulate_sysreg(vcpu, insn);
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 5e749ee10974..d624b2c1150e 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -607,7 +607,7 @@ void kvm_pvm_vcpu_put_mmu(struct kvm_vcpu *vcpu)
 	write_unlock(&vcpu->kvm->mmu_lock);
 }
 
-void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block)
+static void pvm_unmap(struct kvm *kvm, bool identity, bool may_block)
 {
 	struct kvm_arch *arch = &kvm->arch;
 	size_t i;
@@ -642,9 +642,20 @@ void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block)
 		pvm_unmap_mmu(mmu, may_block);
 		pvm_put_mmu(mmu);
 	}
-	kvm_stage2_unmap_range(&kvm->arch.mmu, 0,
-			   min_t(u64, kvm_phys_size(&kvm->arch.mmu),
-				 PVM_SHADOW_S1_KERNEL_BASE), may_block);
+	if (identity)
+		kvm_stage2_unmap_range(&kvm->arch.mmu, 0,
+				   min_t(u64, kvm_phys_size(&kvm->arch.mmu),
+					 PVM_SHADOW_S1_KERNEL_BASE), may_block);
 	arch->invalidate_seq++;
 	arch->invalidating--;
 }
+
+void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block)
+{
+	pvm_unmap(kvm, true, may_block);
+}
+
+void kvm_pvm_unmap_shadows(struct kvm *kvm, bool may_block)
+{
+	pvm_unmap(kvm, false, may_block);
+}
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index e816e4073e63..071444104d9f 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -103,6 +103,7 @@ int kvm_pvm_init_mmu(struct kvm *kvm);
 int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu);
 void kvm_pvm_destroy_mmu(struct kvm *kvm);
 void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block);
+void kvm_pvm_unmap_shadows(struct kvm *kvm, bool may_block);
 int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block);
 int kvm_pvm_select_private_kernel(struct kvm_vcpu *vcpu, unsigned long shadow_seq,
 				  unsigned long walk_seq);
diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
new file mode 100644
index 000000000000..05d6b1a9f290
--- /dev/null
+++ b/arch/arm64/kvm/pvm/tlbi.c
@@ -0,0 +1,34 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+#include <linux/kvm_host.h>
+
+#include <asm/insn.h>
+#include <asm/kvm_emulate.h>
+#include <asm/virt.h>
+
+#include "mmu.h"
+#include "tlbi.h"
+
+int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32 insn)
+{
+	u32 crm = sys_reg_CRm(insn);
+	u32 op2 = sys_reg_Op2(insn);
+
+	/* Base EL1 operations; range and OS extensions are not advertised. */
+	if (!is_pvm_mode() || !vcpu_mode_priv(vcpu) ||
+	    !aarch64_insn_is_tlbi(insn) || sys_reg_Op1(insn) != 0 ||
+	    sys_reg_CRn(insn) != 8 || (crm != 3 && crm != 7) ||
+	    !(op2 <= 3 || op2 == 5 || op2 == 7))
+		return 0;
+
+	/* Discard software translations too, or hardware can refill stale data. */
+	write_lock(&vcpu->kvm->mmu_lock);
+	kvm_pvm_unmap_shadows(vcpu->kvm, true);
+	write_unlock(&vcpu->kvm->mmu_lock);
+	kvm_incr_pc(vcpu);
+	return 1;
+}
diff --git a/arch/arm64/kvm/pvm/tlbi.h b/arch/arm64/kvm/pvm/tlbi.h
new file mode 100644
index 000000000000..614f5494b347
--- /dev/null
+++ b/arch/arm64/kvm/pvm/tlbi.h
@@ -0,0 +1,23 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+#ifndef __ARM64_KVM_PVM_TLBI_H__
+#define __ARM64_KVM_PVM_TLBI_H__
+
+#include <linux/types.h>
+
+struct kvm_vcpu;
+
+/*
+ * Validate base EL1 operations and perform conservative full invalidation.
+ * Range and Outer Shareable extensions are not accepted.
+ * Return one after full invalidation and PC advancement, or zero if rejected.
+ * Call from a sleepable host context without mmu_lock held. This function
+ * acquires mmu_lock, and the full unmap may drop the lock and reschedule.
+ */
+int kvm_pvm_emulate_tlbi(struct kvm_vcpu *vcpu, u32 insn);
+
+#endif /* __ARM64_KVM_PVM_TLBI_H__ */

