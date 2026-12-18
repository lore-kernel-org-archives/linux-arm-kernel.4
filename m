Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6F4606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pg/FyrQ5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tq79b/yL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nFFpn2CbtMyLD6ax/DC2X290n4eQvBJsPNhxFk7HY4Q=; b=Pg/FyrQ51HIHiC
	AceNMpfjgyy3p8bgmPAj8BzJpOY6oBTVwv9+uPROFayndn8HAKpjKJT3TtOnfmmIyABAfcIKWYl61
	A32DDK+oj0Vv200QF4iBhTvEsiy4yiB7RbXOWZZrtt5nLz+zqURHxLf+7wP3OEAoZ2Dt/GHpyJMTD
	jx/9/8n5yRphaCO2gO1qryEtegU3M9CqnwdPWLhseeNXU0Lc5zUPCRmumoVOA6sy+VzmiG5ZtHwDJ
	M6il6+izZ2sLQqIDS3Hduz/kfpTmsMZ7WWpPFpa+ReA/D6A30QHBzxY9HNBs3gMAMuis4eyZ6r4L1
	tGJKvu/TmHEuhFTM2kBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZMN-00000002pTN-3vNN;
	Fri, 18 Dec 2026 14:55:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZML-00000002pR1-3UST
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:55:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3FFFB6284C;
	Fri, 18 Dec 2026 14:55:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B22211F000E8;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605700;
	bh=nFFpn2CbtMyLD6ax/DC2X290n4eQvBJsPNhxFk7HY4Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tq79b/yLamkzXVsMvYZEW3fsPwIFEuKTi10m7S+v+V2HR8/4JjHyEmm1dx0GBxyr+
	 EEUve7sO379lfHWGYkUSMsiqDZC2+z4atiEppRHNazi4Jv81ohlt4e+1gciad5k9Wq
	 bIjXqvqJgH/TI8mrXOZFfcj+LqQArD5ynECWmM421bDOWfXgkDk1gt1UFrLmJ1LUr9
	 qney5wMz/zxCvrcimpBAAPsWGm9xZIifK4jReyAa1s1BgSNfsd0y3OOkiounriy5UH
	 9+1HZ0Q/AjKPrszlCADxztsHcm+CdcH7lESGvlpWXDKPz3ZyKbBAOg8l3wECijvBgZ
	 ZTM/BdbAA/tzQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xeZMI-0000000DBAg-41LV;
	Fri, 18 Dec 2026 14:54:59 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Jia He <justin.he@arm.com>
Subject: [PATCH 5/8] KVM: arm64: vgic-v5: Drop the vPE resident shadow state
Date: Fri, 18 Dec 2026 14:54:51 +0000
Message-ID: <20261218145455.3631025-6-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218145455.3631025-1-maz@kernel.org>
References: <20261218145455.3631025-1-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, sascha.bischoff@arm.com, justin.he@arm.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sascha Bischoff <sascha.bischoff@arm.com>

The WFI path now pairs one VGIC put with one load and skips VGIC work
in scheduler callbacks while the vCPU is blocked. The resident flag
only guarded against the duplicate WFI operations that this removes.

Drop the flag and perform each load and put requested by the caller.
If making a vPE resident fails, the vCPU can still reach vcpu_put().
Use the fault bit already saved from ICH_CONTEXTR_EL2 to avoid saving
state from a vPE that never became resident. Keep the barrier that
publishes the doorbell state clear before making the vPE nonresident.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/hyp/vgic-v5-sr.c    | 10 +---------
 arch/arm64/kvm/vgic/vgic-v5.c      | 18 ++----------------
 include/linux/irqchip/arm-gic-v5.h |  1 -
 3 files changed, 3 insertions(+), 26 deletions(-)

diff --git a/arch/arm64/kvm/hyp/vgic-v5-sr.c b/arch/arm64/kvm/hyp/vgic-v5-sr.c
index 94746317ca79f..706d7ffd5e704 100644
--- a/arch/arm64/kvm/hyp/vgic-v5-sr.c
+++ b/arch/arm64/kvm/hyp/vgic-v5-sr.c
@@ -14,10 +14,6 @@ void __vgic_v5_make_resident(struct vgic_v5_cpu_if *cpu_if)
 
 	/* Catch any faults */
 	cpu_if->vgic_contextr = read_sysreg_s(SYS_ICH_CONTEXTR_EL2);
-	if (!!FIELD_GET(ICH_CONTEXTR_EL2_F, cpu_if->vgic_contextr))
-		return;
-
-	cpu_if->gicv5_vpe.resident = true;
 }
 
 void __vgic_v5_make_non_resident(struct vgic_v5_cpu_if *cpu_if)
@@ -31,11 +27,7 @@ void __vgic_v5_make_non_resident(struct vgic_v5_cpu_if *cpu_if)
 	 */
 	WRITE_ONCE(cpu_if->gicv5_vpe.db_fired, false);
 
-	/*
-	 * Make as non-resident before actually making non-resident. Avoids race
-	 * with doorbell arriving.
-	 */
-	cpu_if->gicv5_vpe.resident = false;
+	/* Publish the clear before a new doorbell can be generated. */
 	dsb(st);
 
 	write_sysreg_s(cpu_if->vgic_contextr, SYS_ICH_CONTEXTR_EL2);
diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 91810fbd99afa..c091be5c53722 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -1171,15 +1171,6 @@ void vgic_v5_load(struct kvm_vcpu *vcpu)
 	u16 vm = vgic_v5_vm_id(vcpu->kvm);
 	u16 vpe = vgic_v5_vpe_id(vcpu);
 
-	/*
-	 * On the WFI path, vgic_load is called a second time. The first is when
-	 * scheduling in the vcpu thread again, and the second is when leaving
-	 * WFI. Skip the second instance as it serves no purpose and just
-	 * restores the same state again.
-	 */
-	if (cpu_if->gicv5_vpe.resident)
-		return;
-
 	kvm_call_hyp(__vgic_v5_restore_vmcr_apr, cpu_if);
 
 	cpu_if->vgic_contextr = FIELD_PREP(ICH_CONTEXTR_EL2_V, true) |
@@ -1198,13 +1189,8 @@ void vgic_v5_put(struct kvm_vcpu *vcpu)
 {
 	struct vgic_v5_cpu_if *cpu_if = &vcpu->arch.vgic_cpu.vgic_v5;
 
-	/*
-	 * Do nothing if we're not resident. This can happen in the WFI path
-	 * where we do a vgic_put in the WFI path and again later when
-	 * descheduling the thread. We risk losing VMCR state if we sync it
-	 * twice, so instead return early in this case.
-	 */
-	if (!cpu_if->gicv5_vpe.resident)
+	/* A failed load still reaches vcpu_put(). There is no state to save. */
+	if (FIELD_GET(ICH_CONTEXTR_EL2_F, cpu_if->vgic_contextr))
 		return;
 
 	kvm_call_hyp(__vgic_v5_save_apr, cpu_if);
diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-gic-v5.h
index 299e75bc95255..84ea1c4583e6d 100644
--- a/include/linux/irqchip/arm-gic-v5.h
+++ b/include/linux/irqchip/arm-gic-v5.h
@@ -618,7 +618,6 @@ void gicv5_irs_syncr(void);
 struct gicv5_vpe {
 	int			db;
 	bool			db_fired;
-	bool			resident;
 };
 
 struct gicv5_its_devtab_cfg {
-- 
2.47.3


