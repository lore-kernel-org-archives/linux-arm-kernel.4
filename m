Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 652B4606A686
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 12:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pZVXiRUY;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DlN4v4IP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dm08kz+Wewyx7IfsW6xoYFP1Px7ZyKcfBWHSvC6WWwc=; b=pZVXiRUYPOzNqO83P+C+z6YDGA
	2y0DREpfsNgeiJqU4JHiiiWvV0jXhFPsVL8Hnoqb3a3Tql5Ba8VTVoqe9+ObBq1AOGFWMvHDjju5e
	lxXl29c/P6Otv3YfTN2gMjlYUW5QfiEbnGrSD5vsck3mglGDcqy6tZGx2chqPofiyJPFvJ6dAOfUP
	GbZK1SKOGDXE0plwgmPSbZbeppEXjCtDdK8ahiWSe+82bqb+T4yMvUdHTcIoVVvWt/b0eM0d40Dcu
	u9yGvhH779pMZ0gEr9tCh87ShaM2PNAYJqsRjXMKhnSOOhO6Clyx9IbTrJjsapfeM6NviLGEoMWQT
	ST5GrEpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWjF-00000003y2C-1gad;
	Tue, 29 Dec 2026 12:55:01 +0000
Received: from mail-ej1-x648.google.com ([2a00:1450:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWj5-00000003xyV-0Qnf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 12:54:52 +0000
Received: by mail-ej1-x648.google.com with SMTP id a640c23a62f3a-c56c70ef9b8so610810466b.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 04:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798548888; x=1799153688; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dm08kz+Wewyx7IfsW6xoYFP1Px7ZyKcfBWHSvC6WWwc=;
        b=DlN4v4IPEVA8czKrBkpk+TJLbHkGZfKbGdoIXV9EQHJMaBK5oSFg9GZlpxFpteEJmU
         xyLScAluyP/qdjtGq/R+NkWzFuGYa3SWbcmq7eysMw+2o0LIzx3XcOWnJmOSgFtAkyFm
         TMXkulYBnqk3/kcCdfcMWQcoWQftifpVaLVuqn6uufFA4QMRNG+xXZ604qetFezljMAf
         yJV92QUf7AjdIso28AHqeGtTRSd2ITY8fBkNrU74CbHgAH+xlpAl/mcrR6qF7ILXQaV8
         6CspmA/vkiWDUnWJTpVeKiXVaPMzedp2ZcHvIXh9BeuMvi9rLC7+A3Y/9Hrnt6F/jsaC
         vYJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548888; x=1799153688;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dm08kz+Wewyx7IfsW6xoYFP1Px7ZyKcfBWHSvC6WWwc=;
        b=efckfERWzhKHNk1fTry74QRdUOk8NJVeulecXo9ftgt9U/qTRDlEFt5jrzlptXJEFf
         wyF1RfKxfSBoLNJYPHIliqGMdtrvr/kGnnmwhLxIlZTdXMrovUZTDFMdNNUGxmJzwz8q
         dOLvckOnBWOBCs1ldymYabbDyVkHdPdn5MoWbwC1kt16E/PJJgFKD8UzUtVS/8MUloTv
         m7NkmZDnk/HvZStmVjEaxW4u9yuXRA74wUnmYyKbdcl85/xELiQ1WWexLMl9jlakEyR9
         Tl3FyIB71N58aIalLYeg2Hz43OsfmimYQHPMUOeCUqnFNI6b5ei7mBbtyGfwkeXc6j8E
         +RHw==
X-Gm-Message-State: AB4q+uENl6DgJ72rUPcFJPbZxxXU8Ks/GF6Wr8pz2tX4PMfhQvNb1KrY
	4ooCiNCcBGFgsNEpCgrTn47ZB44fOQT5nVA7aW24k+7ehkcMp9jtlSjYZ7+ep5tp3ZbDe+7Vikt
	zK5HevYAKTYfrt/SpbNjG7Ca1cMOYQF0Ydz3jnWX/zi14GyJ2JsEVvI8TTRv3i+W3IghKuFc2Zl
	Yq4uO/N6znLBobarpaERsmAMmA18HJj77qqaDtiBhT5WkRx13CREkQZJVcaCraExZj/A==
X-Received: from edpm26.prod.google.com ([2002:aa7:c2da:0:b0:6cc:b30e:6c55])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1ecf:b0:6d1:acb4:fb98 with SMTP id 4fb4d7f45d1cf-6d2ffabd01dmr12195052a12.14.1798548888165;
 Tue, 29 Dec 2026 04:54:48 -0800 (PST)
Date: Tue, 29 Dec 2026 12:54:16 +0000
In-Reply-To: <20261229125417.3639792-1-smostafa@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261229125417.3639792-1-smostafa@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229125417.3639792-2-smostafa@google.com>
Subject: [PATCH 1/2] KVM: arm64: vgic-v3: Notify irqfds on EOI even if not
 seen active
From: Mostafa Saleh <smostafa@google.com>
To: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Cc: maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev, 
	joey.gouly@arm.com, seiden@linux.ibm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	suzuki.poulose@arm.com, seanjc@google.com, pbonzini@redhat.com, 
	shuah@kernel.org, Mostafa Saleh <smostafa@google.com>, 
	Punit Sharma <punitsharmas@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_045451_155812_16D727F6 
X-CRM114-Status: GOOD (  17.59  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a level-triggered SPI is injected into a VM, the guest can ack and
deactivate it within the same vCPU run. This raises a maintenance
interrupt, which exits the guest. kvm_vgic_sync_hwstate() then calls
vgic_fold_state() and vgic_v3_fold_lr_state(), which inspects each LR
in vgic_v3_fold_lr(). If the guest has handled the interrupt, this
calls kvm_notify_acked_irq() to lower the virtual line and trigger
resampling, so that VFIO unmasks the physical interrupt.

KVM decides whether the interrupt was deactivated with:

  deactivated = irq->active && !(val & ICH_LR_ACTIVE_BIT);

However, the LR state is only copied to irq->active when the LRs are
folded, so KVM misses that the interrupt was briefly active during the
last vCPU run. The notification is then skipped, so the virtual line
stays asserted and KVM injects the same interrupt again after each EOI.
This repeats until an unrelated exit, such as a host timer tick, lands
between the guest's ack and EOI and lets KVM see the interrupt active.
Until then, VFIO keeps the physical interrupt masked, so the next
device interrupt is delayed.

Also treat an interrupt as deactivated if it was in an LR that now
signals an EOI maintenance interrupt. Emulated deactivations, such as a
trapped DIR write, still check irq->active. Add an argument to
vgic_v3_fold_lr() to tell the two apart, as checking irq->on_lr instead
is racy: vgic_v3_deactivate() drops irq->irq_lock before folding, so
another vCPU can load the interrupt into an LR in between and cause a
spurious notification.

Fixes: 1c3b3cadcd69 ("KVM: arm64: GICv3: Add SPI tracking to handle asymmetric deactivation")
Reported-by: Punit Sharma <punitsharmas@google.com>
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 arch/arm64/kvm/vgic/vgic-v3.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v3.c b/arch/arm64/kvm/vgic/vgic-v3.c
index 65b77fb35be3..38cd21171bcb 100644
--- a/arch/arm64/kvm/vgic/vgic-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-v3.c
@@ -71,7 +71,7 @@ static bool lr_signals_eoi_mi(u64 lr_val)
 	       !(lr_val & ICH_LR_HW);
 }
 
-static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val)
+static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val, bool from_lr)
 {
 	struct vgic_irq *irq;
 	bool is_v2_sgi = false;
@@ -93,7 +93,13 @@ static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val)
 		/* Always preserve the active bit for !LPIs, note deactivation */
 		if (irq->intid >= VGIC_MIN_LPI)
 			val &= ~ICH_LR_ACTIVE_BIT;
-		deactivated = irq->active && !(val & ICH_LR_ACTIVE_BIT);
+
+		/*
+		 * The guest can ack and deactivate an IRQ between two folds, so
+		 * one that was in an LR may never have been seen active.
+		 */
+		deactivated = (irq->active && !(val & ICH_LR_ACTIVE_BIT)) ||
+			      (from_lr && lr_signals_eoi_mi(val));
 		irq->active = !!(val & ICH_LR_ACTIVE_BIT);
 
 		/* Edge is the only case where we preserve the pending bit */
@@ -153,7 +159,7 @@ void vgic_v3_fold_lr_state(struct kvm_vcpu *vcpu)
 	DEBUG_SPINLOCK_BUG_ON(!irqs_disabled());
 
 	for (int lr = 0; lr < cpuif->used_lrs; lr++)
-		vgic_v3_fold_lr(vcpu, cpuif->vgic_lr[lr]);
+		vgic_v3_fold_lr(vcpu, cpuif->vgic_lr[lr], true);
 
 	cpuif->used_lrs = 0;
 	if (!irq)
@@ -189,7 +195,7 @@ void vgic_v3_fold_lr_state(struct kvm_vcpu *vcpu)
 		if (lr & ICH_LR_HW)
 			vgic_v3_deactivate_phys(FIELD_GET(ICH_LR_PHYS_ID_MASK, lr));
 
-		vgic_v3_fold_lr(vcpu, lr);
+		vgic_v3_fold_lr(vcpu, lr, false);
 		eoicount--;
 	}
 }
@@ -286,7 +292,7 @@ void vgic_v3_deactivate(struct kvm_vcpu *vcpu, u64 val)
 	if ((lr & ICH_LR_HW) && !vgic_state_is_nested(vcpu))
 		vgic_v3_deactivate_phys(FIELD_GET(ICH_LR_PHYS_ID_MASK, lr));
 
-	vgic_v3_fold_lr(vcpu, lr);
+	vgic_v3_fold_lr(vcpu, lr, false);
 
 put:
 	vgic_put_irq(vcpu->kvm, irq);
-- 
2.98.0.rc2.307.g244b56dba8-goog


