Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64CE606A695
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sv3q+b8w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ENduvfjc;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rOIAeFGq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=smQEZvqeMNf9D9HdbZmhLOPkM8WIw2ZQK3oq6A0g8eU=; b=sv3q+b8w4xcEZAsUcRLZ+pdvMs
	HGfC+6e/Hx8q2+JlEwUVIpyW30Jmz9NlUOF83XyQGc1f39wQL3jeF8wvRi8XwR0tQZooYQ6GZ0cr8
	8bM1qBEkF/2Fc8UdQdI669HmXCa8SMiSJ/+htD9znBh8uxqYljch9+g6ZP3pYz5XDjeAxk+fC0xTE
	fFB6PY+ccIHOcJ8syH9L2oF8wlDpoffr9BqSuKPhC9qSw/drW4aH4Rbc+2UbwJ0bnVFYBEgvOZ+n2
	bDZZCzta9KoBDsz5DjQkHY+jdsDVjTJcOapFm7LaRGW1k29duFyOBRZnJbrPMrsH7tZgxntj6IowD
	b/2CiD0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6s-0000000C6la-0PgC;
	Wed, 23 Dec 2026 03:33:50 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4l-0000000C5tS-4AIq
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:31:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=smQEZvqeMNf9D9HdbZmhLOPkM8WIw2ZQK3oq6A0g8eU=; b=ENduvfjc/qg8jwXPXAKVDecvdo
	7pCjOh2eLFUT1YqDHbyI13uypCXQzc6aTaKVpR6BtjakqgGnrU34vwFiwMayMryUNNNd2Hs+PTrh2
	rhUO5pUxFIUFMEvcdIvZe5dTPrlWxkbr8hnVE1B5SKMEa5vqBT98dblj2b0DShPOZt+/Yq1w6xFmX
	1714cqMlj/NGkxWIwQLR205v6OVt/4Js0VGWRNdgW1zhNFn7ZU45j2qVi3Cfqfuy1uUhdn6Br6wzb
	yFvv1oWMU9QcqFu4XQCGaQUu+fChJvTL+E1Z8qH006/Wi4eLMi60cCmLWqW8rlom2SoWKtjqtT9Uo
	ehwEe4Tw==;
Received: from canpmsgout04.his.huawei.com ([113.46.200.219])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4a-0000000BrT8-0C78
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:37 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=smQEZvqeMNf9D9HdbZmhLOPkM8WIw2ZQK3oq6A0g8eU=;
	b=rOIAeFGqy138ztnCO7AfHS+b4L9ZNrYKt8VVLVSYjyUAkXO+RpoumvZnGlx20Wk7RUr/rXlKO
	qYMVxqZQHsFYl2PqXXEHH6H8fcoqA+C6WhEGHQrBI4z6bh1jXaFfsy1tWzOkj5i7e8JCkyuWpfl
	eiUovrJSn80Q9Mmw3JXBQeA=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYJ1CJgz1prkq;
	Wed, 23 Dec 2026 11:29:40 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 7E1424057F;
	Wed, 23 Dec 2026 11:31:16 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:14 +0800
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
Subject: [RFC PATCH 33/86] KVM: arm64: pvm: Initialize a software GICv3 without EL2
Date: Wed, 23 Dec 2026 11:28:41 +0800
Message-ID: <20261223032939.2588-34-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033134_021932_5D2BB442 
X-CRM114-Status: GOOD (  19.56  )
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

The VGIC probe gets its list register count from ICH_VTR_EL2. An EL1
host cannot read that register or switch ICH state on vCPU load and put.

Pass a static GICv3 description to the common VGIC probe and device
registration code. Give the software CPU interface 16-bit INTIDs and
five priority bits without probing the hardware. Skip maintenance IRQ
setup and hardware CPU interface switching.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/vgic/vgic-init.c | 32 ++++++++++++++++++++++++++------
 arch/arm64/kvm/vgic/vgic-v3.c   | 31 +++++++++++++++++++++----------
 arch/arm64/kvm/vgic/vgic.c      |  7 +++++++
 3 files changed, 54 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index c9991e24cb6b..13b3580afce0 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -803,12 +803,18 @@ void kvm_vgic_finalize_idregs(struct kvm *kvm)
 
 void kvm_vgic_cpu_up(void)
 {
+	if (is_pvm_mode())
+		return;
+
 	enable_percpu_irq(kvm_vgic_global_state.maint_irq, 0);
 }
 
 
 void kvm_vgic_cpu_down(void)
 {
+	if (is_pvm_mode())
+		return;
+
 	disable_percpu_irq(kvm_vgic_global_state.maint_irq);
 }
 
@@ -831,14 +837,12 @@ static irqreturn_t vgic_maintenance_handler(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
-static struct gic_kvm_info *gic_kvm_info;
+static const struct gic_kvm_info *gic_kvm_info;
 
 void __init vgic_set_kvm_info(const struct gic_kvm_info *info)
 {
 	BUG_ON(gic_kvm_info != NULL);
-	gic_kvm_info = kmalloc_obj(*gic_kvm_info);
-	if (gic_kvm_info)
-		*gic_kvm_info = *info;
+	gic_kvm_info = kmemdup(info, sizeof(*info), GFP_KERNEL);
 }
 
 /**
@@ -850,6 +854,9 @@ void kvm_vgic_init_cpu_hardware(void)
 {
 	BUG_ON(preemptible());
 
+	if (is_pvm_mode())
+		return;
+
 	/*
 	 * We want to make sure the list registers start out clear so that we
 	 * only have the program the used registers.
@@ -870,9 +877,18 @@ void kvm_vgic_init_cpu_hardware(void)
  */
 int kvm_vgic_hyp_init(void)
 {
+	static const struct gic_kvm_info pvm_gic_info = {
+		.type = GIC_V3,
+		.no_maint_irq_mask = true,
+	};
 	bool has_mask;
 	int ret;
 
+	if (is_pvm_mode()) {
+		kfree(gic_kvm_info);
+		gic_kvm_info = &pvm_gic_info;
+	}
+
 	if (!gic_kvm_info)
 		return -ENODEV;
 
@@ -902,7 +918,10 @@ int kvm_vgic_hyp_init(void)
 		ret = vgic_v3_probe(gic_kvm_info);
 		if (!ret) {
 			static_branch_enable(&kvm_vgic_global_state.gicv3_cpuif);
-			kvm_info("GIC system register CPU interface enabled\n");
+			if (is_pvm_mode())
+				kvm_info("PVM: software GICv3 CPU interface enabled\n");
+			else
+				kvm_info("GIC system register CPU interface enabled\n");
 		}
 		break;
 	case GIC_V5:
@@ -915,7 +934,8 @@ int kvm_vgic_hyp_init(void)
 	kvm_vgic_global_state.maint_irq = gic_kvm_info->maint_irq;
 
 out_free:
-	kfree(gic_kvm_info);
+	if (gic_kvm_info != &pvm_gic_info)
+		kfree(gic_kvm_info);
 	gic_kvm_info = NULL;
 
 	if (ret)
diff --git a/arch/arm64/kvm/vgic/vgic-v3.c b/arch/arm64/kvm/vgic/vgic-v3.c
index 346bacb3198f..7ce26e500299 100644
--- a/arch/arm64/kvm/vgic/vgic-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-v3.c
@@ -9,6 +9,7 @@
 #include <linux/string_choices.h>
 #include <kvm/arm_vgic.h>
 #include <asm/kvm_hyp.h>
+#include <asm/virt.h>
 #include <asm/kvm_mmu.h>
 #include <asm/kvm_asm.h>
 
@@ -497,6 +498,12 @@ void vgic_v3_reset(struct kvm_vcpu *vcpu)
 		vgic_v3->vgic_sre = 0;
 	}
 
+	if (is_pvm_mode()) {
+		vcpu->arch.vgic_cpu.num_id_bits = 0;
+		vcpu->arch.vgic_cpu.num_pri_bits = VGIC_PRI_BITS;
+		return;
+	}
+
 	vcpu->arch.vgic_cpu.num_id_bits = FIELD_GET(ICH_VTR_EL2_IDbits,
 						    vgic_ich_vtr());
 	vcpu->arch.vgic_cpu.num_pri_bits = FIELD_GET(ICH_VTR_EL2_PRIbits,
@@ -950,18 +957,21 @@ void vgic_v3_enable_cpuif_traps(void)
  */
 int vgic_v3_probe(const struct gic_kvm_info *info)
 {
-	u64 ich_vtr_el2;
-	bool has_v2;
+	bool has_v2 = false;
 	int ret;
 
-	has_v2 = kvm_call_hyp_ret(__vgic_v3_get_gic_config);
-	ich_vtr_el2 = vgic_ich_vtr();
+	if (!is_pvm_mode()) {
+		u64 ich_vtr_el2;
 
-	/*
-	 * The ListRegs field is 5 bits, but there is an architectural
-	 * maximum of 16 list registers. Just ignore bit 4...
-	 */
-	kvm_vgic_global_state.nr_lr = (ich_vtr_el2 & 0xf) + 1;
+		has_v2 = kvm_call_hyp_ret(__vgic_v3_get_gic_config);
+		ich_vtr_el2 = vgic_ich_vtr();
+
+		/*
+		 * The ListRegs field is 5 bits, but there is an architectural
+		 * maximum of 16 list registers. Ignore bit 4.
+		 */
+		kvm_vgic_global_state.nr_lr = (ich_vtr_el2 & 0xf) + 1;
+	}
 	kvm_vgic_global_state.can_emulate_gicv2 = false;
 
 	/* GICv4 support? */
@@ -1009,7 +1019,8 @@ int vgic_v3_probe(const struct gic_kvm_info *info)
 	if (has_v2)
 		static_branch_enable(&vgic_v3_has_v2_compat);
 
-	vgic_v3_enable_cpuif_traps();
+	if (!is_pvm_mode())
+		vgic_v3_enable_cpuif_traps();
 
 	kvm_vgic_global_state.vctrl_base = NULL;
 	kvm_vgic_global_state.type = VGIC_V3;
diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
index bea848c93a99..ad0c60840291 100644
--- a/arch/arm64/kvm/vgic/vgic.c
+++ b/arch/arm64/kvm/vgic/vgic.c
@@ -11,6 +11,7 @@
 #include <linux/nospec.h>
 
 #include <asm/kvm_hyp.h>
+#include <asm/virt.h>
 
 #include "vgic.h"
 
@@ -1195,6 +1196,9 @@ void kvm_vgic_load(struct kvm_vcpu *vcpu)
 {
 	const struct vgic_dist *dist = &vcpu->kvm->arch.vgic;
 
+	if (is_pvm_mode())
+		return;
+
 	if (unlikely(!irqchip_in_kernel(vcpu->kvm) || !vgic_initialized(vcpu->kvm))) {
 		if (has_vhe() && static_branch_unlikely(&kvm_vgic_global_state.gicv3_cpuif))
 			__vgic_v3_activate_traps(&vcpu->arch.vgic_cpu.vgic_v3);
@@ -1223,6 +1227,9 @@ void kvm_vgic_put(struct kvm_vcpu *vcpu)
 {
 	const struct vgic_dist *dist = &vcpu->kvm->arch.vgic;
 
+	if (is_pvm_mode())
+		return;
+
 	if (unlikely(!irqchip_in_kernel(vcpu->kvm) || !vgic_initialized(vcpu->kvm))) {
 		if (has_vhe() && static_branch_unlikely(&kvm_vgic_global_state.gicv3_cpuif))
 			__vgic_v3_deactivate_traps(&vcpu->arch.vgic_cpu.vgic_v3);

