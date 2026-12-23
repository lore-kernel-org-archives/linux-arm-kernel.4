Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FF6606A695
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ebsk1CLF;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=A9/rm29l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wjLljPz0YdZODMLPANS3g/sd6pYGkXa9XTNm9+8MbFc=; b=ebsk1CLFxrr0u7LRG3/vIGkTuQ
	zEB0nYKW1FolWkxBGSqDBENGA5O3sXL8B2p1h1M23+0GI5m5CYNJ7V0X3Xee5CJN3fWfL3bxgxyq3
	+4LCC+ibKHZE0967cKf24gAFREp5tFP3U32mHU6reBzIYfMXyJAyRoAvaqpk+Rx1CWLibY1cU3XRJ
	oVSHB06zMil2H61x1x0DUhBtuUngrt4b/gsgbkqbzP7o1zMZI29RcPlzWQKKqIwvUC69iBPktB8cT
	L11pMdLGmbJn1wD5FCGr30q6up3d8HQTqcwZAzEE41EchqKqMeDEUFlXVr8CbIWVP0CSjZ41S1Nt8
	h9hjoItg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6p-0000000C6i1-3xzM;
	Wed, 23 Dec 2026 03:33:47 +0000
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4Z-0000000C5f3-0z5r
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:33 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=wjLljPz0YdZODMLPANS3g/sd6pYGkXa9XTNm9+8MbFc=;
	b=A9/rm29lBMLBjdNV1J9ZJPvXKOmSRm/gHmBgHnQNUxn/H6Jjj2ZfULH6WXq92wKeNkgZZh7hL
	Yqng3++kGHdDx3ehiKpTBfeN64X8GP+MNg4Mse6VsqY5wjZ89W+bBTIpKDnQy03ToM+kp5oNg1e
	N43dtY0oPZqVmim/x5OVC3w=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYR26sLzKmVL;
	Wed, 23 Dec 2026 11:29:47 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 34BDE4058F;
	Wed, 23 Dec 2026 11:31:25 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:22 +0800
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
Subject: [RFC PATCH 37/86] KVM: arm64: pvm: Emulate ISR_EL1 accesses
Date: Wed, 23 Dec 2026 11:28:45 +0800
Message-ID: <20261223032939.2588-38-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193127_634140_624B6985 
X-CRM114-Status: GOOD (  10.30  )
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

Reads of ISR_EL1 trap at physical EL0. Without a PVM access handler,
KVM injects UNDEF when the guest kernel checks for a pending SError.
Emulate ISR_EL1.A from the saved HCR_EL2.VSE.

PSTATE.I masks IRQ delivery without changing ISR_EL1.I (DDI0487M.c
D24.2.117 and D1.4.6.4.2). ICC_PMR_EL1 can mask the IRQ at the GIC CPU
interface (IHI0069H.b section 4.8.6).

Set ISR_EL1.I if the software VGIC can signal an IRQ, without
acknowledging it. PVM signals only Group 1 IRQs and does not
expose FEAT_NMI.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 605a8373cbb7..90e99ccbd97a 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -3238,6 +3238,25 @@ static bool access_spsr(struct kvm_vcpu *vcpu,
 	return true;
 }
 
+static bool pvm_access_isr(struct kvm_vcpu *vcpu,
+			   struct sys_reg_params *p,
+			   const struct sys_reg_desc *r)
+{
+	u64 isr = 0;
+
+	if (p->is_write)
+		return write_to_read_only(vcpu, p, r);
+
+	if (*vcpu_hcr(vcpu) & HCR_EL2_VSE)
+		isr |= ISR_EL1_A;
+
+	if (kvm_vgic_vcpu_pending_irq(vcpu))
+		isr |= ISR_EL1_I;
+
+	p->regval = isr;
+	return true;
+}
+
 static bool access_cntkctl_el12(struct kvm_vcpu *vcpu,
 				struct sys_reg_params *p,
 				const struct sys_reg_desc *r)
@@ -3988,6 +4007,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 
 	{ SYS_DESC(SYS_VBAR_EL1), access_rw, reset_val, VBAR_EL1, 0,
 	  .set_user = set_vbar, .pvm_access = pvm_access_vbar },
+	{ SYS_DESC(SYS_ISR_EL1), undef_access,
+	  .pvm_access = pvm_access_isr },
 	{ SYS_DESC(SYS_DISR_EL1), NULL, reset_val, DISR_EL1, 0 },
 
 	{ SYS_DESC(SYS_ICC_IAR0_EL1), undef_access,

