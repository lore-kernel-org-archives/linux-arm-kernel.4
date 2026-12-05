Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA2A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 10:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FHTYsjrJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mnj27uu+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H50bnE63hm84q5fMos9yrLZkCh8WaY0qBxU08WGJbtc=; b=FHTYsjrJStP21c
	cf1URbxv2K1dQDgtwsROgecSTwO0hEs58xPywHB6/H+GjolKnZAtMQj/For9xtVYG+3+xwYlWRnRu
	gys46akZaEGOqYEigkdh4Tyr8eWC/FvivwoTeRH6lrS+eAR6JtpTw562Q2fDI+dh9lE2oXwbNBG04
	blTI992lcfvZ6M+Tze3N49A8+rm6GuVXLPcYRjk9uNzGIJc5/NsIwxVe0/WRtD66qp1bRio4VDKvX
	5gBiceZvUKSwbuO2zZTr0Ad0EkV/yxci2C/gzRMd2gm5HZONeNHfuUYr1FIjZ5l2ovWXBSokr+Qq6
	9Njuzjo6ClcATNL9SmzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnFN-00000002JUU-00sz;
	Sat, 05 Dec 2026 10:44:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnDE-00000002I2L-1KvE
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 10:41:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1808B43732;
	Sat,  5 Dec 2026 10:41:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4ECA1F00A1E;
	Sat,  5 Dec 2026 10:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467312;
	bh=H50bnE63hm84q5fMos9yrLZkCh8WaY0qBxU08WGJbtc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mnj27uu+GK2g+GACbv39XwbSyydU1D6ak2Hdbsaj3wW+rZePHlJuh76ZGYDQWZojv
	 biMOMZd81wa3XCPc9gsL+2+Z+wVsiEmBetNyrlIJSH6NO4xLXQkq7RC6PJ2yOtdIDJ
	 pKNhpLw4V85s+xBHK40JOnxvBVBYwiORGNJAthdWJRT8aEbfmcZ1BEOWL6X/Iga/C6
	 zmKe8DmSn1FgUQCESRUpUANDjY6UcBeZQnvILaJ0STSFBJrs9sEKhbBj7liaETNGPW
	 n2MwO/o2zBJmesNYt//MwLRV1Ol7AWHWFtQQstuPXlrEUSQ9vVws//BQA7zac66Xxe
	 f8QVM1i2D6z2Q==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnDC-00000007UZr-0aA6;
	Sat, 05 Dec 2026 10:41:50 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH 6.1.y 5/5] KVM: arm64: vgic: Linearise AP list pruning process
Date: Sat,  5 Dec 2026 10:41:44 +0000
Message-ID: <20261205104145.1432112-6-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205104145.1432112-1-maz@kernel.org>
References: <20261205104145.1432112-1-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, pbonzini@redhat.com, stable@vger.kernel.org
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

commit 504fa43c028d491fd772eb9c264d56bd68a75460 upstream.

The algorithm used to prune IRQs sitting in the AP list has a quadratic
complexity, as any concurrent change in the list results in a restart of
the processing. The locking is also rather complicated, as we have to
take the locks for both source and target vcpus, plus the per-irq lock.

While this has served us well so far, people are finding new and amusing
ways to abuse the locking and perform a DoS on the host. Not fun.

Instead, switch to a linear approach where potentially moved IRQs are
taken off the AP list and then dispatched onto their new targets. This
simplifies the locking (only one vcpu lock at any given time), and only
the interrupts that have been changed during that process are evaluated
again. This allows the pruning process to converge much quicker.

[maz: locking/freeing adapted to the older code base]
Signed-off-by: Marc Zyngier <maz@kernel.org>
Reviewed-by: Oliver Upton <oupton@kernel.org>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/vgic/vgic.c | 170 +++++++++++++++++++------------------
 1 file changed, 87 insertions(+), 83 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
index 7c49b113b1f60..a5c63b7f59353 100644
--- a/arch/arm64/kvm/vgic/vgic.c
+++ b/arch/arm64/kvm/vgic/vgic.c
@@ -610,6 +610,26 @@ int kvm_vgic_set_owner(struct kvm_vcpu *vcpu, unsigned int intid, void *owner)
 	return ret;
 }
 
+/*
+ * This helper checks the target *and* does the laundry, nuking the irq off
+ * the ap_list when necessary, and doing the refcount drop on LPIs. -ENOENT
+ * is returned when LPI release is warranted.
+ */
+static struct kvm_vcpu *vgic_predict_target(struct kvm *kvm, struct vgic_irq *irq)
+{
+	struct kvm_vcpu *target;
+
+	lockdep_assert_held(&irq->irq_lock);
+
+	target = vgic_target_oracle(irq);
+	if (!target) {
+		list_del(&irq->ap_list);
+		irq->vcpu = NULL;
+	}
+
+	return target;
+}
+
 /**
  * vgic_prune_ap_list - Remove non-relevant interrupts from the list
  *
@@ -621,109 +641,93 @@ int kvm_vgic_set_owner(struct kvm_vcpu *vcpu, unsigned int intid, void *owner)
 static void vgic_prune_ap_list(struct kvm_vcpu *vcpu)
 {
 	struct vgic_cpu *vgic_cpu = &vcpu->arch.vgic_cpu;
+	DECLARE_BITMAP(pend_map, VGIC_V3_MAX_CPUS) = {};
+	DECLARE_BITMAP(kick_map, VGIC_V3_MAX_CPUS) = {};
+	struct kvm_vcpu *irq_target;
 	struct vgic_irq *irq, *tmp;
+	LIST_HEAD(culling_list);
+	int i;
 
 	DEBUG_SPINLOCK_BUG_ON(!irqs_disabled());
 
-retry:
 	raw_spin_lock(&vgic_cpu->ap_list_lock);
 
 	list_for_each_entry_safe(irq, tmp, &vgic_cpu->ap_list_head, ap_list) {
-		struct kvm_vcpu *target_vcpu, *vcpuA, *vcpuB;
-		bool target_vcpu_needs_kick = false;
-
 		raw_spin_lock(&irq->irq_lock);
-
 		BUG_ON(vcpu != irq->vcpu);
 
-		target_vcpu = vgic_target_oracle(irq);
-
-		if (!target_vcpu) {
-			/*
-			 * We don't need to process this interrupt any
-			 * further, move it off the list.
-			 */
-			list_del(&irq->ap_list);
-			irq->vcpu = NULL;
-			raw_spin_unlock(&irq->irq_lock);
-
-			/*
-			 * This vgic_put_irq call matches the
-			 * vgic_get_irq_kref in vgic_queue_irq_unlock,
-			 * where we added the LPI to the ap_list. As
-			 * we remove the irq from the list, we drop
-			 * also drop the refcount.
-			 */
-			vgic_put_irq(vcpu->kvm, irq);
-			continue;
-		}
-
-		if (target_vcpu == vcpu) {
-			/* We're on the right CPU */
+		/*
+		 * We skip the processing of an irq in a few cases:
+		 * - the irq is on the correct target: nothing to do.
+		 * - the target is NULL: vgic_predict_target() will have
+		 *   culled the irq from the ap_list.
+		 * - we get an error back: the LPI has been deleted.
+		 */
+		irq_target = vgic_predict_target(vcpu->kvm, irq);
+		if (irq_target == vcpu || IS_ERR_OR_NULL(irq_target)) {
 			raw_spin_unlock(&irq->irq_lock);
+			if (!irq_target)
+				vgic_put_irq(vcpu->kvm, irq);
 			continue;
 		}
 
 		/*
-		 * This interrupt looks like it has to be migrated,
-		 * make sure it is kept alive while locks are dropped.
+		 * Snapshot the vcpus to visit (more may be added later),
+		 * and move the IRQ onto the culling list.
 		 */
-		vgic_get_irq_kref(irq);
-
+		__set_bit(irq_target->vcpu_id, pend_map);
+		list_move_tail(&irq->ap_list, &culling_list);
 		raw_spin_unlock(&irq->irq_lock);
-		raw_spin_unlock(&vgic_cpu->ap_list_lock);
-
-		/*
-		 * Ensure locking order by always locking the smallest
-		 * ID first.
-		 */
-		if (vcpu->vcpu_id < target_vcpu->vcpu_id) {
-			vcpuA = vcpu;
-			vcpuB = target_vcpu;
-		} else {
-			vcpuA = target_vcpu;
-			vcpuB = vcpu;
-		}
-
-		raw_spin_lock(&vcpuA->arch.vgic_cpu.ap_list_lock);
-		raw_spin_lock_nested(&vcpuB->arch.vgic_cpu.ap_list_lock,
-				      SINGLE_DEPTH_NESTING);
-		raw_spin_lock(&irq->irq_lock);
-
-		/*
-		 * If the interrupt is still ours and its affinity has
-		 * been preserved, move it around. Otherwise, it means
-		 * things have changed while the interrupt was unlocked
-		 * (it may even have been taken off the list with its
-		 * affinity left untouched), and we need to replay this.
-		 *
-		 * In all cases, we cannot trust the list not to have
-		 * changed, so we restart from the beginning.
-		 */
-		if (irq->vcpu == vcpu && target_vcpu == vgic_target_oracle(irq)) {
-			struct vgic_cpu *new_cpu = &target_vcpu->arch.vgic_cpu;
-
-			list_del(&irq->ap_list);
-			irq->vcpu = target_vcpu;
-			list_add_tail(&irq->ap_list, &new_cpu->ap_list_head);
-			target_vcpu_needs_kick = true;
-		}
-
-		raw_spin_unlock(&irq->irq_lock);
-		raw_spin_unlock(&vcpuB->arch.vgic_cpu.ap_list_lock);
-		raw_spin_unlock(&vcpuA->arch.vgic_cpu.ap_list_lock);
-
-		vgic_put_irq(vcpu->kvm, irq);
-
-		if (target_vcpu_needs_kick) {
-			kvm_make_request(KVM_REQ_IRQ_PENDING, target_vcpu);
-			kvm_vcpu_kick(target_vcpu);
-		}
-
-		goto retry;
 	}
 
 	raw_spin_unlock(&vgic_cpu->ap_list_lock);
+
+retry:
+	BUG_ON(bitmap_empty(pend_map, VGIC_V3_MAX_CPUS) != list_empty(&culling_list));
+
+	for_each_set_bit(i, pend_map, VGIC_V3_MAX_CPUS) {
+		struct kvm_vcpu *target = kvm_get_vcpu_by_id(vcpu->kvm, i);
+
+		guard(raw_spinlock)(&target->arch.vgic_cpu.ap_list_lock);
+
+		list_for_each_entry_safe(irq, tmp, &culling_list, ap_list) {
+			raw_spin_lock(&irq->irq_lock);
+
+			/*
+			 * Check again, now that we hold all the locks.  If
+			 * the irq has been moved again, leave it for later.
+			 */
+			irq_target = vgic_predict_target(vcpu->kvm, irq);
+			if (IS_ERR_OR_NULL(irq_target)) {
+				raw_spin_unlock(&irq->irq_lock);
+				vgic_put_irq(vcpu->kvm, irq);
+				continue;
+			}
+			/* Catch a potential affinity change */
+			if (irq_target != target) {
+				raw_spin_unlock(&irq->irq_lock);
+				__set_bit(irq_target->vcpu_id, pend_map);
+				continue;
+			}
+
+			irq->vcpu = target;
+			list_move_tail(&irq->ap_list, &target->arch.vgic_cpu.ap_list_head);
+			__set_bit(target->vcpu_id, kick_map);
+			raw_spin_unlock(&irq->irq_lock);
+		}
+
+		__clear_bit(i, pend_map);
+	}
+
+	/* Leftovers? Same player shoot again! */
+	if (unlikely(!list_empty(&culling_list)))
+		goto retry;
+
+	for_each_set_bit(i, kick_map, VGIC_V3_MAX_CPUS) {
+		irq_target = kvm_get_vcpu_by_id(vcpu->kvm, i);
+		kvm_make_request(KVM_REQ_IRQ_PENDING, irq_target);
+		kvm_vcpu_kick(irq_target);
+	}
 }
 
 static inline void vgic_fold_lr_state(struct kvm_vcpu *vcpu)
-- 
2.47.3


