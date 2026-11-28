Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84CE606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 21:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nT/qFHtK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmjHPvyD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RLtiaEshZYDA0sNSd7243lTuKZq3VocJmtl3LW/5Cdg=; b=nT/qFHtK9PQ81e8uwzuA49pcYD
	1gaIYcH4WeGXMguQIaqG3WufSltRgNDBlPxzPkmBwLs1M7db3sq88h/k/U+fundSufaUljzqhwzsD
	V5u/+Lh9IGTGQwbKcUmlrIfJ+BCX0IuvfRj88QUbYpEp9csWm8HlnXrdpQbTuukAuLgg5Elp59N4u
	NQ+Q4WkRpDLanPd+mYoZevAyUSKOeGKqSAu9uYPmQaleG3Usaw8Xpvuki76kgzqFrrTqwHsDr7JUl
	MLdBV9/xVM0gTrspGBkJg7/EfG7w0xKtvqc7uxPEZOceGtw3NV29OOPRKUzNAaTb+aE5tb5k23ZxO
	BFLiFv6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQ87-00000001DQd-0A10;
	Sat, 28 Nov 2026 21:38:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQ85-00000001DQV-0WkU
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 21:38:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 93A1C43DC2;
	Sat, 28 Nov 2026 21:38:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57401F000C1;
	Sat, 28 Nov 2026 21:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795901924;
	bh=RLtiaEshZYDA0sNSd7243lTuKZq3VocJmtl3LW/5Cdg=;
	h=From:Date:Subject:To:Cc;
	b=fmjHPvyDDEex7F54Es5rc9lggp04x6Gt4NLmom7yzHdaYpqlQP80+ioyRNwxEgyaU
	 udSpxvYqqcnkQ0u62Yq+t1MfwhWryjZAM8riTiy56EmgbC1s6n1CJ0j7NzFi/UZq9E
	 NmerffROSlCCSZyeVEHciW0Cr7taLpMWIbHNP3f0iq/YwSzLbv8EIRcEvZoLZzEa9W
	 WtUVwSpHME8iPQlaor2nS+4LQsu9ReEjizj6aKiD9T0VdXTdCRSzSaoNBEytdutkV+
	 YkC/wmMyYQ5untJJ+ZnGypOfWvE7kz27nm6lJgXsdDRLIB427WJtIk7VVPp0ZNlIlN
	 B2DeMmFN7VLZQ==
From: Mark Brown <broonie@kernel.org>
Date: Sat, 28 Nov 2026 21:33:52 +0000
Subject: [PATCH] KVM: arm64: Handle trapped reads of SCTLR2_EL2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-kvm-arm64-sctlr2-read-v1-1-a72a88a86215@kernel.org>
X-B4-Tracking: v=1; b=H4sIAMBIC2sC/yXM0Q6CMAyF4VchvbaJXdhMfBXDxRxFq4KmRUKy8
 O4MuPySc/4MxipscK0yKE9i8h0K6FRBesbhwShtMbizC0Tugu+px6h9qNHS+FGHyrHFwJ58Vxa
 Baijfn3In8969NYftf39xGrcYLMsK/N1ijnkAAAA=
X-Change-ID: 20261127-kvm-arm64-sctlr2-read-6e515f611614
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 kvmarm@lists.linux.dev, Mark Brown <broonie@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1932; i=broonie@kernel.org;
 h=from:subject:message-id; bh=fIdS1Dy0wAU5VCy+uMZuy03ZAvQGWwUEwXmTJ5u7rhE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK5Pe//NDA1Vkppvzm/40b0nau+eeI3LmoW7WhP8tyue
 KyftzO2o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABO58oDhn32w9pSk5lWZPK37
 y2yvHv4aO/s5h131t+pX9sdy6n4lHWFkWCrGf2pqUYaT58o/+3rq9qppbNWVa7Rg9C5IvR518ON
 WdgA=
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A read of SCTLR2_EL2 from virtual EL2 can trap to the hypervisor for
local emulation.  The descriptor for it uses access_vm_reg(), which
is intended to handle writes trapped by HCR_EL2.TVM and calls BUG_ON()
for a read.

Use access_rw() for SCTLR2_EL2, as is done for SCTLR_EL2, which provides
a straightforward read path.  For the write path this drops the use of
kvm_toggle_cache() which checks if cache flushes or disabling of
HCR_EL2.TVM are required.  The cache state is not managed in SCTLR2_EL2
so a write to it cannot trigger a flush.  If the caches were already on
we would delay disabling HCR_EL2.TVM.  Since SCTLR2_EL2 should only be
present on systems with FEAT_S2FWB this should not occur, but in any
case it would be a performance rather than correctness issue.

Fixes: 81fbef164766 ("KVM: arm64: Wire up SCTLR2_ELx sysreg descriptors")
Signed-off-by: Mark Brown <broonie@kernel.org>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/sys_regs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index c7d91138a6d4..6bc0bccfcda4 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -3833,7 +3833,7 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	EL2_REG_VNCR(VMPIDR_EL2, reset_unknown, 0),
 	EL2_REG(SCTLR_EL2, access_rw, reset_val, SCTLR_EL2_RES1),
 	EL2_REG(ACTLR_EL2, access_rw, reset_val, 0),
-	EL2_REG_FILTERED(SCTLR2_EL2, access_vm_reg, reset_val, 0,
+	EL2_REG_FILTERED(SCTLR2_EL2, access_rw, reset_val, 0,
 			 sctlr2_el2_visibility),
 	EL2_REG_VNCR(HCR_EL2, reset_hcr, 0),
 	EL2_REG(MDCR_EL2, access_mdcr, reset_mdcr, 0),

---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm master
change-id: 20261127-kvm-arm64-sctlr2-read-6e515f611614

Best regards,
--  
Mark Brown <broonie@kernel.org>


