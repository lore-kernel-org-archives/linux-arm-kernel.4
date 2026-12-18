Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C64606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Du8HC8w5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcQZ5Se9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jc8A7fDfc0rhiAhUFgozHB6B3+7vSV5k1IWPkf2MyEo=; b=Du8HC8w5OX0wmE
	HQUtZkZ99cAZ0QpLZnHAZ0bTykbo0Oa0MSYJXV1Z8hsdohHlGO3P61qb5Mt38soxaXH4WMm4X4jXS
	GvNgor0COIPBEYpXK7ND4TKyLNTXLTzLt5Tqe9/HVh6uE/u4R4SwPNwMmFkBiPcZUQk3xVSX1Wc2g
	U5thSQOtodjcFxgObLsQrRLipTxzWymNv5p9J9zcHbgLrswnc8y4NKxS2B/RQxJndDP8dlMJEPZg/
	PrsE8BlVxsjANfmf50JLv42D12kcImjDVgMfmTV3MXapvnJ2zkWnlD/4i1wBEaCysN0WPXcG5Tbo3
	M3dEsPS7k68CyVBnDCjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZMN-00000002pT9-3Cyn;
	Fri, 18 Dec 2026 14:55:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZML-00000002pQr-3US0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:55:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC13B62109;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3F4E1F000DB;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605700;
	bh=Jc8A7fDfc0rhiAhUFgozHB6B3+7vSV5k1IWPkf2MyEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LcQZ5Se9V2t1qzYri5+rOT1jTniynwZJzrQX7WcVVgpKdXvo2B3BQjsR3UlWQY55M
	 9j+/Kx6Kssr+A0lMry2+n8i6s49uYh68pDpxYfIZwOwuEbVfCXYP6IqJpasVictKMu
	 AlAodXDV6K8sFAaq/Rt71TyZ4xDCvf1/RRR7ny5qtDfeHCDzmE6qLN73HJpmoHN/IY
	 CRpxByWpIMu1OwJEPEKc0I08PbXu4Iqsr02GRX6gmX/tiA9vY3xgf3kIEwUtJLDm/g
	 sHjVr3OsW+5QIwnOr/2mOEaSz39r+4IRWR2hclGMpXVooifS3w/1UUGgU2Xh5yM2D0
	 GI1OSmJWAyUrw==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xeZMI-0000000DBAg-1Lv3;
	Fri, 18 Dec 2026 14:54:58 +0000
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
Subject: [PATCH 2/8] KVM: arm64: Disentangle vgic_{put,load}()'s handling of WFI
Date: Fri, 18 Dec 2026 14:54:48 +0000
Message-ID: <20261218145455.3631025-3-maz@kernel.org>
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

Our handling of WFI is amazingly complicated, with hacks all over
the place to deal with the fact that we always end-up loading and
saving the state at least *twice*, due to the way the schedule()
call nests inside the WFI handler.

Move most of that handling into the vgic_put and vgic_load phases,
with some added documentation to explain the state machine. This will
allow some nice cleanups down the line.

Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/arm.c          | 12 ++++--------
 arch/arm64/kvm/vgic/vgic-v4.c |  3 ---
 arch/arm64/kvm/vgic/vgic.c    | 28 ++++++++++++++++++++++++++--
 arch/arm64/kvm/vgic/vgic.h    |  6 ++++++
 include/kvm/arm_vgic.h        |  3 ---
 5 files changed, 36 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index a6d6c39a10f07..b46af9cb35ab4 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1206,18 +1206,14 @@ void kvm_vcpu_wfi(struct kvm_vcpu *vcpu)
 	 * For the same reason, we want to tell GICv4 that we need
 	 * doorbells to be signalled, should an interrupt become pending.
 	 */
-	preempt_disable();
-	vcpu_set_flag(vcpu, IN_WFI);
-	kvm_vgic_put(vcpu);
-	preempt_enable();
+	scoped_guard(preempt)
+		__vgic_put(vcpu, true);
 
 	kvm_vcpu_halt(vcpu);
 	vcpu_clear_flag(vcpu, IN_WFIT);
 
-	preempt_disable();
-	vcpu_clear_flag(vcpu, IN_WFI);
-	kvm_vgic_load(vcpu);
-	preempt_enable();
+	scoped_guard(preempt)
+		__vgic_load(vcpu, true);
 }
 
 static int kvm_vcpu_suspend(struct kvm_vcpu *vcpu)
diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
index 1b7623f098e2f..a2672af98885f 100644
--- a/arch/arm64/kvm/vgic/vgic-v4.c
+++ b/arch/arm64/kvm/vgic/vgic-v4.c
@@ -376,9 +376,6 @@ int vgic_v4_load(struct kvm_vcpu *vcpu)
 	if (!vgic_supports_direct_irqs(vcpu->kvm) || vpe->resident)
 		return 0;
 
-	if (vcpu_get_flag(vcpu, IN_WFI))
-		return 0;
-
 	/*
 	 * Before making the VPE resident, make sure the redistributor
 	 * corresponding to our current CPU expects us here. See the
diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
index 58397881e5f31..39042f0878791 100644
--- a/arch/arm64/kvm/vgic/vgic.c
+++ b/arch/arm64/kvm/vgic/vgic.c
@@ -1194,10 +1194,22 @@ void kvm_vgic_flush_hwstate(struct kvm_vcpu *vcpu)
 		vgic_v4_commit(vcpu);
 }
 
-void kvm_vgic_load(struct kvm_vcpu *vcpu)
+void __vgic_load(struct kvm_vcpu *vcpu, bool exiting_wfi)
 {
 	const struct vgic_dist *dist = &vcpu->kvm->arch.vgic;
 
+	/*
+	 *	InW	ExW	What
+	 *	0	0	load (standard load)
+	 *	0	1	???? (not in WFI, but exiting WFI???)
+	 *	1	0	skip (load from s.i while unblocking)
+	 *	1	1	load (load from becoming resident in WFI)
+	 */
+	if (vcpu_get_flag(vcpu, IN_WFI) && !exiting_wfi)
+		return;
+	if (exiting_wfi)
+		vcpu_clear_flag(vcpu, IN_WFI);
+
 	if (unlikely(!irqchip_in_kernel(vcpu->kvm) || !vgic_initialized(vcpu->kvm))) {
 		if (has_vhe() && static_branch_unlikely(&kvm_vgic_global_state.gicv3_cpuif))
 			__vgic_v3_activate_traps(&vcpu->arch.vgic_cpu.vgic_v3);
@@ -1222,10 +1234,22 @@ void kvm_vgic_load(struct kvm_vcpu *vcpu)
 	}
 }
 
-void kvm_vgic_put(struct kvm_vcpu *vcpu)
+void __vgic_put(struct kvm_vcpu *vcpu, bool entering_wfi)
 {
 	const struct vgic_dist *dist = &vcpu->kvm->arch.vgic;
 
+	/*
+	 *	InW	EnW	What
+	 *	0	0	save (standard put)
+	 *	0	1	save (put from becoming non-resident in WFI)
+	 *	1	0	skip (put from s.o. while blocking)
+	 *	1	1	???? (in WFI, but entering WFI???)
+	 */
+	if (vcpu_get_flag(vcpu, IN_WFI) && !entering_wfi)
+		return;
+	if (entering_wfi)
+		vcpu_set_flag(vcpu, IN_WFI);
+
 	if (unlikely(!irqchip_in_kernel(vcpu->kvm) || !vgic_initialized(vcpu->kvm))) {
 		if (has_vhe() && static_branch_unlikely(&kvm_vgic_global_state.gicv3_cpuif))
 			__vgic_v3_deactivate_traps(&vcpu->arch.vgic_cpu.vgic_v3);
diff --git a/arch/arm64/kvm/vgic/vgic.h b/arch/arm64/kvm/vgic/vgic.h
index 71c481ddd98d6..4668c2aaafb63 100644
--- a/arch/arm64/kvm/vgic/vgic.h
+++ b/arch/arm64/kvm/vgic/vgic.h
@@ -537,4 +537,10 @@ static inline bool vgic_supports_direct_irqs(struct kvm *kvm)
 int vgic_its_debug_init(struct kvm_device *dev);
 void vgic_its_debug_destroy(struct kvm_device *dev);
 
+void __vgic_load(struct kvm_vcpu *vcpu, bool exiting_wfi);
+void __vgic_put(struct kvm_vcpu *vcpu, bool entering_wfi);
+
+#define kvm_vgic_load(v)	__vgic_load(v, false);
+#define kvm_vgic_put(v)		__vgic_put(v, false);
+
 #endif
diff --git a/include/kvm/arm_vgic.h b/include/kvm/arm_vgic.h
index 4b2c41917b77c..1df138895ed8b 100644
--- a/include/kvm/arm_vgic.h
+++ b/include/kvm/arm_vgic.h
@@ -706,9 +706,6 @@ bool kvm_vgic_map_is_active(struct kvm_vcpu *vcpu, unsigned int vintid);
 
 int kvm_vgic_vcpu_pending_irq(struct kvm_vcpu *vcpu);
 
-void kvm_vgic_load(struct kvm_vcpu *vcpu);
-void kvm_vgic_put(struct kvm_vcpu *vcpu);
-
 u16 vgic_v3_get_eisr(struct kvm_vcpu *vcpu);
 u16 vgic_v3_get_elrsr(struct kvm_vcpu *vcpu);
 u64 vgic_v3_get_misr(struct kvm_vcpu *vcpu);
-- 
2.47.3


