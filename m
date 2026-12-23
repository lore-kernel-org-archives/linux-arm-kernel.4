Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8DB606A693
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UtjdmJxk;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=LfQGlLRC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hqOHv/P0FHiCZAJQztdCjU2cgx0iyj+79swf4PrNejk=; b=UtjdmJxk/wEE/NNlMcUxJS01rP
	RilbosMPgOPN7IgWWp9EK1ukwV8MFKTjB4G0GfDwONVQ6rAg1ZsKMDkDtP3a491oV04qTU7pSBrok
	RgXB9mOrngruxs+BodAMDrXzac/5N4Mq4iwO2f/GDNLfDYzMRt7JcWDX6O43wL27+LDLVwSt7hgTY
	bmH9zZdxbq5dgszvpUctAQrY47DGSDaxYEdfaZro7wx+LDxibjtXZ6Oho8xa3MjS46I6nnpSGXgfA
	38Qrh2S7gHqqgo16C+SXnWkGA4pFpVVuLgkbGFQWVaQgpxpICRsxT+nXunxgLEtHqnARlvSycpyig
	IzNvWIjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6l-0000000C6gC-3k5G;
	Wed, 23 Dec 2026 03:33:46 +0000
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4E-0000000C5Ec-2KSB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:13 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=hqOHv/P0FHiCZAJQztdCjU2cgx0iyj+79swf4PrNejk=;
	b=LfQGlLRCIod3Igi8mqTkFO5zafbHpBpAKI/1mliZYmekjBenVcrXyimPG8FoRyE4QQKYe26z/
	AOzxR2GkIPLnxuLta2KgqimEcPuHx/1RajZ0Rg9HdRaLcWxC1z1n3wJoHiedWVmLZPhbRrDoh5C
	sEf8QcIe+5rkV1UHCWHXK3o=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHY1401qzKmZQ;
	Wed, 23 Dec 2026 11:29:25 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 763A440561;
	Wed, 23 Dec 2026 11:31:03 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:01 +0800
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
Subject: [RFC PATCH 27/86] KVM: arm64: pvm: Emulate SCTLR_EL1
Date: Wed, 23 Dec 2026 11:28:35 +0800
Message-ID: <20261223032939.2588-28-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193107_626969_E7AFEC24 
X-CRM114-Status: GOOD (  12.09  )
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

From: Xiaodong Xie <xiexiaodong16@huawei.com>

The shadow walker expects little-endian descriptors and both guest
modes run little-endian. SCTLR_EL1.A must stay clear as its alignment
checks would also apply to the host exit path (DDI0487M.c D24.2.174).

Clear EE, E0E and A on guest writes and treat the controls for BTI,
MTE, LS64, MOPS, SPECRES and FPMR as RES0. Reject a userspace restore
with any of these bits set, as PVM cannot honour that state.

Signed-off-by: Xiaodong Xie <xiexiaodong16@huawei.com>
Co-developed-by: Kunkun Jiang <jiangkunkun@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/sys_regs.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index a2467bc59760..d69d7491f579 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -635,6 +635,35 @@ static void get_access_mask(const struct sys_reg_desc *r, u64 *mask, u64 *shift)
 	}
 }
 
+/* PVM requires little-endian guests with A clear and hides these features. */
+#define PVM_SCTLR_UNSUPPORTED	(SCTLR_ELx_A | SCTLR_ELx_EE | SCTLR_EL1_E0E | \
+				 SCTLR_EL1_BT0 | SCTLR_EL1_BT1 | \
+				 SCTLR_EL1_ATA | SCTLR_EL1_ATA0 | \
+				 SCTLR_EL1_TCF_MASK | SCTLR_EL1_TCF0_MASK | \
+				 SCTLR_EL1_EnALS | SCTLR_EL1_EnASR | \
+				 SCTLR_EL1_EnAS0 | SCTLR_EL1_MSCEn | \
+				 SCTLR_EL1_EnRCTX | SCTLR_EL1_EnFPM)
+
+static bool pvm_access_sctlr(struct kvm_vcpu *vcpu,
+			     struct sys_reg_params *p,
+			     const struct sys_reg_desc *r)
+{
+	if (p->is_write)
+		p->regval &= ~PVM_SCTLR_UNSUPPORTED;
+
+	return access_rw(vcpu, p, r);
+}
+
+static int set_sctlr(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
+		     u64 val)
+{
+	if (is_pvm_mode() && (val & PVM_SCTLR_UNSUPPORTED))
+		return -EINVAL;
+
+	__vcpu_assign_sys_reg(vcpu, r->reg, val);
+	return 0;
+}
+
 /*
  * Generic accessor for VM registers. Only called as long as HCR_EL2_TVM
  * is set. If the guest enables the MMU, we stop trapping the VM
@@ -3582,7 +3611,8 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	ID_UNALLOCATED(7,6),
 	ID_UNALLOCATED(7,7),
 
-	{ SYS_DESC(SYS_SCTLR_EL1), access_vm_reg, reset_val, SCTLR_EL1, 0x00C50078 },
+	{ SYS_DESC(SYS_SCTLR_EL1), access_vm_reg, reset_val, SCTLR_EL1, 0x00C50078,
+	  .set_user = set_sctlr, .pvm_access = pvm_access_sctlr },
 	{ SYS_DESC(SYS_ACTLR_EL1), access_actlr, reset_actlr, ACTLR_EL1 },
 	{ SYS_DESC(SYS_CPACR_EL1), NULL, reset_val, CPACR_EL1, 0 },
 	{ SYS_DESC(SYS_SCTLR2_EL1), access_vm_reg, reset_val, SCTLR2_EL1, 0,

