Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B076606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d7BRb+kW;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=RrmaNwOY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v1sgBCdAAXuV+cE7oqyPeLU2AH/31h1+Y4IWv0BT6qA=; b=d7BRb+kWnW7SyKNDf0ZYg8oIyF
	BtSQDmhFNHxaQ9eTQBRUPOGE6YqqZ1uKLffIy0Zxs9x2GaKisrTcqPsWKzHRvLtUnITEJvfkR0TIC
	aD7tz6EuIXQiFmO+rGgknO9T4c/63gqPbj0CtNdGD7T/+LWqW8huq3CN0/FxGrDNVlgEUKJwOSlLv
	1QQxoeupztuCwO+5em8QWVWQZVIuC8ypGywVuPpjaItuhrKgEzOvg8L0Ko53p0atsgVZ3/+wNtOdE
	8+r6jqufPxB8tAV8Q3kbNWs7u0RX0gC9dFrPfzErW88HbmqwhZp3qlvGSv/cfP14fP2c6ji4jHXUg
	BmIqPRGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCn-0000000CAWo-1iIG;
	Wed, 23 Dec 2026 03:39:57 +0000
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD47-0000000C513-0E8V
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:02 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=v1sgBCdAAXuV+cE7oqyPeLU2AH/31h1+Y4IWv0BT6qA=;
	b=RrmaNwOYe39E3f6oNqTPyjlKdQIbPoA7X01XevZwMgzNxvTrXEzl2I5Nf0BhWgPM4AV/xBm1v
	SAWTwkFZX60UkR8xhRifV2Xn6XFxLSsxW7Sgvcls4KT4cOe3rA5G6BZkj4SgQWWqhdDHLmPrmX0
	SDmNOhohNxc7uIEMNDI6gcM=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXX2FYfzcZyR;
	Wed, 23 Dec 2026 11:29:00 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 0B0144057F;
	Wed, 23 Dec 2026 11:30:57 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:54 +0800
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
Subject: [RFC PATCH 24/86] KVM: arm64: pvm: Emulate CurrentEL, SPSel and SP_EL0
Date: Wed, 23 Dec 2026 11:28:32 +0800
Message-ID: <20261223032939.2588-25-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193059_443234_C13EAA16 
X-CRM114-Status: GOOD (  16.93  )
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

The guest kernel executes at physical EL0 but expects to see EL1 and to
use its own kernel stack. Return EL1 for CurrentEL and keep SP_EL0 in
the vCPU register context.

PVM supports EL1h as the only guest kernel mode. Report SPSel as one and
inject UNDEF for attempts to select SP_EL0, whether the write uses a
register or an immediate.

MSR SPSel, #imm sets PSTATE.SP from bit 0 of the immediate (DDI0487M.c
C6.2.288). Ignore CRm[3:1] when looking up the instruction so that all
encodings with the same CRm[0] select the same stack pointer.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/include/asm/kvm_emulate.h |  5 ++
 arch/arm64/include/asm/sysreg.h      |  6 +++
 arch/arm64/kvm/pvm/exception.c       |  5 ++
 arch/arm64/kvm/sys_regs.c            | 72 ++++++++++++++++++++++++++++
 4 files changed, 88 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index ded6bd7ce40b..549b035b9c78 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -250,6 +250,11 @@ static __always_inline void kvm_write_guest_pstate(u64 pstate)
 	write_sysreg_el2(pstate, SYS_SPSR);
 }
 
+static __always_inline unsigned long *vcpu_sp(const struct kvm_vcpu *vcpu)
+{
+	return (unsigned long *)&vcpu->arch.ctxt.regs.sp;
+}
+
 static __always_inline bool vcpu_mode_is_32bit(const struct kvm_vcpu *vcpu)
 {
 	return !!(*vcpu_cpsr(vcpu) & PSR_MODE32_BIT);
diff --git a/arch/arm64/include/asm/sysreg.h b/arch/arm64/include/asm/sysreg.h
index e3b60ee03023..143b65e176b9 100644
--- a/arch/arm64/include/asm/sysreg.h
+++ b/arch/arm64/include/asm/sysreg.h
@@ -180,6 +180,12 @@
 #define SYS_SVCR_SMSTART_SM_EL0		sys_reg(0, 3, 4, 3, 3)
 #define SYS_SVCR_SMSTOP_SMZA_EL0	sys_reg(0, 3, 4, 6, 3)
 
+#define SYS_SPSel_EL0			sys_reg(0, 0, 4, 0, 5)
+#define SYS_SPSel_EL1			sys_reg(0, 0, 4, 1, 5)
+#define SYS_SP_EL0			sys_reg(3, 0, 4, 1, 0)
+#define SYS_SPSel			sys_reg(3, 0, 4, 2, 0)
+#define SYS_CurrentEL			sys_reg(3, 0, 4, 2, 2)
+
 #define SYS_DBGBVRn_EL1(n)		sys_reg(2, 0, 0, n, 4)
 #define SYS_DBGBCRn_EL1(n)		sys_reg(2, 0, 0, n, 5)
 #define SYS_DBGWVRn_EL1(n)		sys_reg(2, 0, 0, n, 6)
diff --git a/arch/arm64/kvm/pvm/exception.c b/arch/arm64/kvm/pvm/exception.c
index 1065d195b38a..7a5877e4eee4 100644
--- a/arch/arm64/kvm/pvm/exception.c
+++ b/arch/arm64/kvm/pvm/exception.c
@@ -20,6 +20,11 @@ int kvm_pvm_emulate_sysreg(struct kvm_vcpu *vcpu, u32 insn)
 
 	sysreg = (u32)aarch64_insn_decode_immediate(AARCH64_INSN_IMM_16,
 						    insn) << 5;
+
+	/* MSR (immediate) to SPSel uses only CRm[0]. */
+	if ((sysreg & ~(CRm_mask << CRm_shift)) == SYS_SPSel_EL0)
+		sysreg &= ~(GENMASK(3, 1) << CRm_shift);
+
 	rt = aarch64_insn_decode_register(AARCH64_INSN_REGTYPE_RT, insn);
 	esr = ESR_ELx_IL | (ESR_ELx_EC_SYS64 << ESR_ELx_EC_SHIFT) |
 	      sysreg_to_esr_sys64_iss(sysreg) |
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 24c946149e9d..5b64f3cc0874 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2880,6 +2880,55 @@ static bool access_sp_el1(struct kvm_vcpu *vcpu,
 	return true;
 }
 
+static bool access_currentel(struct kvm_vcpu *vcpu,
+			     struct sys_reg_params *p,
+			     const struct sys_reg_desc *r)
+{
+	if (p->is_write)
+		return write_to_read_only(vcpu, p, r);
+
+	p->regval = CurrentEL_EL1;
+	return true;
+}
+
+static bool access_spsel(struct kvm_vcpu *vcpu,
+			 struct sys_reg_params *p,
+			 const struct sys_reg_desc *r)
+{
+	u64 spsel;
+
+	/* The guest kernel always runs in EL1h, see below. */
+	if (!p->is_write) {
+		p->regval = 1;
+		return true;
+	}
+
+	switch (reg_to_encoding(r)) {
+	case SYS_SPSel_EL0:
+		spsel = 0;
+		break;
+	case SYS_SPSel_EL1:
+		spsel = 1;
+		break;
+	default:
+		spsel = p->regval & 1;
+		break;
+	}
+
+	/*
+	 * PVM does not support EL1t: the guest kernel always runs on its
+	 * SP_EL1, and the only other mode PVM tracks, EL0t, would mark the
+	 * kernel as its own userspace.  Refuse SPSel = 0 instead of disguising
+	 * EL1t as EL0t; SPSel = 1 leaves the guest in EL1h.
+	 */
+	if (!spsel) {
+		kvm_inject_undefined(vcpu);
+		return false;
+	}
+
+	return true;
+}
+
 static bool access_elr(struct kvm_vcpu *vcpu,
 		       struct sys_reg_params *p,
 		       const struct sys_reg_desc *r)
@@ -3185,6 +3234,18 @@ static bool access_ras(struct kvm_vcpu *vcpu,
 	return trap_raz_wi(vcpu, p, r);
 }
 
+static bool access_sp_el0(struct kvm_vcpu *vcpu,
+			  struct sys_reg_params *p,
+			  const struct sys_reg_desc *r)
+{
+	if (p->is_write)
+		*vcpu_sp(vcpu) = p->regval;
+	else
+		p->regval = *vcpu_sp(vcpu);
+
+	return true;
+}
+
 /*
  * For historical (ahem ABI) reasons, KVM treated MIDR_EL1, REVIDR_EL1, and
  * AIDR_EL1 as "invariant" registers, meaning userspace cannot change them.
@@ -3529,6 +3590,13 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	{ SYS_DESC(SYS_ELR_EL1), access_elr,
 	  .pvm_access = access_elr },
 
+	{ SYS_DESC(SYS_SP_EL0), undef_access,
+	  .pvm_access = access_sp_el0 },
+	{ SYS_DESC(SYS_SPSel), undef_access,
+	  .pvm_access = access_spsel },
+	{ SYS_DESC(SYS_CurrentEL), undef_access,
+	  .pvm_access = access_currentel },
+
 	{ SYS_DESC(SYS_ICC_PMR_EL1), undef_access },
 
 	{ SYS_DESC(SYS_AFSR0_EL1), access_vm_reg, reset_unknown, AFSR0_EL1 },
@@ -4343,6 +4411,10 @@ static bool handle_tlbi_el1(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 	}
 
 static struct sys_reg_desc sys_insn_descs[] = {
+	{ SYS_DESC(SYS_SPSel_EL0), undef_access,
+	  .pvm_access = access_spsel },
+	{ SYS_DESC(SYS_SPSel_EL1), undef_access,
+	  .pvm_access = access_spsel },
 	{ SYS_DESC(SYS_DC_ISW), access_dcsw },
 	{ SYS_DESC(SYS_DC_IGSW), access_dcgsw },
 	{ SYS_DESC(SYS_DC_IGDSW), access_dcgsw },

