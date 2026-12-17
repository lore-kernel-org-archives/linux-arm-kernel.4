Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB20B606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UclV5yCy;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UvRT7RAh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NLAn/AdqCuGKFWyCytojUkayiQB4eWkhTrMi4Dm3J4E=; b=UclV5yCycX+8ZLFY2y9OBvuGs2
	lwa0cnSIMfFtNZ/ih/9nUbwTNbjQvNGVqbMcRsNgxO7GM3p4X2TQkeARy0LjWKKRZKHoVkAW5VpQw
	vAt6eRGY2FyujYMr8sdMV1dBDl5x7lccMRXlnosHDxZysfTjBBKVZaXNAhJzfDvq5UdTW0INr6b/Q
	Ggg9dRg6w1Xcc03fRfy4WQRmjFShtmwO78rQXspt3GozbKVTHrvdtYu2kj9FkEXSvZUQ6hVl1UShm
	H0w/8roW0FxcGwHXCPGPWptgtlgZ6rK1hBbuXOOiyhXhJ3Hvu47P00p3QQin//D3bcfcPFV/9nIV+
	Y2VnnwRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEdf-0000000HQIO-3U0u;
	Thu, 17 Dec 2026 16:47:32 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEdc-0000000HQH6-3jxP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:47:30 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0D400143D;
	Thu, 17 Dec 2026 08:47:23 -0800 (PST)
Received: from gentoo-vm (kajpuc01-mac-mini.manchester.arm.com [10.33.9.44])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id DE3F63F628;
	Thu, 17 Dec 2026 08:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797526045; bh=jlfnD78rDU/i/4Vsc1yDR9Jf25ynVJYnMxsmnBRnYrc=;
	h=From:To:Cc:Subject:Date:From;
	b=UvRT7RAh2Dqc/laX1YJ04WZYA5U0+orEDFRL22Zad4IuBpDr9I7f+kYusAI5Kf1TF
	 Y+rbkidbohofwR/n3mr5R2B0IQWcO1cLKhogJQ4LrsCuD30KCKFgCi0Zq1gVLNkik4
	 CPVMQ6/zTficMrDddImFAwsOke0wMeH2OOz6ro6Q=
From: Kajetan Puchalski <kajetan.puchalski@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Kajetan Puchalski <kajetan.puchalski@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: [PATCH] KVM: arm64: nv: Sanitize CPTR_EL2
Date: Thu, 17 Dec 2026 16:46:15 +0000
Message-ID: <20261217164615.1019886-2-kajetan.puchalski@arm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_084729_013228_AB89D17E 
X-CRM114-Status: GOOD (  14.83  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Accesses to CPTR_EL2 are not RES0/RES1 sanitised, meaning that e.g. a
guest writing to a field which should be RES0 due to a particular
feature not being exposed by the host can observe the write taking
effect as if the feature was exposed. Specifically, on a system with
FEAT_AMUv1 implemented on the host but not exposed by KVM, the guest can
still use CPTR_EL2.TAM and receive vEL2 traps of AMU register accesses
instead of receiving injected undefined register exceptions.

Move CPTR_EL2 to sanitised regs, apply the correct RES0 and RES1 masks
depending on the VHE layout, and apply the masks in the
vcpu_write_sys_reg fast path to ensure correct guest behaviour.

Fixes: e19d533126ac ("KVM: arm64: nv: Add trap description for CPTR_EL2")
Signed-off-by: Kajetan Puchalski <kajetan.puchalski@arm.com>
---
 arch/arm64/include/asm/kvm_host.h |  2 +-
 arch/arm64/kvm/config.c           | 20 ++++++++++++++++++++
 arch/arm64/kvm/nested.c           |  4 ++++
 arch/arm64/kvm/sys_regs.c         |  1 +
 4 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 0614c3b3a40d..c7cab3f48149 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -599,7 +599,6 @@ enum vcpu_sysreg {
 
 	/* EL2 registers */
 	ACTLR_EL2,	/* Auxiliary Control Register (EL2) */
-	CPTR_EL2,	/* Architectural Feature Trap Register (EL2) */
 	HACR_EL2,	/* Hypervisor Auxiliary Control Register */
 	TTBR0_EL2,	/* Translation Table Base Register 0 (EL2) */
 	TTBR1_EL2,	/* Translation Table Base Register 1 (EL2) */
@@ -626,6 +625,7 @@ enum vcpu_sysreg {
 
 	/* Anything from this can be RES0/RES1 sanitised */
 	MARKER(__SANITISED_REG_START__),
+	CPTR_EL2,	/* Architectural Feature Trap Register (EL2) */
 	SCTLR_EL2,	/* System Control Register (EL2) */
 	TCR_EL2,	/* Translation Control Register (EL2) */
 	TCR2_EL2,	/* Extended Translation Control Register (EL2) */
diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
index 6f668148ccc1..a5b9060517f8 100644
--- a/arch/arm64/kvm/config.c
+++ b/arch/arm64/kvm/config.c
@@ -1820,6 +1820,26 @@ struct resx get_reg_fixed_bits(struct kvm *kvm, enum vcpu_sysreg reg)
 	case ICH_HFGITR_EL2:
 		resx = compute_reg_resx_bits(kvm, &ich_hfgitr_desc, 0, 0);
 		break;
+	case CPTR_EL2:
+		if (kvm_has_feat(kvm, FEAT_E2H0)) {
+			resx = (struct resx) {
+				.res0 = CPTR_NVHE_EL2_RES0 | CPTR_EL2_TAM |
+					CPTR_EL2_TTA,
+				.res1 = CPTR_NVHE_EL2_RES1 | CPTR_EL2_TSM,
+			};
+			if (!kvm_has_feat(kvm, FEAT_SVE))
+				resx.res1 |= CPTR_EL2_TZ;
+		} else {
+			resx = (struct resx) {
+				.res0 = CPTR_VHE_EL2_RES0 | CPTR_EL2_TAM |
+					CPACR_EL1_TTA | CPACR_EL1_SMEN,
+			};
+			if (!kvm_has_feat(kvm, FEAT_SVE))
+				resx.res0 |= CPACR_EL1_ZEN;
+			if (!kvm_has_feat(kvm, FEAT_S1POE))
+				resx.res0 |= CPACR_EL1_E0POE;
+		}
+		break;
 	default:
 		WARN_ON_ONCE(1);
 		resx = (typeof(resx)){};
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 78d5b18dbd2d..ba1ac7fe011c 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -2135,6 +2135,10 @@ int kvm_init_nv_sysregs(struct kvm_vcpu *vcpu)
 	resx = get_reg_fixed_bits(kvm, MDCR_EL2);
 	set_sysreg_masks(kvm, MDCR_EL2, resx);
 
+	/* CPTR_EL2 */
+	resx = get_reg_fixed_bits(kvm, CPTR_EL2);
+	set_sysreg_masks(kvm, CPTR_EL2, resx);
+
 	/* CNTHCTL_EL2 */
 	resx.res0 = GENMASK(63, 20);
 	resx.res1 = 0;
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a7710..910a4c0d6f00 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -394,6 +394,7 @@ void vcpu_write_sys_reg(struct kvm_vcpu *vcpu, u64 val, enum vcpu_sysreg reg)
 			write_sysreg_el1(val, SYS_CNTKCTL);
 			break;
 		case CPTR_EL2:
+			val = kvm_vcpu_apply_reg_masks(vcpu, CPTR_EL2, val);
 			write_sysreg_el1(val, SYS_CPACR);
 			break;
 		default:
-- 
2.56.1


