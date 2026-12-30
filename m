Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAB6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1HhnDoOp;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=NPCjAu8t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:References:
	Content-Type:Content-Transfer-Encoding:Date:Message-ID:In-Reply-To:CC:To:From
	:Subject:Mime-Version:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2kuWFraWNxDAUy32QzNv0Y9JPsaB5AM7SiSbdk1FOXM=; b=1HhnDoOpqG3P6O
	nSWI6OyV6aVsqv0KPRqkil5V2vj6KJjEGHeZkOOmwEH6xq4ttSEn2+6USMeIuhUSdfb0Lt/9T7Lm3
	cG/QnxVubykhb/KJU/cUD+3q0IOT9GCN1RaGxlfAASUMmLT8WoH7ChxgG7plNks9JKSgdMBhhb96z
	KOsxUKiv1FGHSNsll1mprbU0zVyE+WkrHfAEqbxzN9pi+M8pPvem02KNa97GtdE4jcR7fOlL4TVVH
	qby3OnpLU6/r6ivuPWHBrqo3xJHbGqu3+7ey0/dp6SceTTwptFkUSGxi/vTSaN6CaYmNbrhOmMzM1
	QzhA5fRJUmD7zrOkjrgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipVW-00000005Hkc-3HVc;
	Wed, 30 Dec 2026 08:58:06 +0000
Received: from mailout2.samsung.com ([203.254.224.25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipVU-00000005Hjr-384X
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:58:06 +0000
Received: from epcas1p1.samsung.com (unknown [182.195.41.45])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261230085801epoutp0242f8000b0fa1ab6387c36b8062da97fa~1-Fgl3s1_2891928919epoutp02S
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 08:58:01 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261230085801epoutp0242f8000b0fa1ab6387c36b8062da97fa~1-Fgl3s1_2891928919epoutp02S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798621081;
	bh=2kuWFraWNxDAUy32QzNv0Y9JPsaB5AM7SiSbdk1FOXM=;
	h=Subject:Reply-To:From:To:CC:In-Reply-To:Date:References:From;
	b=NPCjAu8tFMoq2c8ta3u25bBUMH3WVLiLTyY+PnOkcTZPn20f+osWZC3qVQ/6R4jyL
	 Qfm5iLWTrRcmS9J8fncRD/CIvu0riaJ3uK8UA2ocVt0h9KKgLHoYAXxaLWAlVmSzzw
	 n88rQDgJo4C2nmnlEBrmB7J/SHfUT7x95sg5Wy6A=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas1p2.samsung.com (KnoxPortal) with ESMTPS id
	20261230085801epcas1p29b6a429a342979f2ffa0f97a9872513f~1-FgEnu8z2999129991epcas1p2H;
	Wed, 30 Dec 2026 08:58:01 +0000 (GMT)
Received: from epcas1p2.samsung.com (unknown [182.195.38.205]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jzkVw5ly9z2SSKX; Wed, 30 Dec
	2026 08:58:00 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Subject: [PATCH RFC 1/3] KVM: arm64: Skip the hVHE replay on CPU_ON and
 CPU_SUSPEND entry
From: =?UTF-8?B?7LCo64+Z7ZiE?= <dhyun.cha@samsung.com>
To: "kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "maz@kernel.org"
	<maz@kernel.org>, "oupton@kernel.org" <oupton@kernel.org>
CC: "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "catalin.marinas@arm.com"
	<catalin.marinas@arm.com>, "will@kernel.org" <will@kernel.org>,
	"mark.rutland@arm.com" <mark.rutland@arm.com>, "fuad.tabba@linux.dev"
	<fuad.tabba@linux.dev>, "joey.gouly@arm.com" <joey.gouly@arm.com>,
	"seiden@linux.ibm.com" <seiden@linux.ibm.com>, "suzuki.poulose@arm.com"
	<suzuki.poulose@arm.com>, "yuzenghui@huawei.com" <yuzenghui@huawei.com>,
	"qperret@google.com" <qperret@google.com>, =?UTF-8?B?7LCo64+Z7ZiE?=
	<dhyun.cha@samsung.com>
X-Priority: 3
X-Content-Kind-Code: NORMAL
In-Reply-To: <20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
X-CPGS-Detection: blocking_info_exchange
X-Drm-Type: N,general
X-Msg-Generator: Mail
X-Msg-Type: PERSONAL
X-Reply-Demand: N
Message-ID: <20261230085800epcms1p29d209a0db5ae2eb7c1df310b6ae5c1aa@epcms1p2>
Date: Wed, 30 Dec 2026 17:58:00 +0900
X-CMS-MailID: 20261230085800epcms1p29d209a0db5ae2eb7c1df310b6ae5c1aa
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 101P
cpgsPolicy: CPGSC10-234,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261230085532epcms1p2dca588f65dfbb082cfc662187a816715
References: <20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
	<CGME20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_005805_122275_49834E21 
X-CRM114-Status: GOOD (  19.68  )
X-Spam-Score: -3.7 (---)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: dhyun.cha@samsung.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Donghyun Cha <dhyun.cha@samsung.com>

On a hVHE system the CPU entry path runs __kvm_init_el2_state() with
HCR_EL2.E2H clear, and ___kvm_hyp_init() then replays it once the E2H bit
has been written, so that the EL2 state is set up twice with the MMU and
the caches off.

The init params already say whether the host runs as hVHE. Use that to set
E2H before the first run and enter a variant of ___kvm_hyp_init() that
skips the replay, so that __kvm_init_el2_state() runs once. This also
avoids probing the CPU for VHE-only support on this path. nVHE keeps the
existing sequence.

Assisted-by: LLM
Signed-off-by: Donghyun Cha <dhyun.cha@samsung.com>
---
 arch/arm64/kvm/hyp/nvhe/hyp-init.S | 42 ++++++++++++++++++++++++++++--
 1 file changed, 40 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-init.S b/arch/arm64/kvm/hyp/nvhe/hyp-init.S
index 49127e03cf93..318598e41f3a 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-init.S
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-init.S
@@ -104,7 +104,7 @@ SYM_CODE_START_LOCAL(___kvm_hyp_init)
 
 	mov	x2, #HCR_EL2_E2H
 	and	x2, x1, x2
-	cbz	x2, 1f
+	cbz	x2, .Lhyp_init_after_replay
 
 	/*
 	 * hVHE: Replay the EL2 setup to account for the E2H bit
@@ -120,7 +120,7 @@ SYM_CODE_START_LOCAL(___kvm_hyp_init)
 	mrs	lr, far_el2
 	mrs	x0, tpidr_el2
 
-1:
+.Lhyp_init_after_replay:
 	ldr	x1, [x0, #NVHE_INIT_TPIDR_EL2]
 	msr	tpidr_el2, x1
 
@@ -170,6 +170,23 @@ alternative_else_nop_endif
 	ret
 SYM_CODE_END(___kvm_hyp_init)
 
+/*
+ * Same as ___kvm_hyp_init, for a CPU whose __kvm_init_el2_state() already ran
+ * with HCR_EL2.E2H set. The hVHE replay is not needed.
+ */
+SYM_CODE_START_LOCAL(___kvm_hyp_init_hvhe_resume)
+	ldr	x1, [x0, #NVHE_INIT_STACK_HYP_VA]
+	mov	sp, x1
+
+	ldr	x1, [x0, #NVHE_INIT_MAIR_EL2]
+	msr	mair_el2, x1
+
+	ldr	x1, [x0, #NVHE_INIT_HCR_EL2]
+	msr_hcr_el2 x1
+
+	b	.Lhyp_init_after_replay
+SYM_CODE_END(___kvm_hyp_init_hvhe_resume)
+
 /*
  * PSCI CPU_ON entry point
  *
@@ -197,6 +214,26 @@ SYM_INNER_LABEL(__kvm_hyp_init_cpu, SYM_L_LOCAL)
 
 	msr	SPsel, #1			// We want to use SP_EL2
 
+	/*
+	 * On a hVHE system E2H must be set before running
+	 * __kvm_init_el2_state(), or the replay in ___kvm_hyp_init() is needed.
+	 * The init params already tell whether this is hVHE, so use them
+	 * instead of probing the CPU.
+	 */
+	ldr	x1, [x28, #NVHE_INIT_HCR_EL2]
+	mov	x0, #HCR_EL2_E2H
+	tst	x1, x0
+	b.eq	.Lhyp_init_cpu_nvhe
+
+	msr_hcr_el2 x0
+	bl	__kvm_init_el2_state
+
+	/* Enable MMU, set vectors and stack. */
+	mov	x0, x28
+	bl	___kvm_hyp_init_hvhe_resume	// Clobbers x0..x2
+	b	.Lhyp_init_cpu_leave
+
+.Lhyp_init_cpu_nvhe:
 	init_el2_hcr	0
 
 	bl	__kvm_init_el2_state
@@ -205,6 +242,7 @@ SYM_INNER_LABEL(__kvm_hyp_init_cpu, SYM_L_LOCAL)
 	mov	x0, x28
 	bl	___kvm_hyp_init			// Clobbers x0..x2
 
+.Lhyp_init_cpu_leave:
 	/* Leave idmap -- using BLR is OK, LR is restored from host context */
 	blr	x29
 
-- 
2.34.1


