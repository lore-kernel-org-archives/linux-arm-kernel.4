Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BB4606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F38kiUP/;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rZWL+Pjs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tA5njrAuMm+05WAUdAbUPhFNxWk4+WqFrtPOPNSpUIs=; b=F38kiUP/k/ZNe9L+thkp/buk3k
	cZI4ejyc/UEgeURliHwWjTMYWxz2dy/lYsvGMWKYflyzOslc/Pimn14+lZ5ua5PKIXMgkZH+rRaUb
	y5z1Q+Hi4M5oINsdNTvDOFqxt/WexEBSc+IKx4h4jv2gdvzeMm0TjnjgfT1H8KG22KINJ/tCcSqXy
	6f/5CrGUpv/0Uxr9cEwv5IKq/TGlo1wZHxVaue78Ll7BgS9vs6QvxQDX2j7FWX6lPnq8JxZyYj2wc
	nOMjHmH1zZQTsJ5M+qPq1DH4b0gdpdIJtG5P4RVnV4ZQsFZRC3vE0x16LAzQ72ElcUKqlee3p+dzW
	kKsuXkAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD47-0000000C54D-1Ccj;
	Wed, 23 Dec 2026 03:30:59 +0000
Received: from canpmsgout01.his.huawei.com ([113.46.200.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD3w-0000000C4mo-0p8m
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:30:50 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=tA5njrAuMm+05WAUdAbUPhFNxWk4+WqFrtPOPNSpUIs=;
	b=rZWL+PjsHM7z22EnqZuHBDx1Z0VrpEcN4V8TfsDK+DGCN3YF8Oe1WCPbkj28+h2dtMBiKUKqh
	DAv+MYmN4pVVWqqNVyASgh+s2S7Si3zb7cXbCdyfposWE2lr1cQNY7wH6R7jCQHvguy06MMiRfV
	KTDEHUlVPiNosg3sQk1dKGU=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXr4Ht1z1T4H4;
	Wed, 23 Dec 2026 11:29:16 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 1B0DE40575;
	Wed, 23 Dec 2026 11:30:46 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:43 +0800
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
Subject: [RFC PATCH 19/86] KVM: arm64: pvm: Emulate guest HVC instructions
Date: Wed, 23 Dec 2026 11:28:27 +0800
Message-ID: <20261223032939.2588-20-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193048_607854_DD91BE56 
X-CRM114-Status: GOOD (  12.92  )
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

An HVC taken to EL2 records the immediate in ESR_EL2 and leaves the
return PC at the next instruction (Arm ARM, R_DKWPP and DDI0487M.c
D24.2.45). At physical EL0, HVC is UNDEFINED and the PC still points
at the HVC (Arm ARM, R_ZVTPR and R_LBLBR).

Inject UNDEF for guest userspace. For a guest kernel HVC, reconstruct
the HVC64 syndrome from the instruction and request a PC increment
before calling handle_hvc().

Return -EFAULT if the instruction fetch failed, as the UNKNOWN
syndrome alone cannot identify the instruction.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/handle_exit.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index e842fd02ff15..232335bdecc0 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -13,6 +13,7 @@
 #include <linux/ubsan.h>
 
 #include <asm/esr.h>
+#include <asm/insn.h>
 #include <asm/exception.h>
 #include <asm/kvm_asm.h>
 #include <asm/kvm_emulate.h>
@@ -239,6 +240,36 @@ static int kvm_handle_unknown_ec(struct kvm_vcpu *vcpu)
 	return 1;
 }
 
+static int kvm_handle_unknown(struct kvm_vcpu *vcpu)
+{
+	u32 insn;
+
+	if (!is_pvm_mode())
+		return kvm_handle_unknown_ec(vcpu);
+
+	if (!vcpu_mode_priv(vcpu)) {
+		kvm_inject_undefined(vcpu);
+		return 1;
+	}
+
+	if (!vcpu->arch.trapped_insn_valid)
+		return -EFAULT;
+
+	insn = vcpu->arch.trapped_insn;
+	vcpu->arch.trapped_insn_valid = false;
+
+	if (aarch64_insn_is_hvc(insn)) {
+		vcpu->arch.fault.esr_el2 = ESR_ELx_IL |
+			(ESR_ELx_EC_HVC64 << ESR_ELx_EC_SHIFT) |
+			aarch64_insn_decode_immediate(AARCH64_INSN_IMM_16, insn);
+		/* HVC at EL0 leaves the return PC on the instruction. */
+		kvm_incr_pc(vcpu);
+		return handle_hvc(vcpu);
+	}
+
+	return kvm_handle_unknown_ec(vcpu);
+}
+
 /*
  * Guest access to SVE registers should be routed to this handler only
  * when the system doesn't support SVE.
@@ -412,6 +443,7 @@ static int handle_align_fault(struct kvm_vcpu *vcpu)
 
 static exit_handle_fn arm_exit_handlers[] = {
 	[0 ... ESR_ELx_EC_MAX]	= kvm_handle_unknown_ec,
+	[ESR_ELx_EC_UNKNOWN]	= kvm_handle_unknown,
 	[ESR_ELx_EC_WFx]	= kvm_handle_wfx,
 	[ESR_ELx_EC_CP15_32]	= kvm_handle_cp15_32,
 	[ESR_ELx_EC_CP15_64]	= kvm_handle_cp15_64,

