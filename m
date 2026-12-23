Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C987606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RS84UtXc;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=HeMSRHf6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PNjftQKJ0xg/hVIsW37d2i4iWfOJ6qXwVU8M/iqviYQ=; b=RS84UtXcgSsMJhJ0dIbFYOFPCb
	T2Ogra2ShXxPSGT8632FEr3E+kjweJcZ6ebiaxutem+WljiceZUSyQfOo7xadGQLNp9r459HuQLHW
	F+tYNymN+sdXSmqmmjXHdmPIfzOq63ebEteCzANoPTfKE9SwU8GGLgraOMjVfrkGqlZjuqidqrUTX
	7G/M+ves88KjPe+DbKYJS5YCwCVRjQylo0hfBsxolhzgBj0amfFiLPEZKO4sJ15oo8fSD1doX3/E+
	E9G73LGuGSDgbraGAq6oayBx11d+eL9HiHKZ64DGlfBaBLOJZicFauKbUOKSWR9yZsE5Zat7hnAf+
	Y94bWzeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD7I-0000000C7MJ-0bSC;
	Wed, 23 Dec 2026 03:34:17 +0000
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD52-0000000C61Y-2Zjj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:08 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=PNjftQKJ0xg/hVIsW37d2i4iWfOJ6qXwVU8M/iqviYQ=;
	b=HeMSRHf6zkEVzZ7RDmBPGc3G1Rsuc7VyRAPBrcfg+0i2D+ZBlPg7WaYoIk8YYT0VeL2b8NoPy
	EkjImPs2dWLq5GwXuMOvF4H67qjFr4ksKQWPPZc7F4akBZ30RqgEy++d8OxY3lahCCpZ7wfvn9G
	CZKj31S3jEFCrDoek7ZMwLg=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYd2DrLzpStn;
	Wed, 23 Dec 2026 11:29:57 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 1C02C4057F;
	Wed, 23 Dec 2026 11:31:49 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:46 +0800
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
Subject: [RFC PATCH 48/86] KVM: arm64: pvm: Pin and reclaim user translation contexts
Date: Wed, 23 Dec 2026 11:28:56 +0800
Message-ID: <20261223032939.2588-49-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193157_013194_7F9806F9 
X-CRM114-Status: GOOD (  23.43  )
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

A guest can change the ASID, address size, permissions or memory
attributes without changing the TTBR0 base. Match user shadows on that
base, TCR, SCTLR, MAIR and the effective ASID. TCR_EL1.A1 selects the
ASID source and TCR_EL1.AS selects its width (Arm ARM, R_SCBSR and
DDI0487M.c D24.2.193).

Accept a guest TTBR0 input size of up to 48 bits for the early Linux
identity map, but cap the user shadow at 47 bits.

Pin the root across scheduling and reclaim only unpinned roots.
Unmapping can drop the MMU lock, so reserve the root first and recheck
the invalidation sequence before publishing it.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_host.h |   4 +
 arch/arm64/include/asm/kvm_pvm.h  |   3 +
 arch/arm64/kvm/arm.c              |  12 ++
 arch/arm64/kvm/pvm/mmu.c          | 194 +++++++++++++++++++++++++++++-
 arch/arm64/kvm/pvm/mmu.h          |  10 ++
 5 files changed, 219 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index edc2f83ba2b8..df314fdbbeab 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -517,6 +517,9 @@ struct kvm_arch {
 	u64 pvm_timer_offset;
 	struct kvm_pvm_mmu **suser_mmus;
 	size_t suser_mmus_size;
+	size_t suser_mmus_next;
+	unsigned long invalidate_seq;
+	unsigned int invalidating;
 };
 
 struct kvm_vcpu_fault_info {
@@ -1037,6 +1040,7 @@ struct kvm_vcpu_arch {
 	pid_t pid;
 
 	/* PVM state */
+	struct kvm_pvm_mmu *suser_mmu;
 	struct rv_timer_cpu *rv_timer_cpu;
 	/* Opcode handed from hyp to host for the current UNKNOWN exit. */
 	u32 trapped_insn;
diff --git a/arch/arm64/include/asm/kvm_pvm.h b/arch/arm64/include/asm/kvm_pvm.h
index bf1d21fef2fc..ab1c45603bed 100644
--- a/arch/arm64/include/asm/kvm_pvm.h
+++ b/arch/arm64/include/asm/kvm_pvm.h
@@ -17,6 +17,9 @@ bool kvm_pvm_vgic_cpuif_access(struct kvm_vcpu *vcpu, u32 sysreg,
 			       bool is_write, u64 *val);
 
 #define PVM_SHADOW_S1_VA_BITS 48
+#define PVM_GUEST_S1_MAX_VA_BITS 48
+#define PVM_SHADOW_S1_USER_MAX_VA_BITS 47
+#define PVM_SHADOW_S1_MIN_VA_BITS 25
 #define PVM_GKERNEL_VA_BITS 39
 #define PVM_SHADOW_S1_T0SZ (64 - PVM_GKERNEL_VA_BITS)
 #define PVM_PGTABLE_LEVELS(va) ARM64_HW_PGTABLE_LEVELS(va)
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 0dcc367fb6fb..b80c5e18ddb8 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -629,6 +629,9 @@ void kvm_arch_vcpu_postcreate(struct kvm_vcpu *vcpu)
 
 void kvm_arch_vcpu_destroy(struct kvm_vcpu *vcpu)
 {
+	if (is_pvm_mode())
+		kvm_pvm_vcpu_put_mmu(vcpu);
+
 	if (!is_protected_kvm_enabled())
 		kvm_mmu_free_memory_cache(&vcpu->arch.mmu_page_cache);
 	else
@@ -1472,6 +1475,15 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		if (ret > 0)
 			ret = check_vcpu_requests(vcpu);
 
+		if (ret > 0 && is_pvm_mode()) {
+			int err = kvm_pvm_vcpu_select_mmu(vcpu, true);
+
+			if (err) {
+				ret = err == -EAGAIN ? 1 : err;
+				continue;
+			}
+		}
+
 		/*
 		 * Preparing the interrupts to be injected also
 		 * involves poking the GIC, which must be done in a
diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
index 800b3cfe75b0..85fd9614e0e6 100644
--- a/arch/arm64/kvm/pvm/mmu.c
+++ b/arch/arm64/kvm/pvm/mmu.c
@@ -8,6 +8,8 @@
 #include <linux/mm.h>
 
 #include <asm/kvm_mmu.h>
+#include <asm/kvm_emulate.h>
+#include <asm/kvm_pvm.h>
 
 #include "mmu.h"
 
@@ -77,6 +79,7 @@ void kvm_pvm_destroy_mmu(struct kvm *kvm)
 	size_t i;
 
 	for (i = 0; i < arch->suser_mmus_size; i++) {
+		WARN_ON_ONCE(arch->suser_mmus[i]->active);
 		kvm_free_stage2_pgd(&arch->suser_mmus[i]->mmu);
 		kfree(arch->suser_mmus[i]);
 	}
@@ -84,18 +87,201 @@ void kvm_pvm_destroy_mmu(struct kvm *kvm)
 	kvfree(arch->suser_mmus);
 	arch->suser_mmus = NULL;
 	arch->suser_mmus_size = 0;
+	arch->suser_mmus_next = 0;
+}
+
+bool kvm_pvm_vcpu_mmu_enabled(struct kvm_vcpu *vcpu)
+{
+	return ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1) & SCTLR_ELx_M;
+}
+
+static u16 pvm_guest_asid(struct kvm_vcpu *vcpu, u64 tcr)
+{
+	u64 ttbr = ctxt_sys_reg(&vcpu->arch.ctxt,
+			       (tcr & TCR_A1) ? TTBR1_EL1 : TTBR0_EL1);
+	u16 asid = FIELD_GET(TTBRx_EL1_ASID_MASK, ttbr);
+
+	return (tcr & TCR_ASID16) ? asid : asid & 0xff;
+}
+
+static void pvm_put_mmu(struct kvm_pvm_mmu *mmu)
+{
+	if (WARN_ON_ONCE(!mmu->active))
+		return;
+	mmu->active--;
+}
+
+static bool pvm_user_va_bits_valid(u64 tcr)
+{
+	unsigned int va_bits = 64 - FIELD_GET(TCR_T0SZ_MASK, tcr);
+
+	return va_bits >= PVM_SHADOW_S1_MIN_VA_BITS && va_bits <= PVM_GUEST_S1_MAX_VA_BITS;
+}
+
+static bool pvm_user_key_matches(struct kvm_pvm_mmu *mmu, u64 ttbr0,
+				 u64 tcr, u64 sctlr, u64 mair, u16 asid)
+{
+	return (mmu->ttbr0 & TTBRx_EL1_BADDR) ==
+	       (ttbr0 & TTBRx_EL1_BADDR) && mmu->tcr == tcr &&
+	       mmu->sctlr == sctlr && mmu->mair == mair && mmu->asid == asid;
+}
+
+static bool pvm_cached_contexts_match(struct kvm_vcpu *vcpu)
+{
+	u64 tcr = ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1);
+	bool matches;
+
+	read_lock(&vcpu->kvm->mmu_lock);
+	if (vcpu->kvm->arch.invalidating)
+		matches = false;
+	else if (!kvm_pvm_vcpu_mmu_enabled(vcpu) || !pvm_user_va_bits_valid(tcr))
+		matches = !vcpu->arch.suser_mmu;
+	else
+		matches = vcpu->arch.suser_mmu && vcpu->arch.suser_mmu->used &&
+			  pvm_user_key_matches(vcpu->arch.suser_mmu,
+					       ctxt_sys_reg(&vcpu->arch.ctxt, TTBR0_EL1), tcr,
+					       ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1),
+					       ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1),
+					       pvm_guest_asid(vcpu, tcr));
+	read_unlock(&vcpu->kvm->mmu_lock);
+	return matches;
+}
+
+int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block)
+{
+	struct kvm *kvm = vcpu->kvm;
+	struct kvm_arch *arch = &kvm->arch;
+	struct kvm_pvm_mmu *mmu = NULL, *old;
+	u64 ttbr0, tcr, sctlr, mair;
+	u16 asid;
+	unsigned int va_bits;
+	unsigned long seq;
+	size_t i;
+	int ret = 0;
+
+	/* Pins survive scheduling; only a matching, published regime is reusable. */
+	if (pvm_cached_contexts_match(vcpu))
+		return 0;
+
+	ttbr0 = ctxt_sys_reg(&vcpu->arch.ctxt, TTBR0_EL1);
+	tcr = ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1);
+	sctlr = ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1);
+	mair = ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1);
+	asid = pvm_guest_asid(vcpu, tcr);
+	va_bits = min_t(unsigned int, 64 - FIELD_GET(TCR_T0SZ_MASK, tcr),
+			PVM_SHADOW_S1_USER_MAX_VA_BITS);
+
+	write_lock(&kvm->mmu_lock);
+	seq = arch->invalidate_seq;
+	if (arch->invalidating) {
+		ret = -EAGAIN;
+		goto out;
+	}
+	old = vcpu->arch.suser_mmu;
+	if (!kvm_pvm_vcpu_mmu_enabled(vcpu) || !pvm_user_va_bits_valid(tcr)) {
+		vcpu->arch.suser_mmu = NULL;
+		if (old)
+			pvm_put_mmu(old);
+		goto out;
+	}
+
+	for (i = 0; i < arch->suser_mmus_size; i++) {
+		struct kvm_pvm_mmu *candidate = arch->suser_mmus[i];
+
+		if (candidate->used &&
+		    pvm_user_key_matches(candidate, ttbr0, tcr, sctlr, mair, asid)) {
+			mmu = candidate;
+			break;
+		}
+	}
+
+	if (mmu == old && mmu)
+		goto out;
+	if (mmu) {
+		mmu->active++;
+	} else {
+		for (i = 0; i < arch->suser_mmus_size; i++) {
+			size_t index = (arch->suser_mmus_next + i) %
+				       arch->suser_mmus_size;
+
+			if (!arch->suser_mmus[index]->active) {
+				mmu = arch->suser_mmus[index];
+				arch->suser_mmus_next =
+					(index + 1) % arch->suser_mmus_size;
+				break;
+			}
+		}
+		if (!mmu) {
+			ret = -EBUSY;
+			goto out;
+		}
+
+		/* Reserve the context before unmapping can drop mmu_lock. */
+		mmu->used = false;
+		mmu->active++;
+		kvm_stage2_unmap_range(&mmu->mmu, 0,
+				   BIT_ULL(mmu->mmu.pgt->ia_bits), may_block);
+		if (arch->invalidating || arch->invalidate_seq != seq) {
+			pvm_put_mmu(mmu);
+			ret = -EAGAIN;
+			goto out;
+		}
+		mmu->ttbr0 = ttbr0;
+		mmu->tcr = tcr;
+		mmu->sctlr = sctlr;
+		mmu->mair = mair;
+		mmu->asid = asid;
+		mmu->mmu.pgt->ia_bits = va_bits;
+		mmu->mmu.pgt->start_level = (KVM_PGTABLE_LAST_LEVEL + 1) -
+					   PVM_PGTABLE_LEVELS(va_bits);
+		mmu->used = true;
+	}
+
+	vcpu->arch.suser_mmu = mmu;
+	if (old)
+		pvm_put_mmu(old);
+out:
+	write_unlock(&kvm->mmu_lock);
+	return ret;
+}
+
+void kvm_pvm_vcpu_put_mmu(struct kvm_vcpu *vcpu)
+{
+	write_lock(&vcpu->kvm->mmu_lock);
+	if (vcpu->arch.suser_mmu) {
+		pvm_put_mmu(vcpu->arch.suser_mmu);
+		vcpu->arch.suser_mmu = NULL;
+	}
+	write_unlock(&vcpu->kvm->mmu_lock);
 }
 
 void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block)
 {
+	struct kvm_arch *arch = &kvm->arch;
 	size_t i;
 
 	lockdep_assert_held_write(&kvm->mmu_lock);
 	if (!kvm->arch.mmu.pgt)
 		return;
-	for (i = 0; i < kvm->arch.suser_mmus_size; i++)
-		kvm_stage2_unmap_range(&kvm->arch.suser_mmus[i]->mmu, 0,
-				   BIT_ULL(kvm->arch.suser_mmus[i]->mmu.pgt->ia_bits),
-				   may_block);
+	arch->invalidating++;
+	arch->invalidate_seq++;
+	/*
+	 * Unpublished, unpinned contexts have no guest mappings. A context
+	 * being unmapped keeps an active pin even while mmu_lock is dropped,
+	 * so another invalidation must not skip it until withdrawal completes.
+	 */
+	for (i = 0; i < arch->suser_mmus_size; i++) {
+		struct kvm_pvm_mmu *mmu = arch->suser_mmus[i];
+
+		if (!mmu->used && !mmu->active)
+			continue;
+		mmu->used = false;
+		mmu->active++;
+		kvm_stage2_unmap_range(&mmu->mmu, 0,
+				   BIT_ULL(mmu->mmu.pgt->ia_bits), may_block);
+		pvm_put_mmu(mmu);
+	}
 	kvm_stage2_unmap_range(&kvm->arch.mmu, 0, kvm_phys_size(&kvm->arch.mmu), may_block);
+	arch->invalidate_seq++;
+	arch->invalidating--;
 }
diff --git a/arch/arm64/kvm/pvm/mmu.h b/arch/arm64/kvm/pvm/mmu.h
index 3a1a67ab6100..8f4ea9326683 100644
--- a/arch/arm64/kvm/pvm/mmu.h
+++ b/arch/arm64/kvm/pvm/mmu.h
@@ -12,10 +12,20 @@
 /* A shadow translation context and its PVM-specific state. */
 struct kvm_pvm_mmu {
 	struct kvm_s2_mmu mmu;
+	bool used;
+	unsigned int active;
+	u64 ttbr0;
+	u64 tcr;
+	u64 sctlr;
+	u64 mair;
+	u16 asid;
 };
 
 int kvm_pvm_init_vcpu_mmu(struct kvm_vcpu *vcpu);
 void kvm_pvm_destroy_mmu(struct kvm *kvm);
 void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block);
+int kvm_pvm_vcpu_select_mmu(struct kvm_vcpu *vcpu, bool may_block);
+void kvm_pvm_vcpu_put_mmu(struct kvm_vcpu *vcpu);
+bool kvm_pvm_vcpu_mmu_enabled(struct kvm_vcpu *vcpu);
 
 #endif /* __ARM64_KVM_PVM_MMU_H__ */

