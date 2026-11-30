Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62747606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4ElYHKlm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=il/4k2Gp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2KpMJUF8syap4cQdOJn+2bxsl/4mZi3dx9rTloFp7Qg=; b=4ElYHKlm7K1P7c
	VUFTb7zCygDi5VcxKlUsMefID4an/8MJ18cqIjDCtI/p3IbuB2oEJ8MJukEwFlcP4PlyV1nDhq9C7
	ChIYa1MzEN8W7Yu0j0LncmU+VpPYq74R7OOOPSeX9tK3W8zmSHiwo/S3VR36HKxFnv7IP4QvGWX8N
	A7TktmE391zVPg6xZRiiiRjcWH4BVPnteBR5+Kf12pOeuDvr298SNs8JhY1Up1L30tPa3auQDhp08
	Tbx5rHUru9PRKpfeDC/3vTUQWbZQB5cDPmUWasDPZm/bibUEiPR1lF2paR0NfjiUfHGOXOtxrEo+1
	Jwr5QD+8C4s6fYSfO99g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4US-00000005Ivd-0qqW;
	Mon, 30 Nov 2026 16:44:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4Th-00000005IOl-22Eq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:43:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E7D94621D9;
	Mon, 30 Nov 2026 16:43:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E466F1F0092C;
	Mon, 30 Nov 2026 16:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057024;
	bh=2KpMJUF8syap4cQdOJn+2bxsl/4mZi3dx9rTloFp7Qg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=il/4k2GpuU4TkMlvf/ahKq/GXScmCrkNR6O6geQ/GTjTuitgBNv39rh5bFRgA2T/F
	 GyYO/GoKWBdrndYdeO1OMkUkh0dhDsmRgy8ajWt1KNneVJMk4Pmlttn9yKj7VpwzkB
	 XEogpAysA7qPGeEdF5B/NvdoM0SNEt97W6r/fnAf86oxfwNPeeOFGk8BEYEEMeNWZp
	 LBLb+mosgojPcnTLTcPE7ZRc6enBYzW7Phk4aDMZf3kT7UujOrWMvIImckvsQJ3mje
	 ur+zcSEK3L65URg0rf23m6D9IC51ySIcQkQ4VdYPxOboYXv/MsPPfFjwvkr+xzGi1e
	 /ZxI0aDIOSFGQ==
From: Mark Brown <broonie@kernel.org>
Date: Mon, 30 Nov 2026 16:35:51 +0000
Subject: [PATCH v22 10/16] KVM: arm64: Allow GCS to be enabled for guests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-arm64-gcs-v22-10-80454edf47ea@kernel.org>
References: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
In-Reply-To: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Marc Zyngier <maz@kernel.org>, 
 Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Shuah Khan <shuah@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Leonardo Bras <leo.bras@arm.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
 Yao Yuan <yaoyuan@linux.alibaba.com>, linux-arm-kernel@lists.infradead.org, 
 linux-doc@vger.kernel.org, kvmarm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3409; i=broonie@kernel.org;
 h=from:subject:message-id; bh=gUqe3YmBTqUK4N4XE9AGPc8L9kpUMxRhs0xsm611KfY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5l7fbujzyiKr/LnHn3pUdZ1RE7Q4bTX9sYLE4YHaP1
 PdtPKcOdJSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiM2MY/pfu/Pd2yjKtpVa1
 mzcztjzUbGiauURdZuHyKQn7fI+nJ0swMnwyfnQ6bPbWv0FxEjqp4lorLOcFzD+0eMqbrNdBE86
 wGLMAAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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

Now that required functionality for GCS is in place expose
ID_AA64PFR1_EL1.GCS, allowing guests to be given the feature.
Enforce the architectural dependency on S1PIE.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 arch/arm64/kvm/config.c   | 14 ++++++++++++++
 arch/arm64/kvm/nested.c   |  3 +--
 arch/arm64/kvm/sys_regs.c |  5 +++--
 3 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
index 6f668148ccc1..4e9c4cbba9af 100644
--- a/arch/arm64/kvm/config.c
+++ b/arch/arm64/kvm/config.c
@@ -330,6 +330,12 @@ static bool feat_s1poe(struct kvm *kvm)
 		kvm_has_feat(kvm, FEAT_HPDS));
 }
 
+static bool feat_gcs(struct kvm *kvm)
+{
+	return (kvm_has_feat(kvm, FEAT_GCS) &&
+		kvm_has_feat(kvm, FEAT_S1PIE));
+}
+
 static bool feat_sme_smps(struct kvm *kvm)
 {
 	/*
@@ -1442,6 +1448,13 @@ static const struct reg_bits_to_feat_map id_aa64mmfr3_el1_feat_map[] = {
 static const DECLARE_IDREG_FEAT_MAP(id_aa64mmfr3_el1_desc, ID_AA64MMFR3_EL1,
 				    id_aa64mmfr3_el1_feat_map, FEAT_AA64EL1);
 
+static const struct reg_bits_to_feat_map id_aa64pfr1_el1_feat_map[] = {
+	NEEDS_FEAT(ID_AA64PFR1_EL1_GCS, feat_gcs),
+};
+
+static const DECLARE_IDREG_FEAT_MAP(id_aa64pfr1_el1_desc, ID_AA64PFR1_EL1,
+				    id_aa64pfr1_el1_feat_map, FEAT_AA64EL1);
+
 static const struct reg_bits_to_feat_map ich_hfgrtr_feat_map[] = {
 	NEEDS_FEAT(ICH_HFGRTR_EL2_ICC_APR_EL1 |
 		   ICH_HFGRTR_EL2_ICC_IDRn_EL1 |
@@ -1555,6 +1568,7 @@ void __init check_feature_map(void)
 
 static const struct reg_feat_map_desc *idreg_feat_maps[] = {
 	&id_aa64mmfr3_el1_desc,
+	&id_aa64pfr1_el1_desc,
 };
 
 static bool idreg_apply_deps(struct kvm *kvm, const struct reg_feat_map_desc *r)
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index ed10c8b41cc8..bea2816b6218 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -1857,11 +1857,10 @@ u64 limit_nv_id_reg(struct kvm *kvm, u32 reg, u64 val)
 		break;
 
 	case SYS_ID_AA64PFR1_EL1:
-		/* Only support BTI, SSBS, CSV2_frac */
+		/* Only support GCS, BTI, SSBS, CSV2_frac */
 		val &= ~(ID_AA64PFR1_EL1_PFAR		|
 			 ID_AA64PFR1_EL1_MTEX		|
 			 ID_AA64PFR1_EL1_THE		|
-			 ID_AA64PFR1_EL1_GCS		|
 			 ID_AA64PFR1_EL1_MTE_frac	|
 			 ID_AA64PFR1_EL1_NMI		|
 			 ID_AA64PFR1_EL1_SME		|
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 3fc9e47a3c39..16311d87661b 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2192,10 +2192,12 @@ static u64 sanitise_id_aa64pfr1_el1(const struct kvm_vcpu *vcpu, u64 val)
 	      SYS_FIELD_GET(ID_AA64PFR0_EL1, RAS, pfr0) == ID_AA64PFR0_EL1_RAS_IMP))
 		val &= ~ID_AA64PFR1_EL1_RAS_frac;
 
+	if (!system_supports_gcs())
+		val &= ~ID_AA64PFR1_EL1_GCS;
+
 	val &= ~ID_AA64PFR1_EL1_SME;
 	val &= ~ID_AA64PFR1_EL1_RNDR_trap;
 	val &= ~ID_AA64PFR1_EL1_NMI;
-	val &= ~ID_AA64PFR1_EL1_GCS;
 	val &= ~ID_AA64PFR1_EL1_THE;
 	val &= ~ID_AA64PFR1_EL1_MTEX;
 	val &= ~ID_AA64PFR1_EL1_PFAR;
@@ -3403,7 +3405,6 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 				     ~(ID_AA64PFR1_EL1_PFAR |
 				       ID_AA64PFR1_EL1_MTEX |
 				       ID_AA64PFR1_EL1_THE |
-				       ID_AA64PFR1_EL1_GCS |
 				       ID_AA64PFR1_EL1_MTE_frac |
 				       ID_AA64PFR1_EL1_NMI |
 				       ID_AA64PFR1_EL1_RNDR_trap |

-- 
2.47.3


