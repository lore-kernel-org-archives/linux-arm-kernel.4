Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F73606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 01:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zspi27f5;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=up5kSZpO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DVx8T/vju2E+yJPwoeAKH5w+XYoDK6EyldZiC0z8uY4=; b=zspi27f5JZChIN
	MWOWDHUmuSOyoVyXRwJg9ouMmijG2hrdRuPHu1DH6VFrOPkKN02oCftU/1JlJas2tal01Iq7n63Of
	2mkrBQgeo/dcyvpniDrp51cMNeJqq6z7BP46u4ve1KnY3Lv9L8lQ4FcBRb+k5TCUGyIRxTWrOfzkN
	BOjU/bD17fkE9ymqH6dXY12glqip3ocsFAis3zrm+JjT3BcR87az8rfweUyEEmD7tX1JBl1UqqhGE
	NWibaJ4NabTCwTpdwJr4U3OFu9wgWW7qpkdOj+P77HubxY5GrF6sYaSmM7ktecDYCy2CGqMwPIpwF
	B6y4xhQC8bzPhGelyeWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajjl-00000007tQ6-1bWd;
	Tue, 08 Dec 2026 01:11:21 +0000
Received: from out203-205-221-190.mail.qq.com ([203.205.221.190])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajjh-00000007tP9-3VZi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 01:11:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796692275; bh=DVx8T/vju2E+yJPwoeAKH5w+XYoDK6EyldZiC0z8uY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=up5kSZpOQEIMiaoTzlg9e5JFiOMv0RUgh++ZC5Bah9ALAPG2yVXuNyeChN5ujx50p
	 v3ot7Fq6JpiIbEOcsdlxhrt68pgdIE8ZRhWU0qxvWHSiDNhJ+iNwOdoFHkNghO0BFm
	 h/dwd67XP0CJikTHHJWKtSP5I1T4jfWSMlbLe0Tg=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2491DCD9; Tue, 08 Dec 2026 09:09:09 +0800
X-QQ-mid: xmsmtpt1796692268tsh8vm1mn
Message-ID: <tencent_04B8CFA4167BBC14B9730D44E96743202008@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoeMr/bKS8HtX9mJ3GzhY7U3dgUwSELMRmtF5643jIhFIDYZmDJUA
	 gtRRhpUQ5PHN2fLdiZSTWJQZr3bD5Zxtd35be/PtWBtfOADcNMng58TPgv74T0QcpRC87NmpSJur
	 WVNEHVCuJqUqQFqLn8LYD1Mh4ZTI0Jc++KJBxq4wyQNAm8ubFSQ3gQLMv9mWkHzHoocruk70qPFA
	 DNDpF+Rfni/Yo+7rAudXuMAaJjCspWVSS6cDbknygOam8FDGAyeXMdFt2xNZ9hDEypfvaUl2TjPn
	 tgrKp3mpJ+FY8RYk0PmiYN8cho3yde+qO/d2OD4d4POMbvq0QkDPgAW4Tk4J9oJeER8GJQMttzIk
	 BKrxec9vJfbLt9ToH2drswoBUxtqRS0Re/RDTZdAfDO9F8K5ROSzTbEk84h6wbl8KT8NRiC8zpiy
	 LEdZC6kBZKdIWGG0ypyCzrKv8ltZ9fVZEUA1kbQTQL6ORWJVEksBxv/e7Vdgf79ozP+LG79px9+R
	 NwqTMmbqtK4NL3hA2fAV5pe+yWKAdpA83nTbLaCmtRPp7qeONenmujtDIqmhCQKXMLO/DyF419G3
	 1Opief00kh+lNzMbt9X1wxMccM63ah6z8tE9ZmFn2MJh9FPa5XjXJFs8/xSmx3XmGCNMtVtWdUV4
	 Pp65JGHzt82F4Y4DHBFJ4kyYVPTHAt4eMzXxgPcZlTxQdfi9o4Bo49pi82Ry5bfZnZ2NWhXcc7B2
	 UJZjbO5W6sKdnna95R2aabY+8/c7dKcjJLT+Mlgep2jE8mI9hjtKjOvWUOMkI0Ky0tv9ySLnA08H
	 g9bx2j/kFcPEVz4eksti2bTmsMDrkNBgjiM5McaWeyje4MOkNjdoDZN2uPzaGrUyuM8zwA6WRjBR
	 TzOayceaPchEmOdTPm5FnCyhaPa2Cz96EqyzCX3d31EI+vUqajHnN0fiyiy2gczcTC+bXS0azI6j
	 ofGSKWbzU7LCQxQXgMimswlDLrg00A7LMbypJDIpWeN4nfHMQbs9pMuVQ74Z1L
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Minhang Zhang <sesame_h@qq.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Christoffer Dall <christoffer.dall@linaro.org>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Minhang Zhang <zhangminhang@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] KVM: arm64: Trap RAS error records whenever the host has RAS
Date: Tue,  8 Dec 2026 09:09:02 +0800
X-OQ-MSGID: <20261208010904.51444-2-sesame_h@qq.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
References: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_171118_240949_E19B6E58 
X-CRM114-Status: GOOD (  14.64  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Minhang Zhang <zhangminhang@kylinos.cn>

From: Minhang Zhang <zhangminhang@kylinos.cn>

KVM uses HCR_EL2.TERR to trap guest accesses to the RAS error record
registers and emulate them as RAZ/WI or UNDEF, according to the features
exposed to the guest. However, vcpu_set_hcr() and pkvm_vcpu_reset_hcr()
enable the trap only when cpus_have_final_cap(ARM64_HAS_RAS_EXTN) is true.

That capability is only registered when CONFIG_ARM64_RAS_EXTN is enabled.
On a RAS-capable host built without this option, accesses can reach the
physical error record registers instead of KVM's emulation.

Commit 1fab657cb2a0 ("KVM: arm64: Make ID_AA64PFR0_EL1.RAS writable")
also allows userspace to hide RAS from the guest. Without TERR, accesses
by such a guest are not trapped for access_ras() to inject an UNDEF.

Set HCR_EL2.TERR based on the RAS field in the host's sanitised
ID_AA64PFR0_EL1, independently of CONFIG_ARM64_RAS_EXTN. Do this in both
the host and hyp initialisation paths: in protected mode, hyp rebuilds
HCR_EL2 and does not import TERR from the host. Use hyp's existing copy
of the sanitised ID register for the latter.

Leave the capability check for HCR_EL2.TEA unchanged, as this change only
concerns accesses to the error record registers.

Fixes: 558daf693e0c ("KVM: arm64: Emulate RAS error registers and set HCR_EL2's TERR & TEA")
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
Changes in v2:
- No code or commit-message changes; renumbered as 1/3.

 arch/arm64/kvm/hyp/nvhe/pkvm.c |  8 +++++---
 arch/arm64/kvm/sys_regs.c      | 14 +++++++++++---
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
index 6442200cd40b..3ed8716d9257 100644
--- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
+++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
@@ -52,12 +52,14 @@ static void pkvm_vcpu_reset_hcr(struct kvm_vcpu *vcpu)
 	if (has_hvhe())
 		vcpu->arch.hcr_el2 |= HCR_EL2_E2H;
 
-	if (cpus_have_final_cap(ARM64_HAS_RAS_EXTN)) {
+	if (cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
 		/* route synchronous external abort exceptions to EL2 */
 		vcpu->arch.hcr_el2 |= HCR_EL2_TEA;
-		/* trap error record accesses */
+
+	/* Trap error record accesses whenever the host implements RAS. */
+	if (SYS_FIELD_GET(ID_AA64PFR0_EL1, RAS,
+			  id_aa64pfr0_el1_sys_val) != ID_AA64PFR0_EL1_RAS_NI)
 		vcpu->arch.hcr_el2 |= HCR_EL2_TERR;
-	}
 
 	if (cpus_have_final_cap(ARM64_HAS_STAGE2_FWB))
 		vcpu->arch.hcr_el2 |= HCR_EL2_FWB;
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a7710..3eb872c11428 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -5831,12 +5831,20 @@ static void vcpu_set_hcr(struct kvm_vcpu *vcpu)
 
 	if (has_vhe() || has_hvhe())
 		vcpu->arch.hcr_el2 |= HCR_EL2_E2H;
-	if (cpus_have_final_cap(ARM64_HAS_RAS_EXTN)) {
+	if (cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
 		/* route synchronous external abort exceptions to EL2 */
 		vcpu->arch.hcr_el2 |= HCR_EL2_TEA;
-		/* trap error record accesses */
+
+	/*
+	 * Trap error record accesses whenever the host implements RAS. This is
+	 * a property of the hardware, not of the kernel configuration, and the
+	 * trap is what allows access_ras() to hide the registers from a guest
+	 * that has been given ID_AA64PFR0_EL1.RAS == NI.
+	 */
+	if (SYS_FIELD_GET(ID_AA64PFR0_EL1, RAS,
+			  read_sanitised_ftr_reg(SYS_ID_AA64PFR0_EL1)) !=
+	    ID_AA64PFR0_EL1_RAS_NI)
 		vcpu->arch.hcr_el2 |= HCR_EL2_TERR;
-	}
 
 	if (cpus_have_final_cap(ARM64_HAS_STAGE2_FWB))
 		vcpu->arch.hcr_el2 |= HCR_EL2_FWB;
-- 
2.25.1



