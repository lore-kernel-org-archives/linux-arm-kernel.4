Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F01606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gx+Nu5JI;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=BgWr/DqX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hDXH+fvr1j45tmleB06f3pXWkgseDw2r/iNKKYQ/mHE=; b=Gx+Nu5JItUq3y9izSlXuLGlmIh
	YfVoSvV3YzeD/SL8vZuf7YdDwTy48lXe3xiwZyBw24Ad6wpHHV2ej+V4BY33sFDvA2K+V7sgDPKqf
	Zg2AEepR8z+NM6ZIi3MY7yjrctZJv/cxsX8Psmhw84wTbrG0YuigFDUqro/y8CvJBqrJKsh9MELr7
	ffcSdHiwKQUExdQJV9RUhAuVm6tMFKHVFm4mTfJXt3ZSZa0maRFEoAcuXduu9iCOzeiECdEjPHi3L
	1NyZ9psp8F2t3FhYpDX8vBggROblM7vxz4fzj7epMwOlyakKePRYGrC8P8RZeWXVMWKLx1pZssby1
	fPD/S5Og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCn-0000000CAVO-04Q0;
	Wed, 23 Dec 2026 03:39:57 +0000
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD44-0000000C4yS-3Dwf
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:00 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=hDXH+fvr1j45tmleB06f3pXWkgseDw2r/iNKKYQ/mHE=;
	b=BgWr/DqX4o0K4Ut2nA4kiNd928+sxCmbzOhMfEX0TqOgEJ97mwBCqplTHDGtjAMbWxkIk/BhY
	mTcsTI8GAV9vpKmlW/+XPfEHif2EmzLiZ3qC7BfD3tlGH5L/pSRPiqAVA2Eu9ftPiPkuwDa52hV
	WreML/5DAPxMbe/mH3opoP0=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXs5SmSzRhRy;
	Wed, 23 Dec 2026 11:29:17 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id D19A74057A;
	Wed, 23 Dec 2026 11:30:54 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:52 +0800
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
Subject: [RFC PATCH 23/86] KVM: arm64: pvm: Emulate EL1 exception state registers
Date: Wed, 23 Dec 2026 11:28:31 +0800
Message-ID: <20261223032939.2588-24-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193057_579226_538451D2 
X-CRM114-Status: GOOD (  13.62  )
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

A guest exception handler can change the return PC or PSTATE before
ERET. Let it read and update the saved ELR_EL1 and SPSR_EL1 used by
the emulated return. Emulate ESR_EL1, FAR_EL1 and VBAR_EL1 from the
vCPU context as well.

Ignore guest writes to SPSR_EL1.BTYPE so that reads and emulated
ERET see zero, as required without FEAT_BTI (DDI0487M.c C5.2.21).

KVM computes the vector address from the saved VBAR_EL1. Mask its RES0
bits [10:0] on guest writes and userspace restore so they cannot
change that address (DDI0487M.c D24.2.213).

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 44 ++++++++++++++++++++++++++++++++-------
 1 file changed, 37 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 35ab7bf4a9c9..24c946149e9d 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -539,6 +539,28 @@ static bool access_rw(struct kvm_vcpu *vcpu,
 	return true;
 }
 
+static int set_vbar(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
+		    u64 val)
+{
+	/* Only bits [63:11] form the guest's exception vector base. */
+	if (is_pvm_mode())
+		val &= GENMASK_ULL(63, 11);
+
+	__vcpu_assign_sys_reg(vcpu, r->reg, val);
+	return 0;
+}
+
+static bool pvm_access_vbar(struct kvm_vcpu *vcpu,
+			    struct sys_reg_params *p,
+			    const struct sys_reg_desc *r)
+{
+	if (!p->is_write)
+		return access_rw(vcpu, p, r);
+
+	set_vbar(vcpu, r, p->regval);
+	return true;
+}
+
 /*
  * See note at ARMv7 ARM B1.14.4 (TL;DR: S/W ops are not easily virtualized).
  */
@@ -2874,10 +2896,13 @@ static bool access_spsr(struct kvm_vcpu *vcpu,
 			struct sys_reg_params *p,
 			const struct sys_reg_desc *r)
 {
-	if (p->is_write)
+	if (p->is_write) {
+		if (is_pvm_mode())
+			p->regval = pvm_sanitize_pstate(p->regval);
 		__vcpu_assign_sys_reg(vcpu, SPSR_EL1, p->regval);
-	else
+	} else {
 		p->regval = __vcpu_sys_reg(vcpu, SPSR_EL1);
+	}
 
 	return true;
 }
@@ -3499,14 +3524,17 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	PTRAUTH_KEY(APDB),
 	PTRAUTH_KEY(APGA),
 
-	{ SYS_DESC(SYS_SPSR_EL1), access_spsr},
-	{ SYS_DESC(SYS_ELR_EL1), access_elr},
+	{ SYS_DESC(SYS_SPSR_EL1), access_spsr,
+	  .pvm_access = access_spsr },
+	{ SYS_DESC(SYS_ELR_EL1), access_elr,
+	  .pvm_access = access_elr },
 
 	{ SYS_DESC(SYS_ICC_PMR_EL1), undef_access },
 
 	{ SYS_DESC(SYS_AFSR0_EL1), access_vm_reg, reset_unknown, AFSR0_EL1 },
 	{ SYS_DESC(SYS_AFSR1_EL1), access_vm_reg, reset_unknown, AFSR1_EL1 },
-	{ SYS_DESC(SYS_ESR_EL1), access_vm_reg, reset_unknown, ESR_EL1 },
+	{ SYS_DESC(SYS_ESR_EL1), access_vm_reg, reset_unknown, ESR_EL1,
+	  .pvm_access = access_rw },
 
 	{ SYS_DESC(SYS_ERRIDR_EL1), access_ras },
 	{ SYS_DESC(SYS_ERRSELR_EL1), access_ras },
@@ -3525,7 +3553,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	MTE_REG(TFSR_EL1),
 	MTE_REG(TFSRE0_EL1),
 
-	{ SYS_DESC(SYS_FAR_EL1), access_vm_reg, reset_unknown, FAR_EL1 },
+	{ SYS_DESC(SYS_FAR_EL1), access_vm_reg, reset_unknown, FAR_EL1,
+	  .pvm_access = access_rw },
 	{ SYS_DESC(SYS_PAR_EL1), NULL, reset_unknown, PAR_EL1 },
 
 	{ SYS_DESC(SYS_PMSCR_EL1), undef_access },
@@ -3571,7 +3600,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	{ SYS_DESC(SYS_MPAM0_EL1), undef_access },
 	{ SYS_DESC(SYS_MPAMSM_EL1), undef_access },
 
-	{ SYS_DESC(SYS_VBAR_EL1), access_rw, reset_val, VBAR_EL1, 0 },
+	{ SYS_DESC(SYS_VBAR_EL1), access_rw, reset_val, VBAR_EL1, 0,
+	  .set_user = set_vbar, .pvm_access = pvm_access_vbar },
 	{ SYS_DESC(SYS_DISR_EL1), NULL, reset_val, DISR_EL1, 0 },
 
 	{ SYS_DESC(SYS_ICC_IAR0_EL1), undef_access },

