Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8128606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IoHafMK8;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YTD1MH3r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ycDhDeLj+asz5oGz3ji0R46WoZi69D3DXZu9yf2JZko=; b=IoHafMK8NKd3FiHL5wmksZCuco
	+iNaXXHWLXZ7BoHOfBI5Zp3zTL0qQCfrxVqHJtXDWKiIDJR5zCBO3rFRjN77VPWhcj0QSnQSybZ72
	sdYXOjbkFxhURw7z3evMzaHx/MbcHRa4Xwg/1qeGMTHg5FycIKHu08WOUEzy2TCYTNiHr400/pC8S
	KOwUU1GhFV2pdGfa2HEwgotX+xlKpG+QXUWaoN1wzgOFvaxhhn2GOF2DxRMtZNB02dycGgPMTE1Y+
	EbFijvXQ0PBhZdACiCAwO4SwuZQUnbKEg6JDkvm1UpMvOaWE3rKdb+0scZLJz6KnNQ7OZgUqnSlVZ
	+U63CwvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJZ2-0000000CyRY-1gQU;
	Wed, 23 Dec 2026 10:27:20 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJYz-0000000CyQv-3iEi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:27:19 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B0190152B;
	Wed, 23 Dec 2026 02:27:11 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.197.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 8B0663FA21;
	Wed, 23 Dec 2026 02:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798021634; bh=FD5W1994zsmxDthgFLKfG3T6XGEFa9kaNUmdVLk8PE4=;
	h=From:To:Cc:Subject:Date:From;
	b=YTD1MH3rOi3fDFJh6/RovHWa1a6ccsop7GyFvjd2Wast0bXI9udg5oYqHvsxedbMO
	 JDIc+m5r0oZ0DV0hVXjmuJZpd6cF1kUXlM1ZJLqErgZytXAqQjO2ROX2OVGNuOfjSN
	 1UVVe2TWusO3SSviALs/0HgZM5Fdl1zSqZuRZirw=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] KVM: arm64: nv: Exclude LRs with a pending EOI from ICH_ELRSR_EL2
Date: Wed, 23 Dec 2026 10:26:53 +0000
Message-Id: <20261223102653.63935-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_022718_054789_C002E500 
X-CRM114-Status: GOOD (  11.15  )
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

An L1 hypervisor can use ICH_ELRSR_EL2 to find a free list register.
KVM reports every invalid LR as empty, including software LRs with
EOI set. If L1 reuses such an LR before reading ICH_EISR_EL2, it
loses the EOI indication for the previous interrupt.

Arm IHI 0069G, sections 12.4.3 and 12.4.4, excludes these LRs from
the empty list. Report each invalid LR in either EISR or ELRSR.
Count both sets of invalid LRs when checking for underflow, which
depends only on the number of valid LRs.

Fixes: 96c2f03311de ("KVM: arm64: nv: Plumb handling of GICv3 EL2 accesses")
Cc: stable@vger.kernel.org
Signed-off-by: Jia He <justin.he@arm.com>
---

 arch/arm64/kvm/vgic/vgic-v3-nested.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v3-nested.c b/arch/arm64/kvm/vgic/vgic-v3-nested.c
index 82bfc4d4f122..2e1fdbbad83a 100644
--- a/arch/arm64/kvm/vgic/vgic-v3-nested.c
+++ b/arch/arm64/kvm/vgic/vgic-v3-nested.c
@@ -150,7 +150,7 @@ static void vgic_compute_mi_state(struct kvm_vcpu *vcpu, struct mi_state *mi_sta
 
 		if (lr_triggers_eoi(lr))
 			eisr |= BIT(i);
-		if (!(lr & ICH_LR_STATE))
+		else if (!(lr & ICH_LR_STATE))
 			elrsr |= BIT(i);
 		pend |= (lr & ICH_LR_STATE) == ICH_LR_PENDING_BIT;
 	}
@@ -192,7 +192,7 @@ u64 vgic_v3_get_misr(struct kvm_vcpu *vcpu)
 	if (__vcpu_sys_reg(vcpu, ICH_HCR_EL2) & ICH_HCR_EL2_UIE) {
 		int used_lrs = kvm_vgic_global_state.nr_lr;
 
-		used_lrs -= hweight16(mi_state.elrsr);
+		used_lrs -= hweight16(mi_state.elrsr | mi_state.eisr);
 		reg |= (used_lrs <= 1) ? ICH_MISR_EL2_U : 0;
 	}
 

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

