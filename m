Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34868606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 09:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s7M7AT4A;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SIu1L2uj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TIDgkILbJsuaVGcdwjEj8lmplhMk0pH8FyzeYJ1E8B8=; b=s7M7AT4AFV9oBA
	19oRHidDeLgWocbA5gPIOzPymDGipdky+5DZ6uqR5vObOnTKZ9C3eWVwXIpsf+T+FGkk761nsDziE
	fYsIqDSPydHSTsbA02tilO02UONr/vulTrDi0zIQjAVYX+V7wLtrv8HPy0PwJmB++0vYa3O4HI4Fq
	QbRJ+NntjqPwEuYA/1Els4REyS7Fb9+M/XIWSZW5PwKXjYxn4VE9J79ykJXNzhKj+V92lrX0r5quv
	C0dbdjz2Agpf53VSUYKb3Zlwj7pI7rLFlNoZqyb9xPXusuKJc2GAkhI++Ky1DDbYBtVlvrfAEgG/z
	fJJTcPM+u/gTxPFbPipA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPM0-0000000HJLu-0sKa;
	Fri, 04 Dec 2026 09:13:20 +0000
Received: from out203-205-221-191.mail.qq.com ([203.205.221.191])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPLt-0000000HJJN-08lD
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 09:13:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796375590; bh=TIDgkILbJsuaVGcdwjEj8lmplhMk0pH8FyzeYJ1E8B8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SIu1L2ujXtbvYOEo1MgQwtvww402lr2/cv+Zy14vEptclncIOGa9NN+Xs+JqCQcCv
	 HRWyA3lPPZVg/GMWaxEOOuZL6Yx/YO/PQqM4+DijHNOFV7vltTIE6HTELFB/bVpFdC
	 Xx85Re23iuKkQj4W8Nzb7I7h0V5IJ0IseBbTAjiI=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 3302723C; Fri, 04 Dec 2026 17:12:48 +0800
X-QQ-mid: xmsmtpt1796375580txs049qb5
Message-ID: <tencent_D220D7CF2E1652BC42B9CA0D60E9DD43C908@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3JupEV2jAImDOTNHFKFN4hGptn0BUzLO3Fst+39x61dUOoYy/WfB9
	 y6iPNK3VmlZKdgnsaBUTcoR2OPN/Ud037dK7lefk7fgp4b61a1I531Z7LbeNPfLZfekLgZlxwX2E
	 hlIGOz9iLlvmyv2ulf70/CiZ6SiuZfkStrLBkmj57s1Lf3/KEgS+nwraUtNYPljhLQ1bub2RwJew
	 LoMn/q0sZ9j5FRfxh5obli12tZAMX9VTpPShU119ztSnGdLTCHDb4zynl/cw2ylIxlL1dMjwGJ+L
	 PvagibZiy5UcFaQmXMhOODSmNABYjsBoSLMka0HYXzXaZfwY/48NI07kfVJwzirprtyDYoWiui8E
	 FjckBZumX2BgPskxo+TG95a7K0rY7ctqbruA8tPnaevE6arcBUboy0fsCHn+5FuJnUtoWvCzyCBg
	 5exhD9u41+0VpS7P81vB271aoQwBXgkT51auvfOP5wjBn/NFJOxm1pYHAzsVvearcPSGtuV6sH1N
	 ZgZvnQYL13L7h1h91Yiwjt5vc+ImQ0eid34RY1M86IV5Rxe27eLn24ZGWIw5J0BG8Olumr/LBPTt
	 uxZP+0wuhWg3Av+Fk7IVwUWMlflGP1QypakymvC0LlSJFaPzog5PIS2+hnb6bDW3hn6Dk46B3CZC
	 btWSg+5wjKILBJNKONMgsrAu4tRK9+jI878I7ZDfD1mrNCOf1dEn0uENDKfts0eP+2ok4+gbi/pS
	 WPgx+k1JONHDHkBv53RVImGohdU0WF9uvpYXrEINYfM217Xr7tnMwlxZ9o7Amzp8KUEnhKHn0PhP
	 tvsQhZEO2Dr1Wx5IHHJXZfe8PWgN6sFFnkjrX3ZCEWin6M56Q5MZU1uht+j8KbpFNQF3rYKOhyL+
	 5m9gehDMwqyrmQFqtUhjjIHOjNff2T7Qg2iJwLU4gEuanB0xcj4LfoRdUfQMPlDlB2GuWStDRsUs
	 ZIcTNI/edyQEnRwUaDQEUTC+uI9G3lSiFAIRkpBA1zRzpiF13oSPNkNwJAlN9eWrNVRvmr0y0=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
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
	Cornelia Huck <cohuck@redhat.com>,
	Christoffer Dall <christoffer.dall@linaro.org>,
	Dongjiu Geng <gengdongjiu@huawei.com>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Minhang Zhang <zhangminhang@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] KVM: arm64: Trap RAS error records whenever the host has RAS
Date: Fri,  4 Dec 2026 17:12:24 +0800
X-OQ-MSGID: <20261204091225.775137-2-sesame_h@qq.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204091225.775137-1-sesame_h@qq.com>
References: <20261204091225.775137-1-sesame_h@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_011316_714764_1C7FE20F 
X-CRM114-Status: GOOD (  14.49  )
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


