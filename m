Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E62F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 13:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OnNuSn/9;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=usuhEcPe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QWtfq9tPFtn6df6SuEo/xmstfogC+nXSVotbWrudyXk=; b=OnNuSn/9EtRx6K
	BAAEG1GV7WcGaMSGKMpy/CgVGby/agHDQxZmUdPhuoGHl9buGfad9cvVTH6bGHDoZq/TmKp1amVFu
	71udMxkX98v1BDdl7V6+OAlwqrh2eZcM+AQy+6rOWE2VIBjv99amk6/O7CtjooDH451WldikHpmSk
	K3Ot3mkXakf6adhfOCZMF2WqKgj7fsDDaisM7o91gxF/9y/67dn3/XpQSABP2taIif8LENcZAJlgf
	5pA5FUI9FKWuyHXxvicFA9JRM6qN9xmUO5CFpAaWOQeN3MmLqDoSnH0tPvjm5yGqG2wsjzcQvcQ8l
	Ln42hhKCWTmJ4/cSQtXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaChI-00000003cbt-1oFA;
	Sun, 06 Dec 2026 13:54:36 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaChF-00000003caX-32A3
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 13:54:35 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1C27D14BF;
	Sun,  6 Dec 2026 05:54:30 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id DF52D3F632;
	Sun,  6 Dec 2026 05:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565272; bh=9gMTSm3MLVb8PQ0BqeG0dUTXhCIMJd14RGP9J95Fudc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=usuhEcPeJb21KAeCWCJrStUQCU+yGhyE0lE9GXa049RSZJIU6jNHY4DovzMNcfhr9
	 D5+c9oM0y4BROt5fYDZG9rq/Ona+lKjDoBZk2EFNb74ICUAX8A9WoFVE6wTPpiDNUL
	 d+55Ph72hwWeLgFLXDqXey44ZmPcWO0HeCUxeIvQ=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Ricardo Koller <ricarkol@google.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 03/10] KVM: arm64: Stop vSGI enablement on state transfer errors
Date: Sun,  6 Dec 2026 13:53:47 +0000
Message-Id: <20261206135354.1519499-4-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206135354.1519499-1-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_055433_839801_6AC04FDA 
X-CRM114-Status: GOOD (  15.03  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vgic_v4_enable_vsgis() sets irq->hw before activating the SGI and
clears pending_latch even if transferring the pending state fails,
leaving the guest with partially switched SGIs.

Set irq->hw only after activation succeeds, and clear pending_latch
only after the pending transfer succeeds. On error, drop the lock and
reference and return it so the caller marks the VM dead before resuming
the guest.

After a failed activation, irq->hw stays clear to match the IRQ core.
If the pending transfer fails after activation, irq->hw stays set and
pending_latch is kept; only clearing pending can fail (setting it is a
write to GITS_SGIR), so a late CLEAR cannot cause a duplicate SGI.

Fixes: bacf2c60548b ("KVM: arm64: GICv4.1: Allow SGIs to switch between HW and SW interrupts")
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/vgic/vgic-v4.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
index b4f8e5653bf9..fd0e7b2521c8 100644
--- a/arch/arm64/kvm/vgic/vgic-v4.c
+++ b/arch/arm64/kvm/vgic/vgic-v4.c
@@ -112,10 +112,10 @@ static void vgic_v4_sync_sgi_config(struct its_vpe *vpe, struct vgic_irq *irq)
 	vpe->sgi_config[irq->intid].priority	= irq->priority;
 }
 
-static void vgic_v4_enable_vsgis(struct kvm_vcpu *vcpu)
+static int vgic_v4_enable_vsgis(struct kvm_vcpu *vcpu)
 {
 	struct its_vpe *vpe = &vcpu->arch.vgic_cpu.vgic_v3.its_vpe;
-	int i;
+	int i, ret = 0;
 
 	/*
 	 * With GICv4.1, every virtual SGI can be directly injected. So
@@ -126,14 +126,12 @@ static void vgic_v4_enable_vsgis(struct kvm_vcpu *vcpu)
 		struct vgic_irq *irq = vgic_get_vcpu_irq(vcpu, i);
 		struct irq_desc *desc;
 		unsigned long flags;
-		int ret;
 
 		raw_spin_lock_irqsave(&irq->irq_lock, flags);
 
 		if (irq->hw)
 			goto unlock;
 
-		irq->hw = true;
 		irq->host_irq = irq_find_mapping(vpe->sgi_domain, i);
 
 		/* Transfer the full irq state to the vPE */
@@ -141,18 +139,24 @@ static void vgic_v4_enable_vsgis(struct kvm_vcpu *vcpu)
 		desc = irq_to_desc(irq->host_irq);
 		ret = irq_domain_activate_irq(irq_desc_get_irq_data(desc),
 					      false);
-		if (!WARN_ON(ret)) {
-			/* Transfer pending state */
-			ret = irq_set_irqchip_state(irq->host_irq,
-						    IRQCHIP_STATE_PENDING,
-						    irq->pending_latch);
-			WARN_ON(ret);
+		if (ret)
+			goto unlock;
+
+		irq->hw = true;
+		/* Transfer the pending state, keep the latch if that fails */
+		ret = irq_set_irqchip_state(irq->host_irq,
+					    IRQCHIP_STATE_PENDING,
+					    irq->pending_latch);
+		if (!ret)
 			irq->pending_latch = false;
-		}
 	unlock:
 		raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
 		vgic_put_irq(vcpu->kvm, irq);
+		if (ret)
+			return ret;
 	}
+
+	return 0;
 }
 
 static int vgic_v4_disable_vsgis(struct kvm_vcpu *vcpu)
@@ -196,6 +200,7 @@ void vgic_v4_configure_vsgis(struct kvm *kvm)
 	struct vgic_dist *dist = &kvm->arch.vgic;
 	struct kvm_vcpu *vcpu;
 	unsigned long i;
+	int ret;
 
 	lockdep_assert_held(&kvm->arch.config_lock);
 
@@ -203,8 +208,10 @@ void vgic_v4_configure_vsgis(struct kvm *kvm)
 
 	kvm_for_each_vcpu(i, vcpu, kvm) {
 		if (dist->nassgireq)
-			vgic_v4_enable_vsgis(vcpu);
-		else if (vgic_v4_disable_vsgis(vcpu)) {
+			ret = vgic_v4_enable_vsgis(vcpu);
+		else
+			ret = vgic_v4_disable_vsgis(vcpu);
+		if (ret) {
 			/* There is no way back from a partial switch */
 			kvm_vm_dead(kvm);
 			break;
-- 
2.34.1


