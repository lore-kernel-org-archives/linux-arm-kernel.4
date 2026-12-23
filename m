Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BFE606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fiW4It7i;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=aec+V+OG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9y/oKsypETG/iQPz/8rO7+PJzX3Jv3tEHIKj1D28MEE=; b=fiW4It7iImkjweRLfcyjxHe+ZL
	RtFVyFciQseIacDD/1c6+8/y2JzpRmOmANYZkA38ANbpymrAIvosT79UoWPVjwRZWrSHFrEehXuqR
	zDZFaWOtenwlUWWLiMapQLx6mQZ1bPGUlw686cd7wnR8INAkC/O746DyNmzxsrB/zVXUwZ7SH0AtB
	89nDZ5tg/twU6tD5L8ifSucNLJ4n7hD/GmF5zqABBbZZWvvGlqb/PN2rdDWkrI2VEoI9e6VIHPy09
	ZZfn9cnO6/+2tr3DcPuNdOkmftZN7pKDlLJxNFtsK8fwspnCI5fpx+HlsRSNdp2xVccSn/pdAhxPH
	/KiMGqPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCn-0000000CAW9-0ofC;
	Wed, 23 Dec 2026 03:39:57 +0000
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD44-0000000C4x9-1Ine
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:00 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=9y/oKsypETG/iQPz/8rO7+PJzX3Jv3tEHIKj1D28MEE=;
	b=aec+V+OG4HJc4MoWXWG9kUVQz/iAyQ6cyQodVSul6vUlkHGbvD2GZ9G9EvzmI5/aV75Jk2wuX
	iGhS2DziIt1LZyP7+5wIDUYcI1dLSoptq5CG24UO9w741xeTtcXNf2ydjYY/KsGZEh5zXAonT7L
	w0FFJ8H06OyQQ5yCsG9BEKw=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXn2zQczRhRy;
	Wed, 23 Dec 2026 11:29:13 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 7788640575;
	Wed, 23 Dec 2026 11:30:50 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:48 +0800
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
Subject: [RFC PATCH 21/86] KVM: arm64: pvm: Deliver pending virtual SErrors at guest entry
Date: Wed, 23 Dec 2026 11:28:29 +0800
Message-ID: <20261223032939.2588-22-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193057_594184_06CA9C45 
X-CRM114-Status: GOOD (  14.50  )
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

An EL1 host cannot rely on hardware to deliver a virtual SError. Commit
any pending PC adjustment or synchronous exception first. Exception
entry sets PSTATE.A, which masks virtual SErrors (Arm ARM, R_WTXBY and
R_MMYBS).

Keep HCR_EL2.VSE set while the guest masks SErrors. Once unmasked, queue
the SError before flushing the virtual interrupt controller and clear
VSE to model exception entry (Arm ARM, R_SYZRH). Share the software
injection path with nested KVM to select the target exception level and
populate the syndrome.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_emulate.h |  1 +
 arch/arm64/kvm/arm.c                 |  4 ++++
 arch/arm64/kvm/inject_fault.c        | 15 +++++++++------
 arch/arm64/kvm/pvm/exception.c       | 13 +++++++++++++
 arch/arm64/kvm/pvm/pvm.h             |  1 +
 5 files changed, 28 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index fd2c62a39132..c1c83bcfb8b1 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -47,6 +47,7 @@ void kvm_skip_instr32(struct kvm_vcpu *vcpu);
 #if ARM64_S390_COMMON == 1
 void kvm_inject_undefined(struct kvm_vcpu *vcpu);
 void kvm_inject_sync(struct kvm_vcpu *vcpu, u64 esr);
+void kvm_inject_serror_sw(struct kvm_vcpu *vcpu, u64 esr);
 int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr);
 int kvm_inject_sea(struct kvm_vcpu *vcpu, bool iabt, u64 addr);
 int kvm_inject_dabt_excl_atomic(struct kvm_vcpu *vcpu, u64 addr);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 26195955048d..1824bd4571f7 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -54,6 +54,7 @@
 
 #include "vgic/vgic.h"
 #include "sys_regs.h"
+#include "pvm/pvm.h"
 
 static enum kvm_mode kvm_mode = KVM_MODE_DEFAULT;
 
@@ -1498,6 +1499,9 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		}
 
 		/* From here onwards, we are commited to entering the guest */
+		if (is_pvm_mode() && unlikely(*vcpu_hcr(vcpu) & HCR_EL2_VSE))
+			kvm_pvm_inject_serror(vcpu);
+
 		kvm_vgic_flush_hwstate(vcpu);
 
 		kvm_pmu_update_vcpu_events(vcpu);
diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
index aa2011cc0d5a..d038496ded78 100644
--- a/arch/arm64/kvm/inject_fault.c
+++ b/arch/arm64/kvm/inject_fault.c
@@ -357,6 +357,14 @@ static bool kvm_serror_undeliverable_at_el2(struct kvm_vcpu *vcpu)
 	return !(vcpu_el2_tge_is_set(vcpu) || vcpu_el2_amo_is_set(vcpu));
 }
 
+/* Software injection must supply the exception class and instruction length. */
+void kvm_inject_serror_sw(struct kvm_vcpu *vcpu, u64 esr)
+{
+	pend_serror_exception(vcpu);
+	esr |= FIELD_PREP(ESR_ELx_EC_MASK, ESR_ELx_EC_SERROR) | ESR_ELx_IL;
+	vcpu_write_sys_reg(vcpu, esr, exception_esr_elx(vcpu));
+}
+
 int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
 {
 	lockdep_assert_held(&vcpu->mutex);
@@ -375,14 +383,9 @@ int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
 	 * nested context with vSErrors enabled, the hardware vSError context
 	 * (i.e. HCR_EL2.VSE, VSESR_EL2, VDISR_EL2) is delegated to the guest
 	 * hypervisor. Otherwise, HCR_EL2.VSE delivers it once it is unmasked.
-	 *
-	 * As we're emulating the SError injection we need to explicitly populate
-	 * ESR_ELx.EC because hardware will not do it on our behalf.
 	 */
 	if (vcpu_has_nv(vcpu) && !serror_is_masked(vcpu)) {
-		pend_serror_exception(vcpu);
-		esr |= FIELD_PREP(ESR_ELx_EC_MASK, ESR_ELx_EC_SERROR) | ESR_ELx_IL;
-		vcpu_write_sys_reg(vcpu, esr, exception_esr_elx(vcpu));
+		kvm_inject_serror_sw(vcpu, esr);
 		return 1;
 	}
 
diff --git a/arch/arm64/kvm/pvm/exception.c b/arch/arm64/kvm/pvm/exception.c
index 17b7fc677dcf..08c90ff126de 100644
--- a/arch/arm64/kvm/pvm/exception.c
+++ b/arch/arm64/kvm/pvm/exception.c
@@ -6,6 +6,7 @@
 
 #include <linux/kvm_host.h>
 
+#include <asm/kvm_asm.h>
 #include <asm/kvm_emulate.h>
 
 #include <pvm/pvm.h>
@@ -29,3 +30,15 @@ void kvm_pvm_emulate_eret(struct kvm_vcpu *vcpu)
 	*vcpu_pc(vcpu) = pvm_eret_pc(&vcpu->arch.ctxt);
 	*vcpu_cpsr(vcpu) = spsr;
 }
+
+/* PVM has no hardware to deliver a pending HCR_EL2.VSE on entry. */
+void kvm_pvm_inject_serror(struct kvm_vcpu *vcpu)
+{
+	/* Retire the previous instruction or take its synchronous exception. */
+	__kvm_adjust_pc(vcpu);
+	if (*vcpu_cpsr(vcpu) & PSR_A_BIT)
+		return;
+
+	kvm_inject_serror_sw(vcpu, vcpu_get_vsesr(vcpu));
+	clear_bit(__ffs(HCR_EL2_VSE), vcpu_hcr(vcpu));
+}
diff --git a/arch/arm64/kvm/pvm/pvm.h b/arch/arm64/kvm/pvm/pvm.h
index 343b84633182..6067c3416b8e 100644
--- a/arch/arm64/kvm/pvm/pvm.h
+++ b/arch/arm64/kvm/pvm/pvm.h
@@ -9,5 +9,6 @@
 #include <linux/kvm_host.h>
 
 void kvm_pvm_emulate_eret(struct kvm_vcpu *vcpu);
+void kvm_pvm_inject_serror(struct kvm_vcpu *vcpu);
 
 #endif /* __ARM64_KVM_PVM_H */

