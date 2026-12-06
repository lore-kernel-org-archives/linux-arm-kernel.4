Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B913606A337
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 13:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G9cRJ75K;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Knov3Kge
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xmYdyE8hyOWfqAKJAKOPuSr7cJB64S2uAHkN/vJ+tgM=; b=G9cRJ75KJklQqR
	NJCnc5eRQL0bYZ5K4Xn5Q1u10NbsuUagCsD2RotponsKhNngXVu+l6y75A4P5RVMvq5wwPPVIbBPS
	676UckVbj4BwzMq+ZQ+Eha6dk4sbqBRDUqVIXlgWps/xdMJUoIhsQlOuHXQy4Yr9d+M4tZv7aQrDQ
	WKUQcWoP73Pf4cbzxCulglR/Da3eR8/n+07pIdi4eeTTyD+mlwvb5kucN7+YxOLGOuk9FVt2EbLqg
	N6XH6w+biA84Qvcm+p9lC5YwEs0/D+Rug/Bwg33DkrZTsiYrPkyaqLpfsSjT/QZmUqBPkPSXSmIhL
	IALHSXuFvxe2nCzpL3HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaChn-00000003cwF-1jrp;
	Sun, 06 Dec 2026 13:55:07 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaChk-00000003ctv-211S
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 13:55:06 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1310014BF;
	Sun,  6 Dec 2026 05:55:01 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D57B03F632;
	Sun,  6 Dec 2026 05:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565303; bh=V/kkQydYxEUhNqCaTdQHaaf+lxU7IkKhKKg2KJKka54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Knov3KgeokuySypOCLS9FWCZ8QDTMRqPm+qY6hUzLutSKpxcjz4Cq9PzI1t49CI8i
	 W9xsRglS3aalQvsPJUIOU5xIoqDYUvZiuIj9VbRtRb5oseaa3Ml5rHX5KMHMKBSfR/
	 qE6GmwmvqfyVkfOfVGGVICjUzo7taHQ87BUmMMz4=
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
Subject: [PATCH 07/10] KVM: arm64: Synchronize vSGI state when restoring GICD_CTLR
Date: Sun,  6 Dec 2026 13:53:51 +0000
Message-Id: <20261206135354.1519499-8-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206135354.1519499-1-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_055504_822817_05311295 
X-CRM114-Status: GOOD (  17.29  )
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

Userspace writes to GICD_CTLR update dist->nassgireq without moving
vSGIs between HW and SW. On a VM that has already run (such as reset or
in-place restore), the restored nASSGIreq does not take effect until
the guest next toggles it.

Move the nASSGIreq switch and distributor-enable queueing into a shared
helper called by both guest and userspace writes. On a fresh VM, vSGIs
now move to HW before userspace restores redistributor registers, which
relies on the previous patch propagating SGI enable state to the ITS.

Unlike the guest, userspace can clear nASSGIreq while the distributor
remains enabled. Queue each SGI as soon as it moves to SW so pending
SGIs are not stranded.

Userspace writes hold kvm->lock, all vCPU mutexes, and config_lock, so
the switch runs in sleepable context with no vCPU running. Return -EIO
if vgic_v4_configure_vsgis() fails and marks the VM dead.

Fixes: 2291ff2f2a56 ("KVM: arm64: GICv4.1: Plumb SGI implementation selection in the distributor")
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/vgic/vgic-mmio-v3.c | 37 ++++++++++++++++++++++--------
 arch/arm64/kvm/vgic/vgic-v4.c      | 12 ++++++++--
 arch/arm64/kvm/vgic/vgic.h         |  2 +-
 3 files changed, 38 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-mmio-v3.c b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
index f97bf8fc3a79..66d7dc71d7c7 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
@@ -115,6 +115,29 @@ static unsigned long vgic_mmio_read_v3_misc(struct kvm_vcpu *vcpu,
 	return value;
 }
 
+/*
+ * Called with config_lock held after the guest or userspace has written
+ * GICD_CTLR. If the vSGIs can't be switched, the VM is marked dead.
+ */
+static int vgic_v3_ctlr_updated(struct kvm *kvm, bool was_enabled,
+				bool was_hwsgi)
+{
+	struct vgic_dist *dist = &kvm->arch.vgic;
+	int ret;
+
+	/* Switching HW SGIs? */
+	if (was_hwsgi != dist->nassgireq) {
+		ret = vgic_v4_configure_vsgis(kvm);
+		if (ret)
+			return ret;
+	}
+
+	if (!was_enabled && dist->enabled)
+		vgic_queue_pending_irqs(kvm);
+
+	return 0;
+}
+
 static void vgic_mmio_write_v3_misc(struct kvm_vcpu *vcpu,
 				    gpa_t addr, unsigned int len,
 				    unsigned long val)
@@ -142,13 +165,9 @@ static void vgic_mmio_write_v3_misc(struct kvm_vcpu *vcpu,
 			val |= FIELD_PREP(GICD_CTLR_nASSGIreq, is_hwsgi);
 		}
 
-		/* Switching HW SGIs? */
 		dist->nassgireq = val & GICD_CTLR_nASSGIreq;
-		if (is_hwsgi != dist->nassgireq)
-			vgic_v4_configure_vsgis(vcpu->kvm);
-
-		if (!was_enabled && dist->enabled)
-			vgic_queue_pending_irqs(vcpu->kvm);
+		/* On failure, the vCPU exits on KVM_REQ_VM_DEAD */
+		vgic_v3_ctlr_updated(vcpu->kvm, was_enabled, is_hwsgi);
 
 		if (vgic_supports_direct_sgis(vcpu->kvm) &&
 		    was_enabled != dist->enabled)
@@ -205,6 +224,7 @@ static int vgic_mmio_uaccess_write_v3_misc(struct kvm_vcpu *vcpu,
 		}
 	case GICD_CTLR: {
 		bool was_enabled = dist->enabled;
+		bool was_hwsgi = dist->nassgireq;
 
 		/* Not a GICv4.1? No HW SGIs */
 		if (!vgic_supports_direct_sgis(vcpu->kvm))
@@ -212,10 +232,7 @@ static int vgic_mmio_uaccess_write_v3_misc(struct kvm_vcpu *vcpu,
 
 		dist->enabled = val & GICD_CTLR_ENABLE_SS_G1;
 		dist->nassgireq = val & GICD_CTLR_nASSGIreq;
-
-		if (!was_enabled && dist->enabled)
-			vgic_queue_pending_irqs(vcpu->kvm);
-		return 0;
+		return vgic_v3_ctlr_updated(vcpu->kvm, was_enabled, was_hwsgi);
 	}
 	}
 
diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
index b2fd23366aff..d9b3ea783bbd 100644
--- a/arch/arm64/kvm/vgic/vgic-v4.c
+++ b/arch/arm64/kvm/vgic/vgic-v4.c
@@ -196,6 +196,11 @@ static int vgic_v4_disable_vsgis(struct kvm_vcpu *vcpu)
 
 		desc = irq_to_desc(irq->host_irq);
 		irq_domain_deactivate_irq(irq_desc_get_irq_data(desc));
+
+		/* This is now a SW interrupt, queue it if it is pending */
+		vgic_queue_irq_unlock(vcpu->kvm, irq, flags);
+		vgic_put_irq(vcpu->kvm, irq);
+		continue;
 	unlock:
 		raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
 		vgic_put_irq(vcpu->kvm, irq);
@@ -206,12 +211,12 @@ static int vgic_v4_disable_vsgis(struct kvm_vcpu *vcpu)
 	return 0;
 }
 
-void vgic_v4_configure_vsgis(struct kvm *kvm)
+int vgic_v4_configure_vsgis(struct kvm *kvm)
 {
 	struct vgic_dist *dist = &kvm->arch.vgic;
 	struct kvm_vcpu *vcpu;
 	unsigned long i;
-	int ret;
+	int ret = 0;
 
 	lockdep_assert_held(&kvm->arch.config_lock);
 
@@ -225,11 +230,14 @@ void vgic_v4_configure_vsgis(struct kvm *kvm)
 		if (ret) {
 			/* There is no way back from a partial switch */
 			kvm_vm_dead(kvm);
+			ret = -EIO;
 			break;
 		}
 	}
 
 	kvm_arm_resume_guest(kvm);
+
+	return ret;
 }
 
 /*
diff --git a/arch/arm64/kvm/vgic/vgic.h b/arch/arm64/kvm/vgic/vgic.h
index 595552aef444..3d547ec5a581 100644
--- a/arch/arm64/kvm/vgic/vgic.h
+++ b/arch/arm64/kvm/vgic/vgic.h
@@ -483,7 +483,7 @@ int vgic_its_invall(struct kvm_vcpu *vcpu);
 
 int vgic_v4_init(struct kvm *kvm);
 void vgic_v4_teardown(struct kvm *kvm);
-void vgic_v4_configure_vsgis(struct kvm *kvm);
+int vgic_v4_configure_vsgis(struct kvm *kvm);
 void vgic_v4_get_vlpi_state(struct vgic_irq *irq, bool *val);
 int vgic_v4_request_vpe_irq(struct kvm_vcpu *vcpu, int irq);
 
-- 
2.34.1


