Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1B3606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qhf0472k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=HINXjA/v;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jH8x8b+6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NVM3V20zpHjjlRAnMjoHqTQS39z2eXTsfAN+V6YC0wM=; b=Qhf0472k9kRn4NrWoQF/afDppu
	pRdt3UcvPV8lt75QtHeMJN7PE0e3UOq2T1lLm+/9B6yaoNJIl16rR1Y3i0S5qLutsT3bof7trfwXF
	8X31YBxiYjrXC89RqBxIuFfciC8w9w0sj5c4SKxcUtQ2qZg5fnGdiRXHUvETNTlerp6PpnHC40LQ/
	jq7GRXRVaAUlPx+rezzvbNAEy+ILj7egyhv+mj0TGxXWMQaZPmBHqtTrqCWeZXLzZ+kwo6T87+bMc
	Mx+nYe7BC8q09zd5Siu1XyLaCkNHKZYLCviyZYKNfF3F5ldZsD50HO5GSpZiI7DnGKH5xB6tEpE6A
	PCBjjLNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD79-0000000C7Cf-3Fkq;
	Wed, 23 Dec 2026 03:34:07 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5B-0000000C66a-1PfZ
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:32:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=NVM3V20zpHjjlRAnMjoHqTQS39z2eXTsfAN+V6YC0wM=; b=HINXjA/vStRGrJDSBJUllh8J5X
	jEeVFNaq0ah2axGZcBGtqe9U8SEJ7CxlYiW259x3YW/c5kSnwQLjxOV9bPKg9ukPPJyR7AfsAKGOv
	5w2LhxiA2tdMU9OdNGzrh0FCUw+JCklb5oUK4KE/QIVeR7YOLTKz4MnTrWmrXPbKzTSVFYZpn18F+
	sxMbsmL+3GKVTX24MysqYhUmnMjWca68h1AZG1UvvIIvvs852pTXk8yEeONCDPl5ZeX1Jv9gWJCOK
	+tZZ/pClRDnSSRHF5V5VkfFy8XGceqLyuousFkveBpuCVVLcq2XE3s1Vvf5B5XrYm4TH2I7edGKtt
	13IFlMJw==;
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD55-0000000736X-0Qhd
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:03 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=NVM3V20zpHjjlRAnMjoHqTQS39z2eXTsfAN+V6YC0wM=;
	b=jH8x8b+6poFAmQlHTBMiYxtAzDwBn6MNB8IFTAFn9dT/VzE/B7369KJagETO7xhBOFlXwazeT
	ij+u3ACVTtZsFl9UTJY4cvsy+ybjHCNcYkZ/oR+lzxj4iMfiLg6/wiNhPU8eVuxkY8v2smMAwzY
	Fbj5mOKjfsTbNl+oxPgxOg8=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYs0TLRzKmVL;
	Wed, 23 Dec 2026 11:30:09 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id EEC0E40586;
	Wed, 23 Dec 2026 11:31:46 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:44 +0800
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
Subject: [RFC PATCH 47/86] KVM: arm64: pvm: Manage the lifetime of the user shadow MMU pool
Date: Wed, 23 Dec 2026 11:28:55 +0800
Message-ID: <20261223032939.2588-48-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033159_929552_B4730659 
X-CRM114-Status: GOOD (  26.95  )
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

A VM can have more guest address spaces than vCPUs running at once.
Give it a shared pool of user shadow roots. Initialize the extra MMUs
with the VM's existing IPA configuration.

Userspace can create all vCPUs before initializing any of them. Grow
the pool at KVM_ARM_VCPU_INIT to cover all vCPUs created so far.

Publish the new array under the MMU lock once all roots are ready.
Free only the new allocations on failure and release the pool after
destroying the vCPUs.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_host.h |   2 +
 arch/arm64/include/asm/kvm_mmu.h  |   3 +-
 arch/arm64/kvm/Makefile           |   3 +-
 arch/arm64/kvm/arm.c              |  12 +++-
 arch/arm64/kvm/mmu.c              |  39 ++++++++++--
 arch/arm64/kvm/pvm/mmu.c          | 101 ++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/mmu.h          |  21 +++++++
 7 files changed, 174 insertions(+), 7 deletions(-)
 create mode 100644 arch/arm64/kvm/pvm/mmu.c
 create mode 100644 arch/arm64/kvm/pvm/mmu.h

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 668fda057be4..edc2f83ba2b8 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -515,6 +515,8 @@ struct kvm_arch {
 
 	/* PVM state */
 	u64 pvm_timer_offset;
+	struct kvm_pvm_mmu **suser_mmus;
+	size_t suser_mmus_size;
 };
 
 struct kvm_vcpu_fault_info {
diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index 9263df863e8e..cd20c68852a1 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -192,6 +192,7 @@ void kvm_stage2_wp_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t e
 
 void stage2_unmap_vm(struct kvm *kvm);
 int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type);
+int kvm_init_shadow_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu);
 void kvm_uninit_stage2_mmu(struct kvm *kvm);
 void kvm_free_stage2_pgd(struct kvm_s2_mmu *mmu);
 int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
@@ -372,7 +373,7 @@ static inline bool kvm_is_nested_s2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu)
 	 * Be careful, mmu may not be fully initialised so do look at
 	 * *any* of its fields.
 	 */
-	return &kvm->arch.mmu != mmu;
+	return kvm->arch.vm_flavor != VM_PVM && &kvm->arch.mmu != mmu;
 }
 
 static inline void kvm_fault_lock(struct kvm *kvm)
diff --git a/arch/arm64/kvm/Makefile b/arch/arm64/kvm/Makefile
index 6bbbbe4a27ea..8cb6faf9e35d 100644
--- a/arch/arm64/kvm/Makefile
+++ b/arch/arm64/kvm/Makefile
@@ -27,7 +27,8 @@ kvm-y += arm.o mmu.o mmio.o psci.o hypercalls.o pvtime.o \
 	 vgic/vgic-v5.o vgic/vgic-v5-tables.o vgic/vgic-irs-v5.o \
 	 vgic-sys-reg-v5.o
 
-kvm-y += pvm/pvm.o pvm/exception.o pvm/vgic.o pvm/rv_timer.o
+kvm-y += pvm/pvm.o pvm/exception.o pvm/vgic.o pvm/rv_timer.o \
+	 pvm/mmu.o
 
 kvm-$(CONFIG_HW_PERF_EVENTS)  += pmu-emul.o pmu.o
 kvm-$(CONFIG_ARM64_PTR_AUTH)  += pauth.o
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 858b39e9a998..0dcc367fb6fb 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -54,6 +54,7 @@
 
 #include "vgic/vgic.h"
 #include "sys_regs.h"
+#include "pvm/mmu.h"
 #include "pvm/pvm.h"
 
 static enum kvm_mode kvm_mode = KVM_MODE_DEFAULT;
@@ -355,12 +356,18 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
 	if (is_protected_kvm_enabled())
 		pkvm_destroy_hyp_vm(kvm);
 
-	kvm_uninit_stage2_mmu(kvm);
+	if (!is_pvm_mode())
+		kvm_uninit_stage2_mmu(kvm);
 	kvm_destroy_mpidr_data(kvm);
 
 	kfree(kvm->arch.sysreg_masks);
 	kvm_destroy_vcpus(kvm);
 
+	if (is_pvm_mode()) {
+		kvm_pvm_destroy_mmu(kvm);
+		kvm_uninit_stage2_mmu(kvm);
+	}
+
 	kvm_unshare_hyp(kvm, kvm + 1);
 
 	kvm_destroy_nested(kvm);
@@ -1855,6 +1862,9 @@ static int kvm_setup_vcpu(struct kvm_vcpu *vcpu)
 	    !kvm_vcpu_has_pmuv3_strict(vcpu))
 		ret = kvm_arm_set_default_pmu(kvm);
 
+	if (!ret && is_pvm_mode())
+		ret = kvm_pvm_init_vcpu_mmu(vcpu);
+
 	/* Prepare for nested if required */
 	if (!ret && vcpu_has_nv(vcpu))
 		ret = kvm_vcpu_init_nested(vcpu);
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index bd9f1a8968cc..3048b2d0516e 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -26,6 +26,7 @@
 #include <asm/virt.h>
 
 #include "trace.h"
+#include "pvm/mmu.h"
 
 static struct kvm_pgtable *hyp_pgtable;
 static DEFINE_MUTEX(kvm_hyp_pgd_mutex);
@@ -1043,7 +1044,7 @@ static void kvm_stage2_destroy(struct kvm_pgtable *pgt)
  *   guests, and the caller must hold kvm->lock as this is called on a
  *   per-vcpu basis.
  */
-int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type)
+static int __kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu)
 {
 	int cpu, err;
 	struct kvm_pgtable *pgt;
@@ -1072,9 +1073,6 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
 		return -EINVAL;
 	}
 
-	err = kvm_init_ipa_range(mmu, type);
-	if (err)
-		return err;
 
 	pgt = kzalloc_obj(*pgt, GFP_KERNEL_ACCOUNT);
 	if (!pgt)
@@ -1119,6 +1117,39 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
 	return err;
 }
 
+/**
+ * kvm_init_stage2_mmu - Initialise a stage-2 MMU structure
+ * @kvm: The VM that owns the MMU
+ * @mmu: The stage-2 MMU structure
+ * @type: The machine type of the virtual machine
+ *
+ * Establish the VM-wide IPA configuration before allocating its root.
+ */
+int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu,
+			unsigned long type)
+{
+	int ret;
+
+	ret = kvm_init_ipa_range(mmu, type);
+	if (ret)
+		return ret;
+
+	return __kvm_init_stage2_mmu(kvm, mmu);
+}
+
+/**
+ * kvm_init_shadow_mmu - Allocate an additional shadow MMU root
+ * @kvm: The VM that owns the MMU
+ * @mmu: The shadow MMU structure
+ *
+ * Use the IPA configuration already established for the VM.
+ */
+int kvm_init_shadow_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu)
+{
+	mmu->vtcr = kvm->arch.mmu.vtcr;
+	return __kvm_init_stage2_mmu(kvm, mmu);
+}
+
 void kvm_uninit_stage2_mmu(struct kvm *kvm)
 {
 	kvm_free_stage2_pgd(&kvm->arch.mmu);
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
new file mode 100644
index 000000000000..800b3cfe75b0
--- /dev/null
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -0,0 +1,101 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+#include <linux/kvm_host.h>
+#include <linux/mm.h>
+
+#include <asm/kvm_mmu.h>
+
+#include "mmu.h"
+
+#define PVM_SUSER_MMUS_PER_VCPU 8
+
+/*
+ * KVM_ARM_VCPU_INIT runs after KVM_CREATE_VCPU has accounted the vCPU in
+ * online_vcpus. Size the shared pool for all vCPUs created so far, whether
+ * userspace initializes them one at a time or after creating the full set.
+ */
+int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu)
+{
+	struct kvm *kvm = vcpu->kvm;
+	struct kvm_arch *arch = &kvm->arch;
+	struct kvm_pvm_mmu **old = arch->suser_mmus;
+	struct kvm_pvm_mmu **new;
+	size_t old_size = arch->suser_mmus_size;
+	size_t new_size, i;
+	int ret;
+
+	lockdep_assert_held(&kvm->arch.config_lock);
+
+	new_size = atomic_read(&kvm->online_vcpus) *
+		   PVM_SUSER_MMUS_PER_VCPU;
+	if (new_size <= old_size)
+		return 0;
+
+	new = kvcalloc(new_size, sizeof(*new), GFP_KERNEL_ACCOUNT);
+	if (!new)
+		return -ENOMEM;
+
+	if (old_size)
+		memcpy(new, old, size_mul(old_size, sizeof(*old)));
+	for (i = old_size; i < new_size; i++) {
+		new[i] = kzalloc_obj(*new[i], GFP_KERNEL_ACCOUNT);
+		if (!new[i]) {
+			ret = -ENOMEM;
+			goto err_free_new_mmus;
+		}
+
+		ret = kvm_init_shadow_mmu(kvm, &new[i]->mmu);
+		if (ret) {
+			kfree(new[i]);
+			goto err_free_new_mmus;
+		}
+	}
+
+	write_lock(&kvm->mmu_lock);
+	arch->suser_mmus = new;
+	arch->suser_mmus_size = new_size;
+	write_unlock(&kvm->mmu_lock);
+	kvfree(old);
+	return 0;
+
+err_free_new_mmus:
+	while (i-- > old_size) {
+		kvm_free_stage2_pgd(&new[i]->mmu);
+		kfree(new[i]);
+	}
+	kvfree(new);
+	return ret;
+}
+
+void kvm_pvm_destroy_mmu(struct kvm *kvm)
+{
+	struct kvm_arch *arch = &kvm->arch;
+	size_t i;
+
+	for (i = 0; i < arch->suser_mmus_size; i++) {
+		kvm_free_stage2_pgd(&arch->suser_mmus[i]->mmu);
+		kfree(arch->suser_mmus[i]);
+	}
+
+	kvfree(arch->suser_mmus);
+	arch->suser_mmus = NULL;
+	arch->suser_mmus_size = 0;
+}
+
+void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block)
+{
+	size_t i;
+
+	lockdep_assert_held_write(&kvm->mmu_lock);
+	if (!kvm->arch.mmu.pgt)
+		return;
+	for (i = 0; i < kvm->arch.suser_mmus_size; i++)
+		kvm_stage2_unmap_range(&kvm->arch.suser_mmus[i]->mmu, 0,
+				   BIT_ULL(kvm->arch.suser_mmus[i]->mmu.pgt->ia_bits),
+				   may_block);
+	kvm_stage2_unmap_range(&kvm->arch.mmu, 0, kvm_phys_size(&kvm->arch.mmu), may_block);
+}
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
new file mode 100644
index 000000000000..3a1a67ab6100
--- /dev/null
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 Huawei Technologies Co., Ltd.
+ * Author: Kunkun Jiang <jiangkunkun@huawei.com>
+ */
+
+#ifndef __ARM64_KVM_PVM_MMU_H__
+#define __ARM64_KVM_PVM_MMU_H__
+
+#include <linux/kvm_host.h>
+
+/* A shadow translation context and its PVM-specific state. */
+struct kvm_pvm_mmu {
+	struct kvm_s2_mmu mmu;
+};
+
+int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu);
+void kvm_pvm_destroy_mmu(struct kvm *kvm);
+void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block);
+
+#endif /* __ARM64_KVM_PVM_MMU_H__ */

