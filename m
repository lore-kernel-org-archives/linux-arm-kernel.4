Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D28F606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 02:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GV7J+10g;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PiwHN0ss
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xSHX/qjDIFVkrkCdXYozC3kl2Nq9OW6Gtn1YUyzyEc4=; b=GV7J+10gZFHknB
	1zE/ihw7ASBtw2MiF+cZhrxNCMSXIvHMth2reJDD0qI5yRTgE1ySLNDstcmLKPHFyOifAunhaNYhZ
	nttlCxttpsCUmMFCF/nKx38x5asF/2m6csRWCjp2acLYJT5H09BADeJXQYG4zspYAsmkkEUCpQJcK
	rK30wNkhedHKTvwqsbJSOLBOTHQHGtuIV63MhGkm8gJI2IQeS1K8Y17jVWI1/AfUUx9XE1OiyLRCm
	YXWBiry1GkG0SBTWCd4qTKE0m3SC7k0ioSPxP2oQGC0TOQbWbzRv5PpNhksoqyPFzEVf7fnXvS7JC
	ZXwI+rg5/f7Q485aMW3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0Bn-00000001Rvh-1OEn;
	Mon, 28 Dec 2026 02:10:19 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0Bg-00000001RuR-3Q3j
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 02:10:14 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8FC50497;
	Sun, 27 Dec 2026 18:10:09 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.197.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id E152C3F85F;
	Sun, 27 Dec 2026 18:10:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798423812; bh=kc+KcUjstPICDfibOQX/CLoS4hhrcffgDAEHXa3tgiE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PiwHN0ssMDyJA7BG+O8mn2AAlY1NJyG2SOx9M//OxzR7H6MqBJis4nYyKxt/jbHIR
	 io6t5nX5HPHU88F68nu06Le0ypDKQw2DNXr2OT5UVaaBNIcsGiBc+93oGO3s2Vc+X5
	 DfuYF9jfnVyfcEQiyl3uTpmPpOkzyimyl4X+LCOY=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	WeiLin.Chang@arm.com,
	Jia He <justin.he@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] KVM: arm64: nv: Exclude LRs with a pending EOI from ICH_ELRSR_EL2
Date: Mon, 28 Dec 2026 02:09:44 +0000
Message-Id: <20261228020945.1175235-2-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228020945.1175235-1-justin.he@arm.com>
References: <20261228020945.1175235-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_181012_944064_4248EB5D 
X-CRM114-Status: GOOD (  13.04  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An L1 hypervisor can use ICH_ELRSR_EL2 to find a free list register.
KVM reports all invalid LRs as empty, including LRs that have the EOI
bit set. If L1 reuses such an LR before reading ICH_EISR_EL2, it loses
the EOI indication for the previous interrupt.

Arm IHI 0069H.c, section 12.5.6, sets the ICH_ELRSR_EL2 bit when
State == 00 and either HW == 1 or EOI == 0. Section 12.5.13 asserts
ICH_MISR_EL2.U when ICH_HCR_EL2.UIE is set and at most one LR has a
valid state (State != 00).

Check the empty condition explicitly for ICH_ELRSR_EL2, and track
invalid LRs separately in struct mi_state so underflow detection does
not depend on ICH_ELRSR_EL2.

Fixes: 96c2f03311de ("KVM: arm64: nv: Plumb handling of GICv3 EL2 accesses")
Cc: stable@vger.kernel.org
Signed-off-by: Jia He <justin.he@arm.com>
Reviewed-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-v3-nested.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v3-nested.c b/arch/arm64/kvm/vgic/vgic-v3-nested.c
index 82bfc4d4f122..b6f3d0f19b94 100644
--- a/arch/arm64/kvm/vgic/vgic-v3-nested.c
+++ b/arch/arm64/kvm/vgic/vgic-v3-nested.c
@@ -22,6 +22,7 @@
 struct mi_state {
 	u16	eisr;
 	u16	elrsr;
+	u16	invlr;
 	bool	pend;
 };
 
@@ -140,9 +141,14 @@ static bool lr_triggers_eoi(u64 lr)
 	return !(lr & (ICH_LR_STATE | ICH_LR_HW)) && (lr & ICH_LR_EOI);
 }
 
+static bool lr_is_empty(u64 lr)
+{
+	return !(lr & ICH_LR_STATE) && ((lr & ICH_LR_HW) || !(lr & ICH_LR_EOI));
+}
+
 static void vgic_compute_mi_state(struct kvm_vcpu *vcpu, struct mi_state *mi_state)
 {
-	u16 eisr = 0, elrsr = 0;
+	u16 eisr = 0, elrsr = 0, invlr = 0;
 	bool pend = false;
 
 	for (int i = 0; i < kvm_vgic_global_state.nr_lr; i++) {
@@ -150,13 +156,16 @@ static void vgic_compute_mi_state(struct kvm_vcpu *vcpu, struct mi_state *mi_sta
 
 		if (lr_triggers_eoi(lr))
 			eisr |= BIT(i);
-		if (!(lr & ICH_LR_STATE))
+		else if (lr_is_empty(lr))
 			elrsr |= BIT(i);
+		if (!(lr & ICH_LR_STATE))
+			invlr |= BIT(i);
 		pend |= (lr & ICH_LR_STATE) == ICH_LR_PENDING_BIT;
 	}
 
 	mi_state->eisr	= eisr;
 	mi_state->elrsr	= elrsr;
+	mi_state->invlr	= invlr;
 	mi_state->pend	= pend;
 }
 
@@ -192,7 +201,7 @@ u64 vgic_v3_get_misr(struct kvm_vcpu *vcpu)
 	if (__vcpu_sys_reg(vcpu, ICH_HCR_EL2) & ICH_HCR_EL2_UIE) {
 		int used_lrs = kvm_vgic_global_state.nr_lr;
 
-		used_lrs -= hweight16(mi_state.elrsr);
+		used_lrs -= hweight16(mi_state.invlr);
 		reg |= (used_lrs <= 1) ? ICH_MISR_EL2_U : 0;
 	}
 
-- 
2.34.1


