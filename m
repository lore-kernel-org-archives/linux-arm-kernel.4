Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD653606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v88EOk82;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUeYzo9o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G0IGDANGwmc2Aito2pTa6vgHPI4JgYYWbWTZR3+zS94=; b=v88EOk82sQLuMD
	uAWmpj4J0VTxCrn/1NdprPQfM2T7aUTZGtwdlWlKLawpJJIQUWMzbweU0SwsK8EeiIw+AErGwo8Oq
	tStQt9SocnixLaqtMgpK84P0O3L3IF+/6F4GiN34QJN6siKxfjvXNLsu+9FFYhDXQoyW6+mXj6HBa
	PhMzHTKyogpQNfX13VR2UYgI4ca0fkFTqoC7Kh60x7Gr3UVYrspMWQwZ8xOsL4waUFP6omEJViYCV
	L/mjLNG0TwrzZ9Z7dkI8C1l5Q06q8xjwQLk9REszXs47xMqxLF3Ao6XqWFhCe6Qg+GMYMk53o37L+
	BGOIl57nqSkyFjJnsdBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZMN-00000002pRy-0NIW;
	Fri, 18 Dec 2026 14:55:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZML-00000002pQg-39gZ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:55:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C39734091D;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A57C71F000DD;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605700;
	bh=G0IGDANGwmc2Aito2pTa6vgHPI4JgYYWbWTZR3+zS94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HUeYzo9ob+Ghz65Jicae7O6DBeDSTvZnhBlP+LHhKEXpjzy4C4WlkN+fIBEcAKwKo
	 uVkBUBlNLdRcBnkznt2xK/fMcKtxrpdko5bzNfrI187Ple/6BqtHblEZPdb2J9r+KE
	 +S8gaW8VcvOO+hAta2+gWJGHJtay0VZ3Vsan6tStJ3w5RPg7er4VUOtIQlPN36L0WJ
	 HWbhch9CmRMTDEJWo2w6wc+mATpeHSQMw5WbpOu6sPqBEaFasum22L84nn0f32gSqy
	 VHBKYV2E99Tw0In2Doqmgv2sDOXvo5sfOnjxpeBp0glh4/qJ3OcbXOhWXkm9pshyhI
	 irYecQZpBj3KA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xeZMI-0000000DBAg-39dU;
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
Subject: [PATCH 4/8] KVM: arm64: vgic: use a common KVM_REQ_RELOAD_GIC request
Date: Fri, 18 Dec 2026 14:54:50 +0000
Message-ID: <20261218145455.3631025-5-maz@kernel.org>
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

THere is no reason to use two different requests for reloading GICv4
and GICv5: the two are mutually exclusive on a given system, and it
makes some sense to have a common infrastructure for simialr needs.

Kill KVM_REQ_RELOAD_GICv5, rename KVM_REQ_RELOAD_GICv4 to RELOAD_GIC,
and use that everywhere.

Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/include/asm/kvm_host.h  |  3 +--
 arch/arm64/kvm/arm.c               | 25 +++++++++++++------------
 arch/arm64/kvm/vgic/vgic-irs-v5.c  |  3 +--
 arch/arm64/kvm/vgic/vgic-mmio-v3.c |  2 +-
 4 files changed, 16 insertions(+), 17 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 9e5a717188679..468cc2427c2f2 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -53,7 +53,7 @@
 #define KVM_REQ_IRQ_PENDING		KVM_ARCH_REQ(1)
 #define KVM_REQ_VCPU_RESET		KVM_ARCH_REQ(2)
 #define KVM_REQ_RECORD_STEAL		KVM_ARCH_REQ(3)
-#define KVM_REQ_RELOAD_GICv4		KVM_ARCH_REQ(4)
+#define KVM_REQ_RELOAD_GIC		KVM_ARCH_REQ(4)
 #define KVM_REQ_RELOAD_PMU		KVM_ARCH_REQ(5)
 #define KVM_REQ_SUSPEND			KVM_ARCH_REQ(6)
 #define KVM_REQ_RESYNC_PMU_EL0		KVM_ARCH_REQ(7)
@@ -61,7 +61,6 @@
 #define KVM_REQ_GUEST_HYP_IRQ_PENDING	KVM_ARCH_REQ(9)
 #define KVM_REQ_MAP_L1_VNCR_EL2		KVM_ARCH_REQ(10)
 #define KVM_REQ_VGIC_PROCESS_UPDATE	KVM_ARCH_REQ(11)
-#define KVM_REQ_RELOAD_GICv5		KVM_ARCH_REQ(12)
 
 /* Bit indices for kvm_arch::flags */
 enum {
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index b46af9cb35ab4..ad3a22eee2046 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1283,19 +1283,20 @@ static int check_vcpu_requests(struct kvm_vcpu *vcpu)
 		if (kvm_check_request(KVM_REQ_RECORD_STEAL, vcpu))
 			kvm_update_stolen_time(vcpu);
 
-		if (kvm_check_request(KVM_REQ_RELOAD_GICv4, vcpu)) {
-			/* The distributor enable bits were changed */
+		if (kvm_check_request(KVM_REQ_RELOAD_GIC, vcpu)) {
+			/* The distributor/IRS enable bits were changed */
 			preempt_disable();
-			vgic_v4_put(vcpu);
-			vgic_v4_load(vcpu);
-			preempt_enable();
-		}
-
-		if (kvm_check_request(KVM_REQ_RELOAD_GICv5, vcpu)) {
-			/* The IRS enable bit was changed */
-			preempt_disable();
-			vgic_v5_put(vcpu);
-			vgic_v5_load(vcpu);
+			switch (vcpu->kvm->arch.vgic.vgic_model) {
+			case KVM_DEV_TYPE_ARM_VGIC_V3:
+				vgic_v4_put(vcpu);
+				vgic_v4_load(vcpu);
+				break;
+			case KVM_DEV_TYPE_ARM_VGIC_V5:
+				vgic_v5_put(vcpu);
+				vgic_v5_load(vcpu);
+				break;
+			default:
+			}
 			preempt_enable();
 		}
 
diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index f73349c02656c..c3ad009db85b2 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -186,8 +186,7 @@ static void vgic_v5_mmio_write_irs_misc(struct kvm_vcpu *vcpu, gpa_t addr,
 
 			/* Reload other vCPUs on an edge */
 			if (was_enabled != !!(val & GICV5_IRS_CR0_IRSEN))
-				kvm_make_all_cpus_request(vcpu->kvm,
-							  KVM_REQ_RELOAD_GICv5);
+				kvm_make_all_cpus_request(vcpu->kvm, KVM_REQ_RELOAD_GIC);
 		}
 		return;
 	case GICV5_IRS_CR1:
diff --git a/arch/arm64/kvm/vgic/vgic-mmio-v3.c b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
index 02292f8e0b431..a3ab7090159fc 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
@@ -154,7 +154,7 @@ static void vgic_mmio_write_v3_misc(struct kvm_vcpu *vcpu,
 
 		if (vgic_supports_direct_sgis(vcpu->kvm) &&
 		    was_enabled != dist->enabled)
-			kvm_make_all_cpus_request(vcpu->kvm, KVM_REQ_RELOAD_GICv4);
+			kvm_make_all_cpus_request(vcpu->kvm, KVM_REQ_RELOAD_GIC);
 		else if (!was_enabled && dist->enabled)
 			vgic_kick_vcpus(vcpu->kvm);
 
-- 
2.47.3


