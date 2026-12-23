Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9BE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GQcm2dNd;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Sz2RA4Ao
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HNrtk4AHrM379VUMc2W2tDdqvraijT9xCcVpm60v+/s=; b=GQcm2dNdj3ApkIUZSJRZhc8DuL
	GFzJkSyoac1JevEZ9WkOKoX87sB6ch3ikNDh0d6K/Jgc8ZK6nA8AjZx8Rj3PoA0mXChvbh1QS53Nd
	SUIht7ZIiG1vsnHxpQzBU2KtceHSv4hWBPRXul4Pcc3Hul5h7+cvEMilHMWLfLgQtwfRextCz3USF
	TF7AmzmcU5Q8ptSUvXW0xOP3Trx3UYDu9C7dBY+dm77xtFMsAKxDt9XfpZsqKpa1Dv7GX8YJR+utL
	rEKK62bhLu/yvWqoqNn+AkUdp/CV6Q38LSZ6HFeVyHvrPS/3ueDIELwBn65eD7oh3cty+vKmTbVmZ
	zIfnS+7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD40-0000000C4qL-0lLe;
	Wed, 23 Dec 2026 03:30:52 +0000
Received: from [113.46.200.218] (helo=canpmsgout03.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD3d-0000000C4ek-1IwC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:30:31 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=HNrtk4AHrM379VUMc2W2tDdqvraijT9xCcVpm60v+/s=;
	b=Sz2RA4Aob32/IsLhRusZpZSN1U4PS9XwGvgDme8YLbQus0M1WwWcA/4Ei0QYnyu7u5FhhRsWE
	H5I0jJlBSSdv4DNsyFdeAYRr3vjz835CfVwd++EuE+snbpvqA6Th+/NKY2a1vR5L/+zMcu7yHxs
	cs5sR5sftj63eiW/NCpH8xE=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHWy34m7zpStH;
	Wed, 23 Dec 2026 11:28:30 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 32C24202E6;
	Wed, 23 Dec 2026 11:30:22 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:19 +0800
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
Subject: [RFC PATCH 08/86] KVM: arm64: pvm: Switch the virtual SP_EL1 through SP_EL0
Date: Wed, 23 Dec 2026 11:28:16 +0800
Message-ID: <20261223032939.2588-9-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193029_754364_59841192 
X-CRM114-Status: GOOD (  11.15  )
X-Spam-Score: -3.6 (---)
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

A guest returning to EL1h expects to use SP_EL1 and leave its
userspace stack pointer intact. In PVM both guest modes execute at
physical EL0, where hardware always uses SP_EL0 (Arm ARM, R_CNNQX).

Use the virtual mode in the vCPU context to select which stack pointer
to load into SP_EL0 on entry and where to save it on exit. On exit,
read the virtual mode before synchronizing PSTATE.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kernel/asm-offsets.c |  1 +
 arch/arm64/kvm/hyp/pvm-switch.S | 37 +++++++++++++++++++++++++++++++--
 2 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kernel/asm-offsets.c b/arch/arm64/kernel/asm-offsets.c
index 953912b7ac5e..a450ec56d263 100644
--- a/arch/arm64/kernel/asm-offsets.c
+++ b/arch/arm64/kernel/asm-offsets.c
@@ -130,6 +130,7 @@ int main(void)
 	DEFINE(CPU_SPSR_EL2,	offsetof(struct kvm_cpu_context, sys_regs[SPSR_EL2]));
 	DEFINE(CPU_ESR_EL2,	offsetof(struct kvm_cpu_context, sys_regs[ESR_EL2]));
 	DEFINE(CPU_FAR_EL2,	offsetof(struct kvm_cpu_context, sys_regs[FAR_EL2]));
+	DEFINE(CPU_SP_EL1,	offsetof(struct kvm_cpu_context, sys_regs[SP_EL1]));
 #endif
 #ifdef CONFIG_CPU_PM
   DEFINE(CPU_CTX_SP,		offsetof(struct cpu_suspend_ctx, sp));
diff --git a/arch/arm64/kvm/hyp/pvm-switch.S b/arch/arm64/kvm/hyp/pvm-switch.S
index 5671b2558ca5..8b0cf1dd7232 100644
--- a/arch/arm64/kvm/hyp/pvm-switch.S
+++ b/arch/arm64/kvm/hyp/pvm-switch.S
@@ -17,6 +17,37 @@
 
 	.text
 
+/*
+ * Both guest modes use physical SP_EL0. The virtual mode in the vCPU
+ * context selects the guest's SP_EL1 for EL1h and SP_EL0 for EL0t.
+ */
+.macro pvm_restore_guest_sp ctxt, tmp
+	ldr	\tmp, [\ctxt, #(CPU_USER_PT_REGS + S_PSTATE)]
+	and	\tmp, \tmp, #(PSR_MODE_MASK | PSR_MODE32_BIT)
+	cmp	\tmp, #PSR_MODE_EL1h
+	b.ne	1f
+	ldr	\tmp, [\ctxt, #CPU_SP_EL1]
+	msr	sp_el0, \tmp
+	b	2f
+1:
+	restore_sp_el0 \ctxt, \tmp
+2:
+.endm
+
+/* Save the stack pointer before the exit handler changes the virtual mode. */
+.macro pvm_save_guest_sp ctxt, tmp
+	ldr	\tmp, [\ctxt, #(CPU_USER_PT_REGS + S_PSTATE)]
+	and	\tmp, \tmp, #(PSR_MODE_MASK | PSR_MODE32_BIT)
+	cmp	\tmp, #PSR_MODE_EL1h
+	b.ne	1f
+	mrs	\tmp, sp_el0
+	str	\tmp, [\ctxt, #CPU_SP_EL1]
+	b	2f
+1:
+	save_sp_el0 \ctxt, \tmp
+2:
+.endm
+
 /* x0: vcpu, x1-x17: scratch, x29: guest context. */
 SYM_FUNC_START(__pvm_guest_enter)
 	adr_this_cpu x1, kvm_hyp_ctxt, x2
@@ -37,7 +68,8 @@ alternative_else_nop_endif
 	set_loaded_vcpu x0, x1, x2
 	add	x29, x0, #VCPU_CONTEXT
 
-	restore_sp_el0 x29, x0
+	pvm_restore_guest_sp x29, x0
+
 	ldp	x0, x1,   [x29, #CPU_XREG_OFFSET(0)]
 	ldp	x2, x3,   [x29, #CPU_XREG_OFFSET(2)]
 	ldp	x4, x5,   [x29, #CPU_XREG_OFFSET(4)]
@@ -93,7 +125,8 @@ SYM_INNER_LABEL(__pvm_guest_exit, SYM_L_GLOBAL)
 	stp	x16, x17, [x1, #CPU_XREG_OFFSET(16)]
 	save_callee_saved_regs x1
 
-	save_sp_el0	x1, x2
+	pvm_save_guest_sp x1, x2
+
 	adr_this_cpu x2, kvm_hyp_ctxt, x3
 	restore_sp_el0 x2, x3
 	restore_callee_saved_regs x2

