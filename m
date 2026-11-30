Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EA7606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nRNNTvFR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onhB5ySx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tF7xBPlS8ebXdpGWkeTocVE/JYxz/7jq0WHmk41rfEA=; b=nRNNTvFRCaJqAC
	VwG2g98xM+kdLGQLo8gFXnY5pXcdFWUxRtIxAjsmVkUmjam4HlQOxCMPuIK4fsGOnTNLqVhGQ4kTz
	vVVmSvF1+HS25VEfqkDYw1y12vO71rpE6p3zzrQ/G9d8tAdeq0pfYdX8U7+SLFArMzlxNRGyq+Kyz
	lxvBdkL/d5uRLfWJ6vRqV5DLy2SUnok3ZSLtoYJ5/uiiAxVGkQuPEdEL2T0J9b4nPLI4bcnBKx3nS
	eSKwQgSSN7thds0pYqyTqB9DG4jikm40ob6N8pyiprCETwNqZZQigq6S9SeuqmGEy2aC0hmpYB2YS
	D+cg2IY4QmLOMa74VMYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4TC-00000005I6v-35pr;
	Mon, 30 Nov 2026 16:43:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4T7-00000005I5J-2aHf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:43:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61CC2404A6;
	Mon, 30 Nov 2026 16:43:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D580F1F00923;
	Mon, 30 Nov 2026 16:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056989;
	bh=tF7xBPlS8ebXdpGWkeTocVE/JYxz/7jq0WHmk41rfEA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=onhB5ySxsvVOOkkfunPk2K292QKrkc0FCnxN7yo5pCfZFASNMpROpH1OlJQoa2NOk
	 2Y4JEv0/u3odVWuzn6iajaNS9I40f8B1p1unq2d7lNucFQmno2LcGZH71CRdf7VeQv
	 n/nx0FMrViiN7sPwu4pCCysKGA3ZmmyAlUVY3Cym07o9q88MZOUr6SIrSkPjnYCGLZ
	 DAeG78gZ31ECER/Iu7y1JY3rkcJYIWPg1UgPBA7/SrAyRyIencyTp/nOI9AnBuo3Te
	 7y0YXHNFsdrM2PBT9uUzKEWn9o720MC7xCDfsHZntH6zqKzEEiY40YZj6lYhkNYCDl
	 a/BTAkCHEQYxw==
From: Mark Brown <broonie@kernel.org>
Date: Mon, 30 Nov 2026 16:35:43 +0000
Subject: [PATCH v22 02/16] KVM: arm64: Drop the SPSR_EL1 and ELR_EL1 trap
 accessors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-arm64-gcs-v22-2-80454edf47ea@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2066; i=broonie@kernel.org;
 h=from:subject:message-id; bh=qhM2/O7fc9UVMhHbVdjNPobmanW5pH4z/Wbf5Oeru5U=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5l7enCm56c0FX3cygtnLtXh3VmMA3bmtyLXO+V0zeN
 7H5wtY7HaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZgIrxbD/3i910w7TktM6zH+
 z2OQGfbrAPu3Ly6hv3x5efieVnqc/cDwP+Pw5L2fqwuunponbchxa1tyfNE995UhvM4L4xuvmrm
 eZgIA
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

An EL1 access to SPSR_EL1 or ELR_EL1 traps to EL2 only when the
effective HCR_EL2.{NV2,NV1,NV} is 011.  The hypervisor itself never runs
a guest with this mode, and since commit 0f1bdabb82be ("KVM: arm64:
Force HCR_EL2.NV1 to RES0 unconditionally") guests cannot configure it
either so we do not need to emulate it.

Remove the unreachable accessors and their sysreg descriptors, they are
redundant and if this were not the case would need to be extended to
enforce EXLOCK once support for GCS guests is added.  Userspace accesses
both registers through the core register interface so is unaffected.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 arch/arm64/kvm/sys_regs.c | 27 ---------------------------
 1 file changed, 27 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a7710..399dfcf102ae 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2852,30 +2852,6 @@ static bool access_sp_el1(struct kvm_vcpu *vcpu,
 	return true;
 }
 
-static bool access_elr(struct kvm_vcpu *vcpu,
-		       struct sys_reg_params *p,
-		       const struct sys_reg_desc *r)
-{
-	if (p->is_write)
-		vcpu_write_sys_reg(vcpu, p->regval, ELR_EL1);
-	else
-		p->regval = vcpu_read_sys_reg(vcpu, ELR_EL1);
-
-	return true;
-}
-
-static bool access_spsr(struct kvm_vcpu *vcpu,
-			struct sys_reg_params *p,
-			const struct sys_reg_desc *r)
-{
-	if (p->is_write)
-		__vcpu_assign_sys_reg(vcpu, SPSR_EL1, p->regval);
-	else
-		p->regval = __vcpu_sys_reg(vcpu, SPSR_EL1);
-
-	return true;
-}
-
 static bool access_cntkctl_el12(struct kvm_vcpu *vcpu,
 				struct sys_reg_params *p,
 				const struct sys_reg_desc *r)
@@ -3510,9 +3486,6 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	PTRAUTH_KEY(APDB),
 	PTRAUTH_KEY(APGA),
 
-	{ SYS_DESC(SYS_SPSR_EL1), access_spsr},
-	{ SYS_DESC(SYS_ELR_EL1), access_elr},
-
 	{ SYS_DESC(SYS_ICC_PMR_EL1), undef_access },
 
 	{ SYS_DESC(SYS_AFSR0_EL1), access_vm_reg, reset_unknown, AFSR0_EL1 },

-- 
2.47.3


