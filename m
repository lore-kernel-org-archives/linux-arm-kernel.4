Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED502606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xBhfve9M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=lBRTaFLs;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=LV/uVits
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6sLqd8VPP/VTL1U99nwKshqfP06vCLlWxV5MNER8sh8=; b=xBhfve9MrJ6wzoKfFXpvY1MVjj
	6TggRapEPDAtIz4mNzHH8XsBnLS7Pt9rF+g8JIikHsTkmOOka75osoN26U5iy4mMizLiihvh3Ppfc
	x8LTV3LIm95Sct80WAWbXCoW6EYJH0Nuw6YWlHx99oJ9oDZX4u8UtrmcodTWLZHQMJX1gJip1n2x5
	yKWxi9AlvIetosX5KeCOJaHVxVsY2gjd5v0s+SGWDgLNeUmVv5Kjcox5Nep1Ous6sAu8WA2MoCgeq
	dIfvr3Z6eUNRwa0jVaWQ8j24DdWwQBcZwSSHuUIWa1upd4hOhKLnFpkGSOn8KsFSo0ieTCjWbM9gf
	O/XjAOWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCg-0000000CAQ6-2GoH;
	Wed, 23 Dec 2026 03:39:50 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5y-0000000C6VQ-375d
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:32:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=6sLqd8VPP/VTL1U99nwKshqfP06vCLlWxV5MNER8sh8=; b=lBRTaFLsmVKq/B7x5tZd4mklvY
	wHMrRtOfJf1tPtevx4u/lIwAYdQcPMd/1b6CFWXX8NtdTecv6mXCIcRUAT7kd0ZOjffGh64k4p6q0
	BfTX0fpxllAOSN+BKBo85L/F2g1fUD3LBfsCAskjr3sXvhAKP2iHEuYWT94smyMU7XFgAAsA1aZKw
	Qb7VZhkdU3umpPvG2ZBhCwlHDAa5aqdNI1nCuWbR//SkECmll72zuwHX5mac+M7l+R+HyxYx8hZrk
	vwXI1QhvWqv5ueRlskHgTv08uc8Y5k+j0hjKqJjI9rNI/l0jVvLhYl3rUFbFtufJd5u4SeDDDinQ8
	KKhKduvw==;
Received: from canpmsgout09.his.huawei.com ([113.46.200.224])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD5t-0000000Brpt-1QsX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:32:52 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=6sLqd8VPP/VTL1U99nwKshqfP06vCLlWxV5MNER8sh8=;
	b=LV/uVitsxKSMI5v/Xcu/JfqGhXCVqx8z7qZsKRETLyO6zcxUXHv+AIG3qcz/dWxSE9Rx9Wh22
	qPd78WaQTTHc4mQolEdMMkh+nAjcNXi1QurIftHBSHng64/TQaY0pj8h9cCvvleMrdEN4pUnI8c
	fIDS46SPALXUJKgCSzJ7OwQ=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZp1BTLz1cyTc;
	Wed, 23 Dec 2026 11:30:58 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 19CCB40586;
	Wed, 23 Dec 2026 11:32:41 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:38 +0800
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
Subject: [RFC PATCH 72/86] KVM: arm64: pvm: Emulate guest ERET in the vCPU run loop
Date: Wed, 23 Dec 2026 11:29:20 +0800
Message-ID: <20261223032939.2588-73-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033250_650193_C7BF809E 
X-CRM114-Status: GOOD (  11.91  )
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

A guest kernel ERET traps at physical EL0. Handle returns to EL0t or
EL1h in the run loop using pvm_eret_pc() for the tagged return address
and the same PC, PSTATE and FP/SIMD update helper as SVC delivery.

Defer illegal and unsupported targets to the outer handler. Also defer
legal returns that restore PSTATE.IL so the CPU can resolve the
exception at the return address.

Fall back when an IRQ is queued or a virtual SError is pending so the
host can check whether the restored masks allow delivery before the
next guest instruction.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/include/hyp/switch.h | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp/include/hyp/switch.h
index e97bb2396751..aac934b53483 100644
--- a/arch/arm64/kvm/hyp/include/hyp/switch.h
+++ b/arch/arm64/kvm/hyp/include/hyp/switch.h
@@ -1246,6 +1246,22 @@ static inline void kvm_pvm_hyp_set_pc_pstate(struct kvm_vcpu *vcpu,
 	kvm_pvm_sync_fpen(vcpu);
 }
 
+static inline bool kvm_pvm_try_fast_eret(struct kvm_vcpu *vcpu)
+{
+	u64 spsr = ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
+
+	/* Leave exception delivery to kvm_pvm_emulate_eret(). */
+	if ((spsr & PSR_IL_BIT) || pvm_eret_target(spsr) != PVM_ERET_LEGAL)
+		return false;
+
+	/* The host must check pending interrupts before resuming the guest. */
+	if (pvm_vcpu_irq_queued(vcpu) || (*vcpu_hcr(vcpu) & HCR_EL2_VSE))
+		return false;
+
+	kvm_pvm_hyp_set_pc_pstate(vcpu, pvm_eret_pc(&vcpu->arch.ctxt), spsr);
+	return true;
+}
+
 static inline bool kvm_hyp_handle_unknown(struct kvm_vcpu *vcpu,
 					  u64 *exit_code)
 {
@@ -1271,6 +1287,9 @@ static inline bool kvm_hyp_handle_unknown(struct kvm_vcpu *vcpu,
 	if (kvm_pvm_try_fast_sysreg(vcpu, insn))
 		return true;
 
+	if (aarch64_insn_is_eret(insn) && kvm_pvm_try_fast_eret(vcpu))
+		return true;
+
 	/* Hand the opcode to the host without reading guest memory again. */
 	vcpu->arch.trapped_insn = insn;
 	vcpu->arch.trapped_insn_valid = true;

