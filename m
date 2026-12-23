Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1133B606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Q+jFEQ6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ouNtH55j;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5fO10EnX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/PnzPpUnUFVgBP4vgJzP0fyWVCZhk6KWUFDApQUjwa8=; b=3Q+jFEQ6I4LwzxlwOtSu4DVgKb
	qe2SkGaTgTMLH5edSRp9Oob7i7BoboObcH5qbhCCJ5rG8H8d3XyZSvowC8SEJzh4t8sEY8pxXQwey
	QmPrRk8Unu6PUBmTL99ahIIL335MprZSQEQjmeDLuO1AM8SPIbF8DUpwNukwVteJSGDt185CEHXEa
	Y57EIfBCbu1eL7YZkKxTROKxfrPO1J0EZUBfyS8i/SO2gQUPqOmHSMrIUGzBvSPdXthBDimACoVZ2
	A5B9Usdg4bz0N4+2TwfY8t7LVgN0G+4fDtSv064Pk60+kx7cyP9DLdjVh9/hsR0nKdT0PspUhgjUI
	By2vQwwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD6v-0000000C6tQ-3kT2;
	Wed, 23 Dec 2026 03:33:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD50-0000000C5yM-0Wma
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:31:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=/PnzPpUnUFVgBP4vgJzP0fyWVCZhk6KWUFDApQUjwa8=; b=ouNtH55jjIC3XviQCN4/6w4WNM
	CjVMFEA9xZNUdVbJiluPn37IHO+YOhfex0qntaTjw86EifBx0vKsMgoI7IsDoC+2zTE8HwDwrFI59
	9Q8aHzfT20DTGqvNpTEMl3hbEMGEiiHFAibhpRhupKX41EgNQAwrIvJgvXlUKR72Iaayh7tkNWCMB
	jgyRU5cMim7qiOYkpn9py6eE7Wflar/ZLR8GcZSVzSe3sc5NVcTaGC/YIzSxnKJ/XpL7OLSc/N3Xg
	IkleOsi/zxgFJtqRgRLxA4+WePQMz0aOjXVWXog9JxIuerl/czJEkgJ4zZhZYZ7OD/PSgKYjaLeoZ
	BhAkf3rA==;
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgD4o-0000000BrYz-0ODj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:31:46 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=/PnzPpUnUFVgBP4vgJzP0fyWVCZhk6KWUFDApQUjwa8=;
	b=5fO10EnX0Z7ZC1KRDZL4aSAXKBdx9tkn2dAPe+8UyH4kkzMGJsceWVCMQBh9do3XCOICKKW7a
	WdikjuCJ0zUdmU2Osmv0WCIDHQGJP4x2OQooZBYg92mOH2+2M5hyorRaHBKbRj7HAREuQ91gvCj
	rrBaooY1Omz7MjLgRBlVr3c=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYQ3632zpStt;
	Wed, 23 Dec 2026 11:29:46 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 37FB2202E6;
	Wed, 23 Dec 2026 11:31:38 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:36 +0800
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
Subject: [RFC PATCH 43/86] KVM: arm64: pvm: Trace software timer expiry and IRQ line updates
Date: Wed, 23 Dec 2026 11:28:51 +0800
Message-ID: <20261223032939.2588-44-jiangkunkun@huawei.com>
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
X-CRM114-CacheID: sfid-20261223_033143_305042_6DF52F90 
X-CRM114-Status: GOOD (  15.95  )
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

From: Tong Lu <lutong14@huawei.com>

Loading a vCPU can update the timer IRQ line even if its level has not
changed. An IRQ line update alone does not indicate timer expiry.

Trace hrtimer expiry separately for running and blocked vCPUs. Record
the saved control and compare values on vCPU load and put. Trace the
decision to fire in rv_timer_emulate(). Reuse the common KVM timer IRQ
tracepoint for the PPI and its level.

Signed-off-by: Tong Lu <lutong14@huawei.com>
Co-developed-by: Haibin Wang <wanghaibin.wang@huawei.com>
Signed-off-by: Haibin Wang <wanghaibin.wang@huawei.com>
Co-developed-by: Kunkun Jiang <jiangkunkun@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/pvm/rv_timer.c |  14 +++++
 arch/arm64/kvm/pvm/trace_rv.h | 100 ++++++++++++++++++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 arch/arm64/kvm/pvm/trace_rv.h

diff --git a/arch/arm64/kvm/pvm/rv_timer.c b/arch/arm64/kvm/pvm/rv_timer.c
index 23952e01dd81..835e46f48b4d 100644
--- a/arch/arm64/kvm/pvm/rv_timer.c
+++ b/arch/arm64/kvm/pvm/rv_timer.c
@@ -20,9 +20,13 @@
 #include <kvm/arm_vgic.h>
 #include <kvm/arm_arch_timer.h>
 
+#include "../trace.h"
 #include "../vgic/vgic.h"
 #include "rv_timer.h"
 
+#define CREATE_TRACE_POINTS
+#include "trace_rv.h"
+
 #define vcpu_rv_timer(v)	((v)->arch.rv_timer_cpu)
 #define vcpu_rv_vtimer(v)	(&vcpu_rv_timer(v)->vtimer)
 
@@ -185,6 +189,7 @@ static enum hrtimer_restart kvm_hrtimer_expire(struct hrtimer *hrt)
 		return HRTIMER_RESTART;
 	}
 
+	trace_kvm_rv_timer_hrtimer_expire(vcpu->vcpu_id, false);
 	kvm_rv_timer_update_irq(vcpu, true, ctx);
 	return HRTIMER_NORESTART;
 }
@@ -217,6 +222,8 @@ void kvm_rv_timer_vcpu_load(struct kvm_vcpu *vcpu)
 				ctx);
 
 	rv_timer_emulate(ctx);
+
+	trace_kvm_rv_timer_load_state(ctx);
 }
 
 static enum hrtimer_restart kvm_bg_timer_expire(struct hrtimer *hrt)
@@ -239,6 +246,7 @@ static enum hrtimer_restart kvm_bg_timer_expire(struct hrtimer *hrt)
 		return HRTIMER_RESTART;
 	}
 
+	trace_kvm_rv_timer_hrtimer_expire(vcpu->vcpu_id, true);
 	kvm_vcpu_wake_up(vcpu);
 	return HRTIMER_NORESTART;
 }
@@ -268,6 +276,8 @@ void kvm_rv_timer_vcpu_put(struct kvm_vcpu *vcpu)
 	if (unlikely(!timer->enabled))
 		return;
 
+	trace_kvm_rv_timer_put_state(ctx);
+
 	/*
 	 * Cancel soft timer emulation, because the only case where we
 	 * need it after a vcpu_put is in the context of a sleeping VCPU, and
@@ -356,6 +366,8 @@ static void kvm_rv_timer_update_irq(struct kvm_vcpu *vcpu, bool new_level,
 
 	timer_ctx->irq.level = new_level;
 
+	trace_kvm_timer_update_irq(vcpu->vcpu_id, irq, new_level);
+
 	if (!userspace_irqchip(vcpu->kvm)) {
 		ret = kvm_vgic_inject_irq(vcpu->kvm, vcpu, irq, new_level,
 					  timer_ctx);
@@ -392,6 +404,8 @@ static void rv_timer_emulate(struct rv_timer_context *ctx)
 {
 	bool should_fire = kvm_rv_timer_should_fire(ctx);
 
+	trace_kvm_rv_timer_emulate(ctx, should_fire);
+
 	if (should_fire != ctx->irq.level)
 		kvm_rv_timer_update_irq(ctx->vcpu, should_fire, ctx);
 
diff --git a/arch/arm64/kvm/pvm/trace_rv.h b/arch/arm64/kvm/pvm/trace_rv.h
new file mode 100644
index 000000000000..3558c09407ac
--- /dev/null
+++ b/arch/arm64/kvm/pvm/trace_rv.h
@@ -0,0 +1,100 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#if !defined(_TRACE_RV_ARM64_KVM_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _TRACE_RV_ARM64_KVM_H
+
+#include <linux/tracepoint.h>
+
+#include "rv_timer.h"
+
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM kvm
+
+TRACE_EVENT(kvm_rv_timer_put_state,
+	TP_PROTO(struct rv_timer_context *ctx),
+	TP_ARGS(ctx),
+
+	TP_STRUCT__entry(
+		__field(unsigned long, ctl)
+		__field(unsigned long long, cval)
+		__field(unsigned long, vcpu_id)
+	),
+
+	TP_fast_assign(
+		__entry->ctl			= rv_timer_get_ctl(ctx);
+		__entry->cval			= rv_timer_get_cval(ctx);
+		__entry->vcpu_id		= ctx->vcpu->vcpu_id;
+	),
+
+	TP_printk("   CTL: %#08lx CVAL: %#16llx vcpu: %lu",
+		  __entry->ctl,
+		  __entry->cval,
+		  __entry->vcpu_id)
+);
+
+TRACE_EVENT(kvm_rv_timer_load_state,
+	TP_PROTO(struct rv_timer_context *ctx),
+	TP_ARGS(ctx),
+
+	TP_STRUCT__entry(
+		__field(unsigned long, ctl)
+		__field(unsigned long long, cval)
+		__field(unsigned long, vcpu_id)
+	),
+
+	TP_fast_assign(
+		__entry->ctl			= rv_timer_get_ctl(ctx);
+		__entry->cval			= rv_timer_get_cval(ctx);
+		__entry->vcpu_id		= ctx->vcpu->vcpu_id;
+	),
+
+	TP_printk("CTL: %#08lx CVAL: %#16llx vcpu: %lu",
+		  __entry->ctl,
+		  __entry->cval,
+		  __entry->vcpu_id)
+);
+
+TRACE_EVENT(kvm_rv_timer_hrtimer_expire,
+	TP_PROTO(unsigned long vcpu_id, bool background),
+	TP_ARGS(vcpu_id, background),
+
+	TP_STRUCT__entry(
+		__field(unsigned long, vcpu_id)
+		__field(bool, background)
+	),
+
+	TP_fast_assign(
+		__entry->vcpu_id		= vcpu_id;
+		__entry->background	= background;
+	),
+
+	TP_printk("vcpu: %lu, background: %d",
+		  __entry->vcpu_id, __entry->background)
+);
+
+TRACE_EVENT(kvm_rv_timer_emulate,
+	TP_PROTO(struct rv_timer_context *ctx, bool should_fire),
+	TP_ARGS(ctx, should_fire),
+
+	TP_STRUCT__entry(
+		__field(unsigned long, vcpu_id)
+		__field(bool, should_fire)
+	),
+
+	TP_fast_assign(
+		__entry->vcpu_id		= ctx->vcpu->vcpu_id;
+		__entry->should_fire		= should_fire;
+	),
+
+	TP_printk("vcpu: %lu (should_fire: %d)",
+		  __entry->vcpu_id, __entry->should_fire)
+);
+
+#endif /* _TRACE_RV_ARM64_KVM_H */
+
+#undef TRACE_INCLUDE_PATH
+#define TRACE_INCLUDE_PATH ./pvm
+#undef TRACE_INCLUDE_FILE
+#define TRACE_INCLUDE_FILE trace_rv
+
+/* This part must be outside protection */
+#include <trace/define_trace.h>

