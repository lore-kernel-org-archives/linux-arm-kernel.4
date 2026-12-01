Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3C8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 20:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bm46ukjC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxhcnlBa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HA6ulGA6lTZodlBmBySq6VXrS7UgxPROmr/t47HvV0U=; b=bm46ukjC9caJ7g
	8d/jpwilVFojsEwm4gxBYyp0MfVKm2JCitNSisyDDcIPOj7Ad6PGJz5CD/51gGNcFci7zJWq17i3d
	49r5WBxt8fXJupjrOEfXdL+XdikTVk5uLpodOU3Zv2wNlPpE1pRq4L87sZu5E8R8Rgqtr6cwxk/Ss
	8sNs6CQcuDS//aUN/NKR4r+FLUfIEDAEu2CTqI5kNDpyALReQUkU+2sznDai2N6BXoa23yv3k4vlM
	wVhW4UZJh7+SMSGLM7JMNVyk8CrAIfVCA+3ZLoRodj5RMTOv+77j1wdxSUDovNvbWWFRzZWTOpt+8
	lkAAXC7rjgDhwNc/eZwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUix-00000009OGt-32Xb;
	Tue, 01 Dec 2026 20:45:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUiu-00000009OEa-1iG7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 20:45:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8153E6240F;
	Tue,  1 Dec 2026 20:45:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E34411F0092B;
	Tue,  1 Dec 2026 20:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157911;
	bh=HA6ulGA6lTZodlBmBySq6VXrS7UgxPROmr/t47HvV0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fxhcnlBaz4o77cCYkz3X6D/+AzsZ5P1Grk1hCKuMwhhvLoHbnQneD58dMthYvXQxE
	 rfpfGAgkkHuWqNccWVVuu2SxI7vqUFqO+8PJw2woP94lein8GoUQNG+Zmm0JUBm92Q
	 WVtlheSgK3V4P7e9aZlIeoqAO9T+HUgBn9cO5DzYg9SGH4k2iJS+fv8HLObBAGG21x
	 tcTgIjjbI+7BE3QNXhAkoulbX/t4mZs9VA9sPvgEqRiDXUpRymqZM1nBptkZubZXPE
	 bm5qY0vQCc5rNabYrWwrZlkbuQww+S3CVXipM9orSQEL77JiY7Dx8+XHGIX103sXOT
	 L5wZD0drW0MEA==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Neal Gompa <neal@gompa.dev>,
	Radu Rendec <radu@rendec.net>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-perf-users@vger.kernel.org
Subject: [PATCH 3/4] KVM: arm64: Let the irqchip provide a fixup for FIQs taken to EL2
Date: Tue,  1 Dec 2026 12:45:01 -0800
Message-ID: <20261201204502.1813335-4-oupton@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201204502.1813335-1-oupton@kernel.org>
References: <20261201204502.1813335-1-oupton@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Certain implementations suffer from disappearing FIQs which are no
longer pending by the time KVM unmasks interrupts. That's no good; give
the irqchip a hook to intervene on FIQ exceptions taken from the guest.

Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 arch/arm64/kvm/arm.c                  | 3 +++
 arch/arm64/kvm/vgic/vgic-init.c       | 6 ++++++
 arch/arm64/kvm/vgic/vgic.h            | 9 +++++++++
 include/kvm/arm_vgic.h                | 4 ++++
 include/linux/irqchip/arm-vgic-info.h | 3 +++
 5 files changed, 25 insertions(+)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index a6123defd7e6..e69e23b1541b 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1537,6 +1537,9 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		 */
 		smp_store_release(&vcpu->mode, OUTSIDE_GUEST_MODE);
 
+		/* Fixup a borked asynchronous exception before unmasking IRQs */
+		vgic_fixup_async_exception(ret);
+
 		/*
 		 * We must ensure that any pending interrupts are taken before
 		 * we exit guest timing so that timer ticks are accounted as
diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index c9991e24cb6b..c44066d8419e 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -912,6 +912,12 @@ int kvm_vgic_hyp_init(void)
 		ret = -ENODEV;
 	}
 
+	if (gic_kvm_info->fixup_fiq_exception) {
+		kvm_vgic_global_state.fixup_fiq_exception = gic_kvm_info->fixup_fiq_exception;
+		static_branch_enable(&kvm_vgic_global_state.needs_fiq_exception_fixup);
+		kvm_info("irqchip requires FIQ exception fixup\n");
+	}
+
 	kvm_vgic_global_state.maint_irq = gic_kvm_info->maint_irq;
 
 out_free:
diff --git a/arch/arm64/kvm/vgic/vgic.h b/arch/arm64/kvm/vgic/vgic.h
index 97fc3bdf520e..d4fcc6f2fe97 100644
--- a/arch/arm64/kvm/vgic/vgic.h
+++ b/arch/arm64/kvm/vgic/vgic.h
@@ -536,4 +536,13 @@ static inline bool vgic_supports_direct_irqs(struct kvm *kvm)
 int vgic_its_debug_init(struct kvm_device *dev);
 void vgic_its_debug_destroy(struct kvm_device *dev);
 
+static inline void vgic_fixup_async_exception(int ret)
+{
+	if (!static_branch_unlikely(&kvm_vgic_global_state.needs_fiq_exception_fixup))
+		return;
+
+	if (ARM_EXCEPTION_CODE(ret) == ARM_EXCEPTION_FIQ)
+		kvm_vgic_global_state.fixup_fiq_exception();
+}
+
 #endif
diff --git a/include/kvm/arm_vgic.h b/include/kvm/arm_vgic.h
index 4b2c41917b77..962ca522831c 100644
--- a/include/kvm/arm_vgic.h
+++ b/include/kvm/arm_vgic.h
@@ -202,6 +202,10 @@ struct vgic_global {
 	/* GICv3 system register CPU interface */
 	struct static_key_false gicv3_cpuif;
 
+	/* Hot garbage irqchip that loses FIQs */
+	struct static_key_false needs_fiq_exception_fixup;
+	void			(*fixup_fiq_exception)(void);
+
 	/* GICv3 compat mode on a GICv5 host */
 	bool			has_gcie_v3_compat;
 
diff --git a/include/linux/irqchip/arm-vgic-info.h b/include/linux/irqchip/arm-vgic-info.h
index f05370e2debf..67d36d4b6214 100644
--- a/include/linux/irqchip/arm-vgic-info.h
+++ b/include/linux/irqchip/arm-vgic-info.h
@@ -43,6 +43,9 @@ struct gic_kvm_info {
 		void __iomem	*base;
 		bool		non_coherent;
 	}		gicv5_irs;
+
+	/* Disappearing FIQs, need to rematerialize */
+	void		(*fixup_fiq_exception)(void);
 };
 
 #ifdef CONFIG_KVM
-- 
2.47.3


