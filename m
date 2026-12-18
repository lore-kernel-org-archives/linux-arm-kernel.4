Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ECC6606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NB7eu7EH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Myhb1/GJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0m+kkTGwnCgOCEiAfTX/Ri3yfwa3Fb0mz1lKyhwRrGo=; b=NB7eu7EH+NfwTV
	y7NQgAep84XPQpnZWZ4EcX2wmHBVzgcRH3U55AXuhBbPmoIt7FvAeR8Jp/fzSMdYVc9+AlXjuTseD
	Bf+Gdo2WomgAmwmfZowUwPnKUDsQew/dDTZ1MOpUNrMDGGV3mwwQdcFujq6vhqIo+4vozOXq/y/Oq
	9PyuVY6MDZ6Q6vcPUbtJyqU3YyMxMy/OXjgLL8rCpSamBJcvAVSUZLiBo+KUCOrRKgToDNttfB/oo
	5y+jlNJ3CPdtQZ54mdQPUhwnM4eXS1j+uW3tJLjaGGlAL87XJaSdMMXQev87+B5AvhoE2BBg3D63T
	+SXhKMcialoWdu3t0D7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZMN-00000002pSi-2GOl;
	Fri, 18 Dec 2026 14:55:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZML-00000002pQz-3o9I
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:55:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4883B40B85;
	Fri, 18 Dec 2026 14:55:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C3D91F000DE;
	Fri, 18 Dec 2026 14:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605701;
	bh=0m+kkTGwnCgOCEiAfTX/Ri3yfwa3Fb0mz1lKyhwRrGo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Myhb1/GJ9O/KszzrH/tJJGgrTn7sHCrn8gnh0hX12ljjQ0GRpfogYl+XaQTvblJz8
	 nVri/1xC+219LBxfG5yrUFRxrCHIONhyaiHgiDrRAHFE4HE9VMc/gLEFxAtW6Kg49t
	 qY0sOa1HlDGjnUpNgNwTRAxuzDbIXJ4qN2ZzsgBvEUmQVsAOU1XgpkTko6xnObM8so
	 g9YL+/Cw6FXDEXNGHw/ukyptFuVJpVQ4z/Tcmwxt+e5VU6bqtZUed8genl/6F3cY+V
	 nRhAgo11AubvVPSZKy55aER9L6XfFh8fABoG2+CGenmLYZiUuD72AR+v9Jp9ARM/HS
	 QeArhfyD/Iddg==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xeZMJ-0000000DBAg-1ggA;
	Fri, 18 Dec 2026 14:54:59 +0000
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
Subject: [PATCH 7/8] KVM: arm64: vgic-v5: Unblock WFI when enabling the IRS
Date: Fri, 18 Dec 2026 14:54:53 +0000
Message-ID: <20261218145455.3631025-8-maz@kernel.org>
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

From: Sascha Bischoff <sascha.bischoff@arm.com>

A vCPU entering WFI while the IRS is disabled does not request a
doorbell. If another vCPU enables the IRS, the reload request wakes
the thread, but the halt loop does not treat that request as a reason
to leave WFI. It can put the vCPU back to sleep without making its vPE
resident, so subsequent interrupts cannot wake it.

Use the __vgic_reload() primitive to force a reload on all vCPUs, kicking
them out of WFI is they were there the first place.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-irs-v5.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-irs-v5.c b/arch/arm64/kvm/vgic/vgic-irs-v5.c
index c3ad009db85b2..ee9e82d555073 100644
--- a/arch/arm64/kvm/vgic/vgic-irs-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-irs-v5.c
@@ -184,9 +184,8 @@ static void vgic_v5_mmio_write_irs_misc(struct kvm_vcpu *vcpu, gpa_t addr,
 
 			WRITE_ONCE(vgic->enabled, !!(val & GICV5_IRS_CR0_IRSEN));
 
-			/* Reload other vCPUs on an edge */
 			if (was_enabled != !!(val & GICV5_IRS_CR0_IRSEN))
-				kvm_make_all_cpus_request(vcpu->kvm, KVM_REQ_RELOAD_GIC);
+				__vgic_reload(vcpu->kvm);
 		}
 		return;
 	case GICV5_IRS_CR1:
-- 
2.47.3


