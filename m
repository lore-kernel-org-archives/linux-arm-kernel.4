Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4EB606A6A5
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x9qXaYTt;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=sDee1vwy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V72Dm8jcbeXlYLcYytWKGh2WHRg5L0jjyR6+1s68arY=; b=x9qXaYTtWRCAloaexcOAA1xvYG
	JI/OhqIsXwFFsPv+GxIIxoQAuHxQGEDA8c4/pyn6u4eVli3mnGNA+ehYZpuqaMMBzGJy0BBCc0BsN
	HVCS/HM2B7HvD7kTfTnyBfEuT6bnoUqXeeI6Cwv6aR1hfbRVF2/E+JUavTTPHZxY1F10u9+Z+NaBe
	VrGjAY8k/9piajj6xoh/pxy6s5fdTEMKwGqIdNzBgqoMmV2DEU5dUlfJxJzb4yM65nVEuTYpmsUEm
	dajWxqZ6V6lRmXl0QjjZpGEpZGnOBjeZBFFCHvSEpSOAPAuC51Tz4xWvss/QaMy6h3bPIsHcUqLa7
	CTC+UWpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6q-0000000C6iw-1w1o;
	Wed, 23 Dec 2026 03:33:48 +0000
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4d-0000000C5jy-2HFJ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:36 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=V72Dm8jcbeXlYLcYytWKGh2WHRg5L0jjyR6+1s68arY=;
	b=sDee1vwywdwr761XvhwpFvUHYGe6QQkoYMemFnlU+5htqs1UW+i6TvZVFFsKqzchipfWzSrBU
	5+LTGqWXpU7SQvY8JyVlgLropKTT7iS6yroo3BOrqVQOxXDo4mte115Pn2+MAVDqt+y3X2n9Hrb
	VDvRCpZKL0pknaOhpDmNT0Y=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYb6p6Sz12LDM;
	Wed, 23 Dec 2026 11:29:55 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 8CAC5202E6;
	Wed, 23 Dec 2026 11:31:29 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:27 +0800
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
Subject: [RFC PATCH 39/86] KVM: arm64: pvm: Handle WFx traps and virtual timer wakeups
Date: Wed, 23 Dec 2026 11:28:47 +0800
Message-ID: <20261223032939.2588-40-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261222_193131_944767_C6762CD3 
X-CRM114-Status: GOOD (  23.67  )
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

From: Tong Lu <lutong14@huawei.com>

Before forwarding a WFI trap from guest EL0 to guest EL1, check for a
wakeup condition (DDI0487M.c J1.4.3.458). Complete WFI if HCR_EL2.VSE
is set or the software VGIC can signal an IRQ. PSTATE masks can prevent
exception delivery without preventing the wakeup (Arm ARM, R_NLVGY).

Otherwise, forward trapped EL0 WFI and WFE instructions to guest EL1
at the faulting PC when requested by SCTLR_EL1 (DDI0487M.c J1.2.2.50).
Handle other waits in KVM. Inject UNDEF for trapped WFIT and WFET as
the guest lacks FEAT_WFxT.

Putting a vCPU cancels its running timer. If the vCPU blocks in WFI,
arm a background hrtimer to wake it at the virtual timer deadline.
Cancel it on load, reset and teardown.

Once the timer has asserted its IRQ line, leave wakeups to the VGIC.
If the VGIC masks the IRQ, rearming the background timer at an expired
deadline would wake the vCPU repeatedly without making it runnable.

Signed-off-by: Tong Lu <lutong14@huawei.com>
Co-developed-by: Haibin Wang <wanghaibin.wang@huawei.com>
Signed-off-by: Haibin Wang <wanghaibin.wang@huawei.com>
Co-developed-by: Kunkun Jiang <jiangkunkun@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/arch_timer.c   |  3 ++
 arch/arm64/kvm/handle_exit.c  | 17 +++++++++
 arch/arm64/kvm/pvm/rv_timer.c | 68 +++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/rv_timer.h |  4 +++
 4 files changed, 92 insertions(+)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 8fa9a12cecf1..855b3307e78d 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -411,6 +411,9 @@ static bool kvm_timer_pending(struct arch_timer_context *timer_ctx)
 
 int kvm_cpu_has_pending_timer(struct kvm_vcpu *vcpu)
 {
+	if (is_pvm_mode())
+		return 0;
+
 	return vcpu_has_wfit_active(vcpu) && wfit_delay_ns(vcpu) == 0;
 }
 
diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index 6a61a76e73fd..14088eacd68d 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -156,6 +156,11 @@ static int kvm_handle_wfx(struct kvm_vcpu *vcpu)
 	}
 
 	if (esr & ESR_ELx_WFx_ISS_WFxT) {
+		if (is_pvm_mode()) {
+			kvm_inject_undefined(vcpu);
+			return 1;
+		}
+
 		if (esr & ESR_ELx_WFx_ISS_RV) {
 			u64 val, now;
 
@@ -173,6 +178,18 @@ static int kvm_handle_wfx(struct kvm_vcpu *vcpu)
 			/* Treat WFxT as WFx if RN is invalid */
 			esr &= ~ESR_ELx_WFx_ISS_WFxT;
 		}
+	} else if (pvm_vcpu_in_user_ctxt(vcpu)) {
+		u64 mask = is_wfe ? SCTLR_EL1_nTWE : SCTLR_EL1_nTWI;
+
+		if (!(vcpu_read_sys_reg(vcpu, SCTLR_EL1) & mask)) {
+			/* WFI checks for a wakeup before trapping to EL1. */
+			if (!is_wfe && ((*vcpu_hcr(vcpu) & HCR_EL2_VSE) ||
+					kvm_vgic_vcpu_pending_irq(vcpu)))
+				goto out;
+
+			kvm_inject_sync(vcpu, esr);
+			return 1;
+		}
 	}
 
 	if (esr & ESR_ELx_WFx_ISS_WFE) {
diff --git a/arch/arm64/kvm/pvm/rv_timer.c b/arch/arm64/kvm/pvm/rv_timer.c
index 8a29e523f8f8..5fe4fa27bcc0 100644
--- a/arch/arm64/kvm/pvm/rv_timer.c
+++ b/arch/arm64/kvm/pvm/rv_timer.c
@@ -29,6 +29,7 @@ static void kvm_rv_timer_update_irq(struct kvm_vcpu *vcpu, bool new_level,
 				    struct rv_timer_context *timer_ctx);
 static bool kvm_rv_timer_should_fire(struct rv_timer_context *timer_ctx);
 static void rv_timer_emulate(struct rv_timer_context *ctx);
+static bool kvm_rv_timer_irq_can_fire(struct rv_timer_context *timer_ctx);
 
 static struct timecounter *timecounter;
 
@@ -140,6 +141,13 @@ static enum hrtimer_restart kvm_hrtimer_expire(struct hrtimer *hrt)
 	return HRTIMER_NORESTART;
 }
 
+static void kvm_rv_timer_unblocking(struct kvm_vcpu *vcpu)
+{
+	struct rv_timer_cpu *timer = vcpu_rv_timer(vcpu);
+
+	soft_timer_cancel(&timer->bg_timer);
+}
+
 void kvm_rv_timer_vcpu_load(struct kvm_vcpu *vcpu)
 {
 	struct rv_timer_cpu *timer = vcpu_rv_timer(vcpu);
@@ -148,6 +156,8 @@ void kvm_rv_timer_vcpu_load(struct kvm_vcpu *vcpu)
 	if (unlikely(!timer->enabled))
 		return;
 
+	kvm_rv_timer_unblocking(vcpu);
+
 	/*
 	 * Update the timer output so that it is likely to match the
 	 * state we're about to restore. If the timer expires between
@@ -161,6 +171,47 @@ void kvm_rv_timer_vcpu_load(struct kvm_vcpu *vcpu)
 	rv_timer_emulate(ctx);
 }
 
+static enum hrtimer_restart kvm_bg_timer_expire(struct hrtimer *hrt)
+{
+	struct rv_timer_cpu *timer;
+	struct kvm_vcpu *vcpu;
+	u64 ns;
+
+	timer = container_of(hrt, struct rv_timer_cpu, bg_timer);
+	vcpu = timer->vtimer.vcpu;
+
+	/*
+	 * Check that the timer has really expired from the guest's
+	 * PoV (NTP on the host may have forced it to expire
+	 * early). If we should have slept longer, restart it.
+	 */
+	ns = kvm_rv_timer_compute_delta(&timer->vtimer);
+	if (unlikely(ns)) {
+		hrtimer_forward_now(hrt, ns_to_ktime(ns));
+		return HRTIMER_RESTART;
+	}
+
+	kvm_vcpu_wake_up(vcpu);
+	return HRTIMER_NORESTART;
+}
+
+/*
+ * Schedule the background timer before calling kvm_vcpu_halt, so that this
+ * thread is removed from its waitqueue and made runnable when there's a timer
+ * interrupt to handle.
+ */
+static void kvm_rv_timer_blocking(struct kvm_vcpu *vcpu)
+{
+	struct rv_timer_cpu *timer = vcpu_rv_timer(vcpu);
+	struct rv_timer_context *ctx = vcpu_rv_vtimer(vcpu);
+
+	/* An asserted IRQ already has a pending state in the VGIC. */
+	if (ctx->irq.level || !kvm_rv_timer_irq_can_fire(ctx))
+		return;
+
+	soft_timer_start(&timer->bg_timer, kvm_rv_timer_compute_delta(ctx));
+}
+
 void kvm_rv_timer_vcpu_put(struct kvm_vcpu *vcpu)
 {
 	struct rv_timer_cpu *timer = vcpu_rv_timer(vcpu);
@@ -169,7 +220,19 @@ void kvm_rv_timer_vcpu_put(struct kvm_vcpu *vcpu)
 	if (unlikely(!timer->enabled))
 		return;
 
+	/*
+	 * Cancel soft timer emulation, because the only case where we
+	 * need it after a vcpu_put is in the context of a sleeping VCPU, and
+	 * in that case we already factor in the deadline for the virtual
+	 * timer when scheduling the bg_timer.
+	 *
+	 * In any case, we re-schedule the hrtimer for the virtual timer when
+	 * coming back to the VCPU thread in kvm_timer_vcpu_load().
+	 */
 	soft_timer_cancel(&ctx->hrtimer);
+
+	if (kvm_vcpu_is_blocking(vcpu))
+		kvm_rv_timer_blocking(vcpu);
 }
 
 static inline bool userspace_irqchip(struct kvm *kvm)
@@ -354,6 +417,7 @@ int kvm_rv_timer_vcpu_reset(struct kvm_vcpu *vcpu)
 	struct rv_timer_cpu *timer = vcpu_rv_timer(vcpu);
 	struct rv_timer_context *ctx = vcpu_rv_vtimer(vcpu);
 
+	soft_timer_cancel(&timer->bg_timer);
 	soft_timer_cancel(&ctx->hrtimer);
 
 	/*
@@ -397,6 +461,7 @@ void kvm_rv_timer_vcpu_terminate(struct kvm_vcpu *vcpu)
 {
 	struct rv_timer_cpu *timer = vcpu_rv_timer(vcpu);
 
+	soft_timer_cancel(&timer->bg_timer);
 	soft_timer_cancel(&vcpu_rv_vtimer(vcpu)->hrtimer);
 	kfree(timer);
 	vcpu->arch.rv_timer_cpu = NULL;
@@ -425,6 +490,9 @@ int kvm_rv_timer_vcpu_init(struct kvm_vcpu *vcpu)
 
 	rv_timer_context_init(vcpu);
 
+	hrtimer_setup(&timer->bg_timer, kvm_bg_timer_expire, CLOCK_MONOTONIC,
+		      HRTIMER_MODE_ABS_HARD);
+
 	return 0;
 }
 
diff --git a/arch/arm64/kvm/pvm/rv_timer.h b/arch/arm64/kvm/pvm/rv_timer.h
index 17dc9f45bb36..2f51a04864d1 100644
--- a/arch/arm64/kvm/pvm/rv_timer.h
+++ b/arch/arm64/kvm/pvm/rv_timer.h
@@ -43,6 +43,9 @@ struct rv_timer_context {
 struct rv_timer_cpu {
 	struct rv_timer_context vtimer;
 
+	/* Background timer used when the guest is not running */
+	struct hrtimer			bg_timer;
+
 	/* Is the timer enabled */
 	bool			enabled;
 };
@@ -66,6 +69,7 @@ void kvm_rv_timer_write_sysreg(struct kvm_vcpu *vcpu,
 void kvm_rv_timer_vcpu_load(struct kvm_vcpu *vcpu);
 void kvm_rv_timer_vcpu_put(struct kvm_vcpu *vcpu);
 
+
 /* Needed for tracing */
 u32 rv_timer_get_ctl(struct rv_timer_context *ctxt);
 u64 rv_timer_get_cval(struct rv_timer_context *ctxt);

