Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7A8606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 13:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hK/aUIzt;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ozCi1Pw+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fvFTGEwFTzfuzgl/iPSDf0EbngdwbkYigofHrSEY5T0=; b=hK/aUIztxIMDBQ
	k5H2ThFcP+H4cx4NN4VD3+ewVsy8SO+pP/FIAFonPoTksI9pGCb3V05wJ2IPYTW+Hb/ai7W1OivdH
	59QKjeUSsQluv35nZ7rcX047WpsuG6VMRXIj4hKSPjrBFLzOC3PDB38rzJ7qTA3/3OMoV08taMayZ
	AGZgVgTF1owYeG7loL4ePQ8hPFf+miZgSgy08wHN6mnzu1TlpBEjwOkaLSzyoA7RJhroUN/bN06jx
	YftEnBCI7C7IrFV2GWT5tVsG0Zcs4U9GWtoPo8mW5q7Hrw+YbpCAFD6Q9LTGnZmVVSTYewNhaub95
	otzlI9/RCehzsIXO1Orw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCh1-00000003cVV-3Jok;
	Sun, 06 Dec 2026 13:54:19 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCh0-00000003cV4-0iKq
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 13:54:19 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 98A3A14BF;
	Sun,  6 Dec 2026 05:54:14 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 694433F632;
	Sun,  6 Dec 2026 05:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565257; bh=29UySwpBfViTcbff4Bbwmu67EShRdoTOQC4/2s3kDPI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ozCi1Pw+dHpGO79mIQ7dTzarMZeMh69Or7Lm3JpOmeUp6fkBj845F0qEJzpu854np
	 i9M+KwEaolwDEkmOyN8T+2Ia0QfK0Cp88S4TmlldAao1KA1r5U4SXXHvVMaMGNnTvD
	 i79x/2SeXyewdS8i79/J13g9h200OOqPeN2t/ODo=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Ricardo Koller <ricarkol@google.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 01/10] KVM: arm64: Preserve vSGI state when pending queries fail
Date: Sun,  6 Dec 2026 13:53:45 +0000
Message-Id: <20261206135354.1519499-2-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206135354.1519499-1-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_055418_309212_EC49016B 
X-CRM114-Status: GOOD (  13.59  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vgic_v4_disable_vsgis() clears irq->hw before reading the pending state
from the GIC. On failure, an uninitialised 'pending' is copied into
pending_latch and the SGI is deactivated anyway.

Switch the SGI to SW only after reading its pending state. On failure,
leave the SGI in HW, drop the lock and reference, and abort the switch.
Because rolling back already-switched SGIs would rely on the same
failing ITS/redistributor operations, mark the VM dead before resuming
the guest.

Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/vgic/vgic-v4.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
index ed236f083f0d..b4f8e5653bf9 100644
--- a/arch/arm64/kvm/vgic/vgic-v4.c
+++ b/arch/arm64/kvm/vgic/vgic-v4.c
@@ -155,28 +155,28 @@ static void vgic_v4_enable_vsgis(struct kvm_vcpu *vcpu)
 	}
 }
 
-static void vgic_v4_disable_vsgis(struct kvm_vcpu *vcpu)
+static int vgic_v4_disable_vsgis(struct kvm_vcpu *vcpu)
 {
-	int i;
+	int i, ret = 0;
 
 	for (i = 0; i < VGIC_NR_SGIS; i++) {
 		struct vgic_irq *irq = vgic_get_vcpu_irq(vcpu, i);
 		struct irq_desc *desc;
 		unsigned long flags;
 		bool pending;
-		int ret;
 
 		raw_spin_lock_irqsave(&irq->irq_lock, flags);
 
 		if (!irq->hw)
 			goto unlock;
 
-		irq->hw = false;
 		ret = irq_get_irqchip_state(irq->host_irq,
 					    IRQCHIP_STATE_PENDING,
 					    &pending);
-		WARN_ON(ret);
+		if (ret)
+			goto unlock;
 
+		irq->hw = false;
 		irq->pending_latch = pending;
 
 		desc = irq_to_desc(irq->host_irq);
@@ -184,7 +184,11 @@ static void vgic_v4_disable_vsgis(struct kvm_vcpu *vcpu)
 	unlock:
 		raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
 		vgic_put_irq(vcpu->kvm, irq);
+		if (ret)
+			return ret;
 	}
+
+	return 0;
 }
 
 void vgic_v4_configure_vsgis(struct kvm *kvm)
@@ -200,8 +204,11 @@ void vgic_v4_configure_vsgis(struct kvm *kvm)
 	kvm_for_each_vcpu(i, vcpu, kvm) {
 		if (dist->nassgireq)
 			vgic_v4_enable_vsgis(vcpu);
-		else
-			vgic_v4_disable_vsgis(vcpu);
+		else if (vgic_v4_disable_vsgis(vcpu)) {
+			/* There is no way back from a partial switch */
+			kvm_vm_dead(kvm);
+			break;
+		}
 	}
 
 	kvm_arm_resume_guest(kvm);
-- 
2.34.1


