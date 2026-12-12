Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48691606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 00:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SV0kiAG9;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rDa6LaNn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kwtG78uJ1IL3+tAPQx7BZAyVNMPrDXbxV/nn5kTvfbI=; b=SV0kiAG9xaZewl
	VbE1jP6lZcOWRIF58Be9IoEbySf9hBBUWUjrS0W4bCU0f1DBXzKG4Ix2n59/siLF0888BaT2IWTkp
	yfSKrTIZNxcTGuYcxSvzwiy9XYv2xHNa4ZKuvYo7VLSVKFqjOufH61Gs4LLiTrJ6a0Q2Eos8Mtxl7
	qWqpUD5d4sBj6PsSpohB/EVDXJ10g9kJdJWTKKl53nGYp1xl2QW8zucXpjN0KVTU8u6A5cG5NSKfj
	+DfCGqoHVQv1VHJNKbcWWW3ZryRM2tRCQorUyMm3UXIng+xfZBI5892d81SPeStrfDxvxzmHl7xQY
	mO97ICR1Id5mUC4TgP7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBCu-00000002GOw-1Yr1;
	Sat, 12 Dec 2026 00:43:24 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBCp-00000002GNM-3s70
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 00:43:21 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4C2B51476;
	Fri, 11 Dec 2026 16:43:16 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 493093F86F;
	Fri, 11 Dec 2026 16:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797036199; bh=1wmc0g4CXr3dY1bRxbvbK49erZMlonArV+Xvb+/4ImE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rDa6LaNndNLAdB76PuOvXhwBRXZ8Q8DxdnQoUQCBoMe7MaimW7AlVSTyEH/kDHP9E
	 m50m+QQrH2LO0CC+TL8A2awmNBWd5evfKiybu63OSctggs79GODbu6jJwdLiYVTAhV
	 kLaeICb2nAwa9NGjG2GLDpzOhGq1fVvTBbZzTVBQ=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v2 2/2] KVM: arm64: gic-v5: Don't make the vPE resident while in WFI
Date: Sat, 12 Dec 2026 00:42:50 +0000
Message-Id: <20261212004250.1405546-3-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212004250.1405546-1-justin.he@arm.com>
References: <20261212004250.1405546-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_164320_001796_D7D863E6 
X-CRM114-Status: GOOD (  10.34  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a vCPU is scheduled back in during kvm_vcpu_halt(), vgic_v5_load()
makes its vPE resident and cancels any doorbell request. If the vCPU
has migrated, the next schedule-out can change the doorbell affinity
under the runqueue lock. With forced IRQ threading this can deadlock:

  rq->__lock -> desc->lock -> p->pi_lock -> rq->__lock

Keep the vPE non-resident until kvm_vcpu_wfi() clears IN_WFI, as
vgic_v4_load() does. This preserves the doorbell request across
preemption.

Fixes: 2111261ac1c8 ("KVM: arm64: gic-v5: Request doorbells when VPEs enter WFI")
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/vgic/vgic-v5.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 91810fbd99af..e27467b41c47 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -1171,13 +1171,8 @@ void vgic_v5_load(struct kvm_vcpu *vcpu)
 	u16 vm = vgic_v5_vm_id(vcpu->kvm);
 	u16 vpe = vgic_v5_vpe_id(vcpu);
 
-	/*
-	 * On the WFI path, vgic_load is called a second time. The first is when
-	 * scheduling in the vcpu thread again, and the second is when leaving
-	 * WFI. Skip the second instance as it serves no purpose and just
-	 * restores the same state again.
-	 */
-	if (cpu_if->gicv5_vpe.resident)
+	/* Preserve any doorbell request across schedule-ins during WFI. */
+	if (cpu_if->gicv5_vpe.resident || vcpu_get_flag(vcpu, IN_WFI))
 		return;
 
 	kvm_call_hyp(__vgic_v5_restore_vmcr_apr, cpu_if);
-- 
2.34.1


