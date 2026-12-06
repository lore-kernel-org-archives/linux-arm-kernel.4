Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28350606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 13:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zCl7atsN;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sfvo91z2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KpFcAxw843mVaX1c324ptzekJ/C/kunB3xAkqJZaVTg=; b=zCl7atsNlxUCRu
	0oQE2wsFQkG3UqbqD2mZgVLBafz5QPQOrztbu7tEjTVkLCpUq8rSNDomOQPhbhJrY/UQPHzRSUBdB
	rr1Uf/YojF0ssEqYQoUvhpb2kzySWygo6EMLBB9nq51fBC6HLRTxQVEZ6V28nxgZgyzRHWoQ4G90w
	vKpocvVOpVAj3bfu/6Apgg6Eq6t5diSN3n3vyGyiyBbBucbFzY/w3sRYll2OJX3AS6s6FEAQWXp/Q
	Oh2yU8E/rkzC07kCzgA31DnbWWwsgcjTjDtzPPSclxdqr+cxp9m6B0wFcxvZ2vSatQR5mfGoZcg17
	kQplWgZ9hnjbhE8WOgLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaChe-00000003cp0-4C2F;
	Sun, 06 Dec 2026 13:54:59 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaChd-00000003co7-1iYS
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 13:54:58 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 524581477;
	Sun,  6 Dec 2026 05:54:53 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 20D383F632;
	Sun,  6 Dec 2026 05:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565296; bh=XuCkpP1LvetaHai3PmvS7vn75ZfXWiQvHxMV3BX7TT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=sfvo91z2mno4EUPmRm8Ai5tHhztXEgpVBy0sOLOcXp/YjXC+f6p2YTK2i9ASa4mDg
	 hRarQUBsBXj2Yr5gtzPiL4rFi0mqHqCi6qRzLLh0Urzi6ee0BQRMyVkjjJA8HtPVrS
	 8T0OM3d4VyMRORvtNVxqHw3enJvzX5uF9pXINkMo=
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
Subject: [PATCH 06/10] KVM: arm64: vgic: Pass the enable state of HW SGIs to the ITS
Date: Sun,  6 Dec 2026 13:53:50 +0000
Message-Id: <20261206135354.1519499-7-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206135354.1519499-1-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_055457_588373_869AC3A8 
X-CRM114-Status: GOOD (  14.86  )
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

With direct vSGIs, the ITS holds each SGI's enable state in the vPE's
sgi_config. Guest writes to GICR_ISENABLER0/ICENABLER0 currently use
enable_irq()/disable_irq_nosync() on the host IRQ, while userspace
accessors do not update the ITS at all.

Because vgic_v4_enable_vsgis() only activates the host IRQs, their
descriptors remain disabled and masked. disable_irq_nosync() therefore
only bumps the disable depth and never reaches the ITS, leaving the SGI
enabled in hardware.

Update sgi_config and send a VSGI command for both guest and userspace
enable/disable writes, matching group and priority updates. On failure,
the hardware enable state is unknown, so mark the VM dead and return
-EIO to userspace (a guest vCPU exits on KVM_REQ_VM_DEAD). Group and
priority updates continue to only warn.

Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/vgic/vgic-mmio.c | 69 ++++++++++++++++++++++++---------
 1 file changed, 51 insertions(+), 18 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-mmio.c b/arch/arm64/kvm/vgic/vgic-mmio.c
index fddb9da0403d..af84f18d057b 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio.c
@@ -66,6 +66,22 @@ static void vgic_update_vsgi(struct vgic_irq *irq)
 	WARN_ON(its_prop_update_vsgi(irq->host_irq, irq->priority, irq->group));
 }
 
+/*
+ * Must be called with the irq_lock held. On failure, the caller must mark
+ * the VM dead once it has dropped the lock.
+ */
+static int vgic_set_hw_sgi_enable(struct vgic_irq *irq, bool enable)
+{
+	struct its_vpe *vpe = &irq->target_vcpu->arch.vgic_cpu.vgic_v3.its_vpe;
+
+	if (irq->enabled == enable)
+		return 0;
+
+	irq->enabled = enable;
+	vpe->sgi_config[irq->intid].enabled = enable;
+	return its_prop_update_vsgi(irq->host_irq, irq->priority, irq->group);
+}
+
 void vgic_mmio_write_group(struct kvm_vcpu *vcpu, gpa_t addr,
 			   unsigned int len, unsigned long val)
 {
@@ -126,17 +142,14 @@ void vgic_mmio_write_senable(struct kvm_vcpu *vcpu,
 
 		raw_spin_lock_irqsave(&irq->irq_lock, flags);
 		if (irq->hw && vgic_irq_is_sgi(irq->intid)) {
-			if (!irq->enabled) {
-				struct irq_data *data;
-
-				irq->enabled = true;
-				data = &irq_to_desc(irq->host_irq)->irq_data;
-				while (irqd_irq_disabled(data))
-					enable_irq(irq->host_irq);
-			}
+			int ret = vgic_set_hw_sgi_enable(irq, true);
 
 			raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
 			vgic_put_irq(vcpu->kvm, irq);
+			if (ret) {
+				kvm_vm_dead(vcpu->kvm);
+				return;
+			}
 
 			continue;
 		} else if (vgic_irq_is_mapped_level(irq)) {
@@ -167,20 +180,24 @@ void vgic_mmio_write_cenable(struct kvm_vcpu *vcpu,
 			     unsigned long val)
 {
 	u32 intid = VGIC_ADDR_TO_INTID(addr, 1);
-	int i;
+	int i, ret = 0;
 	unsigned long flags;
 
 	for_each_set_bit(i, &val, len * 8) {
 		struct vgic_irq *irq = vgic_get_vcpu_irq(vcpu, intid + i);
 
 		raw_spin_lock_irqsave(&irq->irq_lock, flags);
-		if (irq->hw && vgic_irq_is_sgi(irq->intid) && irq->enabled)
-			disable_irq_nosync(irq->host_irq);
-
-		irq->enabled = false;
+		if (irq->hw && vgic_irq_is_sgi(irq->intid))
+			ret = vgic_set_hw_sgi_enable(irq, false);
+		else
+			irq->enabled = false;
 
 		raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
 		vgic_put_irq(vcpu->kvm, irq);
+		if (ret) {
+			kvm_vm_dead(vcpu->kvm);
+			return;
+		}
 	}
 }
 
@@ -189,17 +206,26 @@ int vgic_uaccess_write_senable(struct kvm_vcpu *vcpu,
 			       unsigned long val)
 {
 	u32 intid = VGIC_ADDR_TO_INTID(addr, 1);
-	int i;
+	int i, ret = 0;
 	unsigned long flags;
 
 	for_each_set_bit(i, &val, len * 8) {
 		struct vgic_irq *irq = vgic_get_vcpu_irq(vcpu, intid + i);
 
 		raw_spin_lock_irqsave(&irq->irq_lock, flags);
-		irq->enabled = true;
-		vgic_queue_irq_unlock(vcpu->kvm, irq, flags);
+		if (irq->hw && vgic_irq_is_sgi(irq->intid)) {
+			ret = vgic_set_hw_sgi_enable(irq, true);
+			raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
+		} else {
+			irq->enabled = true;
+			vgic_queue_irq_unlock(vcpu->kvm, irq, flags);
+		}
 
 		vgic_put_irq(vcpu->kvm, irq);
+		if (ret) {
+			kvm_vm_dead(vcpu->kvm);
+			return -EIO;
+		}
 	}
 
 	return 0;
@@ -210,17 +236,24 @@ int vgic_uaccess_write_cenable(struct kvm_vcpu *vcpu,
 			       unsigned long val)
 {
 	u32 intid = VGIC_ADDR_TO_INTID(addr, 1);
-	int i;
+	int i, ret = 0;
 	unsigned long flags;
 
 	for_each_set_bit(i, &val, len * 8) {
 		struct vgic_irq *irq = vgic_get_vcpu_irq(vcpu, intid + i);
 
 		raw_spin_lock_irqsave(&irq->irq_lock, flags);
-		irq->enabled = false;
+		if (irq->hw && vgic_irq_is_sgi(irq->intid))
+			ret = vgic_set_hw_sgi_enable(irq, false);
+		else
+			irq->enabled = false;
 		raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
 
 		vgic_put_irq(vcpu->kvm, irq);
+		if (ret) {
+			kvm_vm_dead(vcpu->kvm);
+			return -EIO;
+		}
 	}
 
 	return 0;
-- 
2.34.1


