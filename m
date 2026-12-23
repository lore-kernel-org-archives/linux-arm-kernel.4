Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0835606A684
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wbhl64w+;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ocVwH69n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jIiS5EUBt/ruaAxp3ruNFLSnhzphov3hIXu2leReTpE=; b=Wbhl64w+OuKBujFlweoJHb4ocf
	HUZufcaOw05Zj22ExiaesGzIWm2WyORlco+wv2cek/rQXbCcrTGMcAkhFt9tfgyHf90d5dRFtzJZh
	ky80NMlbVIfpp7ja7b1LNQyGTAcMdTepIvNbRBytARPxMJ2AP/wBOY06CG2k7FRg2I1E+XBF+1GCH
	4J7vdKCbUC4LmK4weY1DZOnZRWH5T+BSO6pjQeBMMUyKJpnzmrJiBq5Qt8nW25DHpDi/OF+xCMSJK
	DwxNhSoDCrmo3GjxFlBf4uaqfe5A2ZaGqlTWKP6amCvgt/mgNE/H6CtDrHG/XiCBWH14UEhvkeeUY
	mk0uhOxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCu-0000000CApS-3A3k;
	Wed, 23 Dec 2026 03:40:04 +0000
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5Y-0000000C6Mc-01d6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:39 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=jIiS5EUBt/ruaAxp3ruNFLSnhzphov3hIXu2leReTpE=;
	b=ocVwH69nMEeoSK8tB8Fj2ThF1l5zUMNPEKr5w9dXdPv+V0DU3OWYVG0ys/IekhL+crNw3u3UX
	qTHc9b775f81BveTbLSsKfPVwCu6FiHiFJjqGvNJcWy4Zjm4CfwJjqL1dIRR2YuP6H7BWbwXiiL
	+4ijr8E27c5+CzS0mqNnG+o=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZh2ZtHz12LgT;
	Wed, 23 Dec 2026 11:30:52 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id EE4F4202E6;
	Wed, 23 Dec 2026 11:32:25 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:23 +0800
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
Subject: [RFC PATCH 65/86] KVM: arm64: pvm: Limit guest features to the EL1 execution model
Date: Wed, 23 Dec 2026 11:29:13 +0800
Message-ID: <20261223032939.2588-66-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193228_403796_9CCCB4FB 
X-CRM114-Status: GOOD (  13.79  )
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

PVM does not switch the guest's SVE state or pointer authentication
keys. Hide both features and PMUv3 from userspace. Exclude them,
AArch32 and nested EL2 from vCPU initialization. Reject attempts to
enable MTE for the VM.

Limit PSTATE restores to AArch64 EL0t and EL1h. Saved values of PSTATE
and SPSR_EL1 can carry a physical branch type. Accept these values and
clear BTYPE, as the guest lacks FEAT_BTI.

PVM cannot provide guest debug exits. Hide guest debug resources and
reject KVM_SET_GUEST_DEBUG before changing vCPU state. Also hide
userspace IRQ reporting.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_host.h |  2 +-
 arch/arm64/kvm/arm.c              | 32 +++++++++++++++----------------
 arch/arm64/kvm/guest.c            | 15 +++++++++++++--
 3 files changed, 30 insertions(+), 19 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 30a82c883a2f..b90c4717d846 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -1642,7 +1642,7 @@ void kvm_arch_finish_dirty_log(struct kvm *kvm,
 	 test_bit(KVM_ARCH_FLAG_MTE_ENABLED, &(kvm)->arch.flags))
 
 #define kvm_supports_32bit_el0()				\
-	(system_supports_32bit_el0() &&				\
+	(!is_pvm_mode() && system_supports_32bit_el0() &&		\
 	 !static_branch_unlikely(&arm64_mismatched_32bit_el0))
 
 #define kvm_vm_has_ran_once(kvm)					\
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 89e6d0eed343..e9e0cbc5c026 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -171,7 +171,7 @@ int kvm_vm_ioctl_enable_cap(struct kvm *kvm,
 		int bkt;
 
 		guard(mutex)(&kvm->lock);
-		if (!system_supports_mte() || kvm->created_vcpus)
+		if (!system_supports_mte() || is_pvm_mode() || kvm->created_vcpus)
 			break;
 
 		r = 0;
@@ -455,7 +455,6 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_ARM_IRQ_LINE_LAYOUT_2:
 	case KVM_CAP_ARM_NISV_TO_USER:
 	case KVM_CAP_ARM_INJECT_EXT_DABT:
-	case KVM_CAP_SET_GUEST_DEBUG:
 	case KVM_CAP_VCPU_ATTRIBUTES:
 	case KVM_CAP_PTP_KVM:
 	case KVM_CAP_ARM_SYSTEM_SUSPEND:
@@ -465,10 +464,11 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 		r = 1;
 		break;
 	case KVM_CAP_PRE_FAULT_MEMORY:
+	case KVM_CAP_SET_GUEST_DEBUG:
 		r = !is_pvm_mode();
 		break;
 	case KVM_CAP_SET_GUEST_DEBUG2:
-		return KVM_GUESTDBG_VALID_MASK;
+		return is_pvm_mode() ? 0 : KVM_GUESTDBG_VALID_MASK;
 	case KVM_CAP_COUNTER_OFFSET:
 	case KVM_CAP_ARM_SET_DEVICE_ADDR:
 		r = 1;
@@ -501,16 +501,16 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 		 * 1: EL1_VTIMER, EL1_PTIMER, and PMU.
 		 * (bump this number if adding more devices)
 		 */
-		r = 1;
+		r = !is_pvm_mode();
 		break;
 	case KVM_CAP_ARM_MTE:
-		r = system_supports_mte();
+		r = system_supports_mte() && !is_pvm_mode();
 		break;
 	case KVM_CAP_STEAL_TIME:
 		r = kvm_arm_pvtime_supported(kvm);
 		break;
 	case KVM_CAP_ARM_EL1_32BIT:
-		r = cpus_have_final_cap(ARM64_HAS_32BIT_EL1);
+		r = cpus_have_final_cap(ARM64_HAS_32BIT_EL1) && !is_pvm_mode();
 		break;
 	case KVM_CAP_ARM_EL2:
 		r = cpus_have_final_cap(ARM64_HAS_NESTED_VIRT);
@@ -519,14 +519,14 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 		r = cpus_have_final_cap(ARM64_HAS_HCR_NV1);
 		break;
 	case KVM_CAP_GUEST_DEBUG_HW_BPS:
-		r = get_num_brps();
+		r = is_pvm_mode() ? 0 : get_num_brps();
 		break;
 	case KVM_CAP_GUEST_DEBUG_HW_WPS:
-		r = get_num_wrps();
+		r = is_pvm_mode() ? 0 : get_num_wrps();
 		break;
 	case KVM_CAP_ARM_PMU_V3:
 	case KVM_CAP_ARM_PMU_V3_STRICT:
-		r = kvm_supports_guest_pmuv3();
+		r = !is_pvm_mode() && kvm_supports_guest_pmuv3();
 		break;
 	case KVM_CAP_ARM_INJECT_SERROR_ESR:
 		r = cpus_have_final_cap(ARM64_HAS_RAS_EXTN);
@@ -535,11 +535,11 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 		r = get_kvm_ipa_limit();
 		break;
 	case KVM_CAP_ARM_SVE:
-		r = system_supports_sve();
+		r = system_supports_sve() && !is_pvm_mode();
 		break;
 	case KVM_CAP_ARM_PTRAUTH_ADDRESS:
 	case KVM_CAP_ARM_PTRAUTH_GENERIC:
-		r = kvm_has_full_ptr_auth();
+		r = kvm_has_full_ptr_auth() && !is_pvm_mode();
 		break;
 	case KVM_CAP_ARM_EAGER_SPLIT_CHUNK_SIZE:
 		if (kvm)
@@ -1801,23 +1801,23 @@ static unsigned long system_supported_vcpu_features(struct kvm_vcpu *vcpu)
 	if (vcpu->kvm->arch.vm_flavor == VM_PROTECTED_PKVM)
 		kvm_pkvm_vcpu_allowed_features(vcpu->kvm, &features);
 
-	if (!cpus_have_final_cap(ARM64_HAS_32BIT_EL1))
+	if (!cpus_have_final_cap(ARM64_HAS_32BIT_EL1) || is_pvm_mode())
 		clear_bit(KVM_ARM_VCPU_EL1_32BIT, &features);
 
-	if (!kvm_supports_guest_pmuv3()) {
+	if (!kvm_supports_guest_pmuv3() || is_pvm_mode()) {
 		clear_bit(KVM_ARM_VCPU_PMU_V3, &features);
 		clear_bit(KVM_ARM_VCPU_PMU_V3_STRICT, &features);
 	}
 
-	if (!system_supports_sve())
+	if (!system_supports_sve() || is_pvm_mode())
 		clear_bit(KVM_ARM_VCPU_SVE, &features);
 
-	if (!kvm_has_full_ptr_auth()) {
+	if (!kvm_has_full_ptr_auth() || is_pvm_mode()) {
 		clear_bit(KVM_ARM_VCPU_PTRAUTH_ADDRESS, &features);
 		clear_bit(KVM_ARM_VCPU_PTRAUTH_GENERIC, &features);
 	}
 
-	if (!cpus_have_final_cap(ARM64_HAS_NESTED_VIRT))
+	if (!cpus_have_final_cap(ARM64_HAS_NESTED_VIRT) || is_pvm_mode())
 		clear_bit(KVM_ARM_VCPU_HAS_EL2, &features);
 
 	return features;
diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index 878ea4500c5c..df3af91c492a 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -244,7 +244,8 @@ static int set_core_reg(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg)
 		u64 mode = (*(u64 *)valp) & PSR_AA32_MODE_MASK;
 		switch (mode) {
 		case PSR_AA32_MODE_USR:
-			if (!kvm_supports_32bit_el0())
+			/* PVM does not support AArch32, not even at EL0 */
+			if (!kvm_supports_32bit_el0() || is_pvm_mode())
 				return -EINVAL;
 			break;
 		case PSR_AA32_MODE_FIQ:
@@ -261,8 +262,11 @@ static int set_core_reg(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg)
 			if (!vcpu_has_nv(vcpu))
 				return -EINVAL;
 			fallthrough;
-		case PSR_MODE_EL0t:
 		case PSR_MODE_EL1t:
+			if (is_pvm_mode())
+				return -EINVAL;
+			fallthrough;
+		case PSR_MODE_EL0t:
 		case PSR_MODE_EL1h:
 			if (vcpu_el1_is_32bit(vcpu))
 				return -EINVAL;
@@ -273,6 +277,10 @@ static int set_core_reg(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg)
 		}
 	}
 
+	if (is_pvm_mode() && (off == KVM_REG_ARM_CORE_REG(regs.pstate) ||
+			      off == KVM_REG_ARM_CORE_REG(spsr[KVM_SPSR_EL1])))
+		*(u64 *)valp = pvm_sanitize_pstate(*(u64 *)valp);
+
 	memcpy(addr, valp, KVM_REG_SIZE(reg->id));
 
 	if (*vcpu_cpsr(vcpu) & PSR_MODE32_BIT) {
@@ -894,6 +902,9 @@ int kvm_arch_vcpu_ioctl_translate(struct kvm_vcpu *vcpu,
 int kvm_arch_vcpu_ioctl_set_guest_debug(struct kvm_vcpu *vcpu,
 					struct kvm_guest_debug *dbg)
 {
+	if (is_pvm_mode())
+		return -EOPNOTSUPP;
+
 	trace_kvm_set_guest_debug(vcpu, dbg->control);
 
 	/* A protected guest's debug state is not exposed to the host. */

