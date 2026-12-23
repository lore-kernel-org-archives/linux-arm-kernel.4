Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC349606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fkDlwvAQ;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ulIPrDd1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IV/BK/yanAf2sxFQK+xF73tdavruNptNOWdixSnuy48=; b=fkDlwvAQXCdgly+NULMqOMocYa
	B9BIStWB6kTpxeX3nuYA1Y6CEHObyEzODGLUhLdN9r0EIOVX8H5TKrQGK/tv9jl3gSD9uthJnZZQS
	WZZ8UFUvgPyFzOUlCEAQWqIVO0kuTdurvlJi2g7yS74110cFpjvEaRiJWU/jZkpFUWvgCwQvrJ4QS
	huSh6b4UpYa/YBKpXweTCDVFsrLujIOBpwUzA2a2B9RJuX2W2/BV9A8QR3et6l99vWCI0Lo8edq6i
	hhoX4u0+gu+X2agGXa6zQSK4nBCPHvltsqRd16UqrXR7bxr7Mnvt3DBzvpDJcHvK0KDHWJRH9YxQn
	nV6cRSJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD40-0000000C4s1-3IWP;
	Wed, 23 Dec 2026 03:30:52 +0000
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD3l-0000000C4iV-2Cop
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:30:40 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=IV/BK/yanAf2sxFQK+xF73tdavruNptNOWdixSnuy48=;
	b=ulIPrDd1XwenHTmzGurQWluctuGmEYeU31xzfR8UWwJm32Xm+fIj16OPoRYjbvTLz7v/7XJ9w
	pRqoM2w2IsDumaIl4FXetf3IL+vZEAeK/acTs7zKdJpMTuGwCXrSGZ9dVEac2nDvAGHPnxvwNFP
	XSQ3QINfAh1vMpjB0yykb5g=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXC39fmzpStn;
	Wed, 23 Dec 2026 11:28:43 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 3D5844057F;
	Wed, 23 Dec 2026 11:30:35 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:33 +0800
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
Subject: [RFC PATCH 14/86] KVM: arm64: pvm: Save and clear the host generic authentication key
Date: Wed, 23 Dec 2026 11:28:22 +0800
Message-ID: <20261223032939.2588-15-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193039_538385_D8837E97 
X-CRM114-Status: GOOD (  13.44  )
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

Clearing the address authentication enables in SCTLR_EL1 does not
disable PACGA. The instruction uses APGAKey_EL1 directly (DDI0487M.c
C6.2.305 and J1.2.3.175). A guest could therefore use the host's generic
authentication key even though PVM exposes no PAuth state.

Check the local CPU's ID registers when initializing its KVM context,
even if the host kernel has pointer authentication disabled. Cache
the result per CPU. Reading both registers on every entry and exit
can cause four additional traps to the outer hypervisor per switch.

Save both halves of APGAKey_EL1 and clear them before guest entry.
Restore the host key on normal and panic exits.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_host.h |  1 +
 arch/arm64/kvm/arm.c              | 19 +++++++++++++++++++
 arch/arm64/kvm/hyp/vhe/switch.c   | 12 ++++++++++++
 3 files changed, 32 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index b20bcc18ddb9..e0cef2f375ae 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -840,6 +840,7 @@ struct kvm_host_data {
 #define KVM_HOST_DATA_FLAG_VCPU_IN_HYP_CONTEXT		4
 #define KVM_HOST_DATA_FLAG_L1_VNCR_MAPPED		5
 #define KVM_HOST_DATA_FLAG_HAS_BRBE			6
+#define KVM_HOST_DATA_FLAG_PVM_GENERIC_AUTH		7
 	unsigned long flags;
 
 	struct kvm_cpu_context host_ctxt;
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index fb215004416f..26195955048d 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -2522,11 +2522,30 @@ static void cpu_set_hyp_vector(void)
 		kvm_call_hyp_nvhe(__pkvm_cpu_set_vector, data->slot);
 }
 
+/* PACGA remains executable even when the address-key enables are clear. */
+static bool pvm_has_generic_auth(void)
+{
+	u64 isar1 = read_cpuid(ID_AA64ISAR1_EL1);
+	u64 isar2 = read_cpuid(ID_AA64ISAR2_EL1);
+
+	/* Check hardware even when the host kernel has PAuth disabled. */
+	return SYS_FIELD_GET(ID_AA64ISAR1_EL1, GPA, isar1) ||
+	       SYS_FIELD_GET(ID_AA64ISAR1_EL1, GPI, isar1) ||
+	       SYS_FIELD_GET(ID_AA64ISAR2_EL1, GPA3, isar2);
+}
+
 static void cpu_hyp_init_context(void)
 {
 	kvm_init_host_cpu_context(host_data_ptr(host_ctxt));
 	kvm_init_host_debug_data();
 
+	if (is_pvm_mode()) {
+		if (pvm_has_generic_auth())
+			host_data_set_flag(PVM_GENERIC_AUTH);
+		else
+			host_data_clear_flag(PVM_GENERIC_AUTH);
+	}
+
 	if (!is_kernel_in_hyp_mode() && !is_pvm_mode())
 		cpu_init_hyp_mode();
 }
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 23c128366abd..c60c52eac314 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -23,6 +23,7 @@
 #include <asm/kvm_emulate.h>
 #include <asm/kvm_hyp.h>
 #include <asm/kvm_mmu.h>
+#include <asm/kvm_ptrauth.h>
 #include <asm/fpsimd.h>
 #include <asm/debug-monitors.h>
 #include <asm/processor.h>
@@ -738,6 +739,13 @@ static void __sysreg_save_host_state_pvm(struct kvm_cpu_context *ctxt)
 
 	ctxt_sys_reg(ctxt, SCTLR_EL1) = read_sysreg_el2(SYS_SCTLR);
 	ctxt_sys_reg(ctxt, CPACR_EL1) = read_sysreg_el2(SYS_CPACR);
+
+	if (host_data_test_flag(PVM_GENERIC_AUTH)) {
+		__ptrauth_save_key(ctxt, APGA);
+		/* PVM exposes no PAuth state; never run PACGA with a host key. */
+		write_sysreg_s(0, SYS_APGAKEYLO_EL1);
+		write_sysreg_s(0, SYS_APGAKEYHI_EL1);
+	}
 }
 
 static void __sysreg_restore_host_state_pvm(struct kvm_cpu_context *ctxt)
@@ -746,6 +754,10 @@ static void __sysreg_restore_host_state_pvm(struct kvm_cpu_context *ctxt)
 		return;
 
 	write_sysreg_el2(ctxt_sys_reg(ctxt, CPACR_EL1), SYS_CPACR);
+	if (host_data_test_flag(PVM_GENERIC_AUTH)) {
+		write_sysreg_s(ctxt_sys_reg(ctxt, APGAKEYLO_EL1), SYS_APGAKEYLO_EL1);
+		write_sysreg_s(ctxt_sys_reg(ctxt, APGAKEYHI_EL1), SYS_APGAKEYHI_EL1);
+	}
 }
 
 static void __pvm_load_cpacr(struct kvm_vcpu *vcpu, u64 cpacr)

