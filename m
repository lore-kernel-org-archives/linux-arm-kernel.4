Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0425B606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TDoh0mtq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qxcse6Hl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AcoHuYSX2T73aLnrjvwrQIzIuKVY9Jy8mFuexvyTDDo=; b=TDoh0mtqEM5fX9
	3S1qV/+PgDtkA5dSc2XcZzPVtOnYxjB5BziPv8gptLRESjYOv6A42pXsinHDIOHtjnc12k8T0v+7r
	zj2OHXonCZZ2ynItGR7SBIFsm6I/xuRmmuvT6rtVCf4wBMClFD5BUKakDYEw7YTYqYwSSyhUo7PP7
	9u3YoxJh92ULJk7nXy320muxOy14xdB44HxYJpPS7SUEkzzuJn2YvmY6LdZAKGX1c1Lhh35Qa4IxM
	Y51zWFrmJcsMmXvviiV9bH+OkHLy7X+a2CbtTREj6mXBZhU0UfPYgxTXQdVSdBO2Vk5cN++uQ1Hom
	sluIPFeERWrnNCE8gahQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZMN-00000002pS6-1ACH;
	Fri, 18 Dec 2026 14:55:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZML-00000002pQw-3UOQ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:55:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 04C8762667;
	Fri, 18 Dec 2026 14:55:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB94D1F000E4;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605700;
	bh=AcoHuYSX2T73aLnrjvwrQIzIuKVY9Jy8mFuexvyTDDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qxcse6HlLXAQBIHxt/WeAN30Mzaz9dx3j+ZBTlLrY5r7lzd/GB31JTr87ATHiianx
	 C5MVrhwDuZ0/K3j5/YUXtkPGK4PF5R0MSjP1MlZPj+d14LNQR+rPK3VQBRTkJJ91dC
	 D/JgLnCikJBBIkVUV41sueUEJMexkpsqGLIm3USF0WO2EuIrphD7hQVS3jVCpv306p
	 027DhO+RxwzLC0zJSrY5rF/MW7pOxwOVgfbMsWJ7SK16koJCZyPVHISyqCCV4TqhUf
	 n2RW6hv94QsPU4WHHQ7Bx9l41QvRuKr4/KM+4gUz8X0ZpPZ6/bG0BXyaX3wdAnxXMT
	 mOPW/2kc/yPcA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xeZMI-0000000DBAg-2GxF;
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
Subject: [PATCH 3/8] KVM: arm64: vgic-v4: Drop custom tracking of residency
Date: Fri, 18 Dec 2026 14:54:49 +0000
Message-ID: <20261218145455.3631025-4-maz@kernel.org>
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

Now that we can reliably rely on the global WFI handling to only
call into the vgic backend code when strictly required, drop the
custom tracking of residency, as it has become pretty useless.

Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-v4.c      |  4 ++--
 drivers/irqchip/irq-gic-v4.c       | 15 ++-------------
 include/linux/irqchip/arm-gic-v4.h |  2 --
 3 files changed, 4 insertions(+), 17 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
index a2672af98885f..272b0f599d43c 100644
--- a/arch/arm64/kvm/vgic/vgic-v4.c
+++ b/arch/arm64/kvm/vgic/vgic-v4.c
@@ -362,7 +362,7 @@ int vgic_v4_put(struct kvm_vcpu *vcpu)
 {
 	struct its_vpe *vpe = &vcpu->arch.vgic_cpu.vgic_v3.its_vpe;
 
-	if (!vgic_supports_direct_irqs(vcpu->kvm) || !vpe->resident)
+	if (!vgic_supports_direct_irqs(vcpu->kvm))
 		return 0;
 
 	return its_make_vpe_non_resident(vpe, vgic_v4_want_doorbell(vcpu));
@@ -373,7 +373,7 @@ int vgic_v4_load(struct kvm_vcpu *vcpu)
 	struct its_vpe *vpe = &vcpu->arch.vgic_cpu.vgic_v3.its_vpe;
 	int err;
 
-	if (!vgic_supports_direct_irqs(vcpu->kvm) || vpe->resident)
+	if (!vgic_supports_direct_irqs(vcpu->kvm))
 		return 0;
 
 	/*
diff --git a/drivers/irqchip/irq-gic-v4.c b/drivers/irqchip/irq-gic-v4.c
index 019aa0ded1bf9..72dd8e7d8cc67 100644
--- a/drivers/irqchip/irq-gic-v4.c
+++ b/drivers/irqchip/irq-gic-v4.c
@@ -262,7 +262,6 @@ int its_make_vpe_non_resident(struct its_vpe *vpe, bool db)
 {
 	struct irq_desc *desc = irq_to_desc(vpe->irq);
 	struct its_cmd_info info = { };
-	int ret;
 
 	WARN_ON(preemptible());
 
@@ -276,19 +275,13 @@ int its_make_vpe_non_resident(struct its_vpe *vpe, bool db)
 			enable_irq(vpe->irq);
 	}
 
-	ret = its_send_vpe_cmd(vpe, &info);
-	if (!ret)
-		vpe->resident = false;
-
 	vpe->ready = false;
-
-	return ret;
+	return its_send_vpe_cmd(vpe, &info);
 }
 
 int its_make_vpe_resident(struct its_vpe *vpe, bool g0en, bool g1en)
 {
 	struct its_cmd_info info = { };
-	int ret;
 
 	WARN_ON(preemptible());
 
@@ -301,11 +294,7 @@ int its_make_vpe_resident(struct its_vpe *vpe, bool g0en, bool g1en)
 		disable_irq_nosync(vpe->irq);
 	}
 
-	ret = its_send_vpe_cmd(vpe, &info);
-	if (!ret)
-		vpe->resident = true;
-
-	return ret;
+	return its_send_vpe_cmd(vpe, &info);
 }
 
 int its_commit_vpe(struct its_vpe *vpe)
diff --git a/include/linux/irqchip/arm-gic-v4.h b/include/linux/irqchip/arm-gic-v4.h
index 0b0887099fd7a..96a5a3346dd98 100644
--- a/include/linux/irqchip/arm-gic-v4.h
+++ b/include/linux/irqchip/arm-gic-v4.h
@@ -45,8 +45,6 @@ struct its_vpe {
 	/* Doorbell interrupt */
 	int			irq;
 	irq_hw_number_t		vpe_db_lpi;
-	/* VPE resident */
-	bool			resident;
 	/* VPT parse complete */
 	bool			ready;
 	union {
-- 
2.47.3


