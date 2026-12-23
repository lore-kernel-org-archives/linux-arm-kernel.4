Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DDE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fhLpNZIK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Gc8iI0PG;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=aMRuwSxN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iBx6xFQCOrNwCmyRiBtgHE0VWbWDQU6M8qwyKZmE4b4=; b=fhLpNZIKdtZXuh9WP8X4juJ0hV
	WtCeaI0Cm5g1vV2bTqka7rLk49NL/aLFvGNPSJvggxMwwn9ts3J1s3VMJX21hutBHZrQllMxYIpKr
	UfHU84lTplM/SSvaWzuX7iFStvRENat8EhuDHAXtqjJBahzsjPet7HOO2Nt4h97zXBTgCOr9K/lVv
	+D5hosdjdPP+g+D+1Cvx9zLU2BXNmsGGXfS62famqwMcHU6WFM4jvYJSjBo+pUhTvemkRR983LakC
	0F7vLHLxl9bUAqkDAZkleUh33szJ2Zs0f8pGmnzpV4Nf9lDjyFlllRuxaHjG8l5kaTbmRacUaDP4O
	ePHdT5jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDC4-0000000C9tQ-1Ets;
	Wed, 23 Dec 2026 03:39:12 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5p-0000000C6Tg-0Hxa
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:32:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=iBx6xFQCOrNwCmyRiBtgHE0VWbWDQU6M8qwyKZmE4b4=; b=Gc8iI0PGHi6vqP50q08X5LxF+f
	CUvFCePjQslY/CLJmLZ0UYg9o7AzVCNCjcincXdPo2yPHYt9Ggz/VysnJ3fOmF5TB8PNan5W2hrLZ
	9ixHajr+iKZI3aP2+0VTrhVmTUCSTpX7XXVT178kU0HruYA4j/pLgquXlN0cWyaYYxCo/VF+iRtKr
	IvvhCTKPdaTQKYinKaDGN62XbT+sXJC6hF0j9cEn6eOtcjBe5WFzkh8u6JY1TTFA5VCqnJR6E+Lrp
	5c5T+pJe6wCyZK1s4ZJ+ANAV2TbC8gj5Y2sbncG26eE2HphK6IyxNeTOy0vHoSxOsRdgPQVMvjzlD
	0np2USjw==;
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5k-0000000BrnG-0jQB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:42 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=iBx6xFQCOrNwCmyRiBtgHE0VWbWDQU6M8qwyKZmE4b4=;
	b=aMRuwSxNzyFEBKQKNyhi2np9+y1ZBnSMqFUEKBOu0LauwKXAnwExjZzvDdLzDszX5/sThnTmt
	nww/nVJvTI1PmyOrhOees1bQFNvtCejD7NDLrczqcMeIMBcpCJAfvQrwa0HLKNn+DgRt63alVNg
	6mQyTlVxpnH32hAHTI44AqI=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZz2Ywvz1T4Gw;
	Wed, 23 Dec 2026 11:31:07 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id D7D3940561;
	Wed, 23 Dec 2026 11:32:36 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:34 +0800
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
Subject: [RFC PATCH 70/86] KVM: arm64: Share AArch64 exception entry calculations
Date: Wed, 23 Dec 2026 11:29:18 +0800
Message-ID: <20261223032939.2588-71-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033241_292980_8BBCFCC5 
X-CRM114-Status: GOOD (  18.71  )
X-Spam-Score: -2.5 (--)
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

From: Yuyi Hu <huyuyi1@huawei.com>

Delivering an SVC in the PVM run loop requires the same vector offset
and entry PSTATE as enter_exception64(). Factor out both calculations
so the two paths can share the exception entry rules. Leave the
exception register reads and writes in enter_exception64().

Signed-off-by: Yuyi Hu <huyuyi1@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/exception.c             | 71 +---------------------
 arch/arm64/kvm/hyp/include/hyp/adjust_pc.h | 71 ++++++++++++++++++++++
 2 files changed, 74 insertions(+), 68 deletions(-)

diff --git a/arch/arm64/kvm/hyp/exception.c b/arch/arm64/kvm/hyp/exception.c
index f8b69fc011fd..f22c5345df85 100644
--- a/arch/arm64/kvm/hyp/exception.c
+++ b/arch/arm64/kvm/hyp/exception.c
@@ -54,35 +54,15 @@ static void __vcpu_write_spsr_und(struct kvm_vcpu *vcpu, u64 val)
  * and PSTATE into ELR and SPSR respectively, and compute the new PC/PSTATE.
  * The EL passed to this function *must* be a non-secure, privileged mode with
  * bit 0 being set (PSTATE.SP == 1).
- *
- * When an exception is taken, most PSTATE fields are left unchanged in the
- * handler. However, some are explicitly overridden (e.g. M[4:0]). Luckily all
- * of the inherited bits have the same position in the AArch64/AArch32 SPSR_ELx
- * layouts, so we don't need to shuffle these for exceptions from AArch32 EL0.
- *
- * For the SPSR_ELx layout for AArch64, see ARM DDI 0487E.a page C5-429.
- * For the SPSR_ELx layout for AArch32, see ARM DDI 0487E.a page C5-426.
- *
- * Here we manipulate the fields in order of the AArch64 SPSR_ELx layout, from
- * MSB to LSB.
  */
 static void enter_exception64(struct kvm_vcpu *vcpu, unsigned long target_mode,
 			      enum exception_type type)
 {
-	unsigned long sctlr, vbar, old, new, mode;
-	struct kvm *kvm;
+	unsigned long sctlr, vbar, old, mode;
 	u64 exc_offset;
 
 	mode = *vcpu_cpsr(vcpu) & (PSR_MODE_MASK | PSR_MODE32_BIT);
-
-	if      (mode == target_mode)
-		exc_offset = CURRENT_EL_SP_ELx_VECTOR;
-	else if ((mode | PSR_MODE_THREAD_BIT) == target_mode)
-		exc_offset = CURRENT_EL_SP_EL0_VECTOR;
-	else if (!(mode & PSR_MODE32_BIT))
-		exc_offset = LOWER_EL_AArch64_VECTOR;
-	else
-		exc_offset = LOWER_EL_AArch32_VECTOR;
+	exc_offset = kvm_exception64_offset(mode, target_mode);
 
 	switch (target_mode) {
 	case PSR_MODE_EL1h:
@@ -103,52 +83,7 @@ static void enter_exception64(struct kvm_vcpu *vcpu, unsigned long target_mode,
 	*vcpu_pc(vcpu) = vbar + exc_offset + type;
 
 	old = *vcpu_cpsr(vcpu);
-	new = 0;
-
-	new |= (old & PSR_N_BIT);
-	new |= (old & PSR_Z_BIT);
-	new |= (old & PSR_C_BIT);
-	new |= (old & PSR_V_BIT);
-
-	kvm = vcpu_get_kvm(vcpu);
-	if (kvm && kvm_has_mte(kvm))
-		new |= PSR_TCO_BIT;
-	vcpu_put_kvm(vcpu, kvm);
-
-	new |= (old & PSR_DIT_BIT);
-
-	// PSTATE.UAO is set to zero upon any exception to AArch64
-	// See ARM DDI 0487E.a, page D5-2579.
-
-	// PSTATE.PAN is unchanged unless SCTLR_ELx.SPAN == 0b0
-	// SCTLR_ELx.SPAN is RES1 when ARMv8.1-PAN is not implemented
-	// See ARM DDI 0487E.a, page D5-2578.
-	new |= (old & PSR_PAN_BIT);
-	if (!(sctlr & SCTLR_EL1_SPAN))
-		new |= PSR_PAN_BIT;
-
-	// PSTATE.SS is set to zero upon any exception to AArch64
-	// See ARM DDI 0487E.a, page D2-2452.
-
-	// PSTATE.IL is set to zero upon any exception to AArch64
-	// See ARM DDI 0487E.a, page D1-2306.
-
-	// PSTATE.SSBS is set to SCTLR_ELx.DSSBS upon any exception to AArch64
-	// See ARM DDI 0487E.a, page D13-3258
-	if (sctlr & SCTLR_ELx_DSSBS)
-		new |= PSR_SSBS_BIT;
-
-	// PSTATE.BTYPE is set to zero upon any exception to AArch64
-	// See ARM DDI 0487E.a, pages D1-2293 to D1-2294.
-
-	new |= PSR_D_BIT;
-	new |= PSR_A_BIT;
-	new |= PSR_I_BIT;
-	new |= PSR_F_BIT;
-
-	new |= target_mode;
-
-	*vcpu_cpsr(vcpu) = new;
+	*vcpu_cpsr(vcpu) = kvm_exception64_pstate(vcpu, old, sctlr, target_mode);
 	__vcpu_write_spsr(vcpu, target_mode, old);
 }
 
diff --git a/arch/arm64/kvm/hyp/include/hyp/adjust_pc.h b/arch/arm64/kvm/hyp/include/hyp/adjust_pc.h
index 71669364911f..292dc7c53b1c 100644
--- a/arch/arm64/kvm/hyp/include/hyp/adjust_pc.h
+++ b/arch/arm64/kvm/hyp/include/hyp/adjust_pc.h
@@ -12,6 +12,7 @@
 
 #include <asm/kvm_emulate.h>
 #include <asm/kvm_host.h>
+#include <asm/kvm_mmu.h>
 
 #ifdef __KVM_NVHE_HYPERVISOR__
 #include <nvhe/pkvm.h>
@@ -69,6 +70,76 @@ static inline void __kvm_skip_instr(struct kvm_vcpu *vcpu)
 	write_sysreg_el2(*vcpu_pc(vcpu), SYS_ELR);
 }
 
+/*
+ * Vector offset for an exception taken from @mode to @target_mode, which
+ * must be a privileged mode with PSTATE.SP == 1.
+ */
+static inline u64 kvm_exception64_offset(unsigned long mode,
+					 unsigned long target_mode)
+{
+	if (mode == target_mode)
+		return CURRENT_EL_SP_ELx_VECTOR;
+	if ((mode | PSR_MODE_THREAD_BIT) == target_mode)
+		return CURRENT_EL_SP_EL0_VECTOR;
+	if (!(mode & PSR_MODE32_BIT))
+		return LOWER_EL_AArch64_VECTOR;
+	return LOWER_EL_AArch32_VECTOR;
+}
+
+static inline u64 kvm_exception64_pstate(struct kvm_vcpu *vcpu, u64 old,
+					 u64 sctlr, unsigned long target_mode)
+{
+	u64 new;
+	struct kvm *kvm;
+
+	new = 0;
+
+	new |= (old & PSR_N_BIT);
+	new |= (old & PSR_Z_BIT);
+	new |= (old & PSR_C_BIT);
+	new |= (old & PSR_V_BIT);
+
+	kvm = vcpu_get_kvm(vcpu);
+	if (kvm && kvm_has_mte(kvm))
+		new |= PSR_TCO_BIT;
+	vcpu_put_kvm(vcpu, kvm);
+
+	new |= (old & PSR_DIT_BIT);
+
+	// PSTATE.UAO is set to zero upon any exception to AArch64
+	// See ARM DDI 0487E.a, page D5-2579.
+
+	// PSTATE.PAN is unchanged unless SCTLR_ELx.SPAN == 0b0
+	// SCTLR_ELx.SPAN is RES1 when ARMv8.1-PAN is not implemented
+	// See ARM DDI 0487E.a, page D5-2578.
+	new |= (old & PSR_PAN_BIT);
+	if (!(sctlr & SCTLR_EL1_SPAN))
+		new |= PSR_PAN_BIT;
+
+	// PSTATE.SS is set to zero upon any exception to AArch64
+	// See ARM DDI 0487E.a, page D2-2452.
+
+	// PSTATE.IL is set to zero upon any exception to AArch64
+	// See ARM DDI 0487E.a, page D1-2306.
+
+	// PSTATE.SSBS is set to SCTLR_ELx.DSSBS upon any exception to AArch64
+	// See ARM DDI 0487E.a, page D13-3258
+	if (sctlr & SCTLR_ELx_DSSBS)
+		new |= PSR_SSBS_BIT;
+
+	// PSTATE.BTYPE is set to zero upon any exception to AArch64
+	// See ARM DDI 0487E.a, pages D1-2293 to D1-2294.
+
+	new |= PSR_D_BIT;
+	new |= PSR_A_BIT;
+	new |= PSR_I_BIT;
+	new |= PSR_F_BIT;
+
+	new |= target_mode;
+
+	return new;
+}
+
 /*
  * Skip an instruction while host sysregs are live.
  * Assumes host is always 64-bit.

