Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B094606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=28Dn4NuZ;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Mjy7WhYn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:References:
	Content-Type:Content-Transfer-Encoding:Date:Message-ID:In-Reply-To:CC:To:From
	:Subject:Mime-Version:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c3uy6E1SslCgBSaM4Fr6HM9VS3TRrvBpb35GuiGWcZY=; b=28Dn4NuZpBLtlC
	9dmhB4uKVxxOhDmpNlL7VdacvSv06cDlyxy9LXM/IqL/T3svUHUSoKX2xbk66R4qEMU8dKuy1Cpoj
	FOf9eIc0EPytlXz0ZAsmoftYaxDAfpfyZ/YxNVUtxFRg/2GtILTfJi2ulzMmiyqm0dJDLfUBnxXoO
	41PeZej6Ao6p3/kMPDLHIETewCTU9vV7t13am0EN5BdpAV5FkxHhSEOju2nFIYibSDaLH+N9MYD93
	lV58Cl1ma2RoRjRXf8gc/BHN6SQ2SR+Ymdl1xG2B25c5MXhT1dGzpcWTLOodxsoqsMfr0SebTLeD6
	hVl5S4KOebs+2kJ8Wqxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipWm-00000005Hru-0w5x;
	Wed, 30 Dec 2026 08:59:24 +0000
Received: from mailout2.samsung.com ([203.254.224.25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipWj-00000005HrX-2X1X
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:59:23 +0000
Received: from epcas1p4.samsung.com (unknown [182.195.41.48])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261230085917epoutp02a0c705384aaa866c1a4d14f32fe8c7c9~1-GmuriKu3065930659epoutp02w
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 08:59:17 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261230085917epoutp02a0c705384aaa866c1a4d14f32fe8c7c9~1-GmuriKu3065930659epoutp02w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798621157;
	bh=c3uy6E1SslCgBSaM4Fr6HM9VS3TRrvBpb35GuiGWcZY=;
	h=Subject:Reply-To:From:To:CC:In-Reply-To:Date:References:From;
	b=Mjy7WhYnwb4lffkoSAt/x9DFYQVyXGdE/4pVdkpuWvNnKVt2cU+rXIUUdy8JZ1Hqq
	 6zGsS+34nFabdg4y8Prbdi2XjnDaydvSD/3gKLYbzIxpWLO9C9oSFZg0fT/tbG5Tb8
	 NHq9EylQ6xN64pLZz0EFWLAE3Y4RlWgcyhXxM1hE=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas1p1.samsung.com (KnoxPortal) with ESMTPS id
	20261230085916epcas1p185a23ed29e51273c6c1248cb844eda71~1-GmAcXJR3079030790epcas1p1Y;
	Wed, 30 Dec 2026 08:59:16 +0000 (GMT)
Received: from epcas1p1.samsung.com (unknown [182.195.38.212]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jzkXM6ZBSz6B9mB; Wed, 30 Dec
	2026 08:59:15 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Subject: [PATCH RFC 2/3] KVM: arm64: Run __kvm_init_el2_state() with the MMU
 on on hVHE CPU entry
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
Message-ID: <20261230085915epcms1p2981f5054c7c5cae4fdde1ee0947860e3@epcms1p2>
Date: Wed, 30 Dec 2026 17:59:15 +0900
X-CMS-MailID: 20261230085915epcms1p2981f5054c7c5cae4fdde1ee0947860e3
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
X-CRM114-CacheID: sfid-20261230_005921_989076_61FA17D9 
X-CRM114-Status: GOOD (  19.15  )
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

The CPU_ON and CPU_SUSPEND entry path runs __kvm_init_el2_state() with the
MMU and the caches off, one instruction at a time from DRAM. It does not
need that, so enable the MMU first with ___kvm_hyp_init_hvhe_resume() and
run it from the hyp mapping through __kvm_init_el2_state_late().

init_el2_state resets VTTBR_EL2, which ___kvm_hyp_init_hvhe_resume() has
already set from the init params, so keep it in a register across the call
and write it back. SCTLR_EL2 is left out of the late variant since
__init_el2_sctlr would turn the MMU back off.

Assisted-by: LLM
Signed-off-by: Donghyun Cha <dhyun.cha@samsung.com>
---
 arch/arm64/include/asm/el2_setup.h |  8 ++++++++
 arch/arm64/kvm/hyp/nvhe/hyp-init.S | 26 +++++++++++++++++++++++++-
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/el2_setup.h b/arch/arm64/include/asm/el2_setup.h
index 12a500181291..4b419edd606e 100644
--- a/arch/arm64/include/asm/el2_setup.h
+++ b/arch/arm64/include/asm/el2_setup.h
@@ -464,6 +464,14 @@
  */
 .macro init_el2_state
 	__init_el2_sctlr
+	__init_el2_state_no_sctlr
+.endm
+
+/*
+ * Same as init_el2_state, but leaves SCTLR_EL2 alone for callers that run with
+ * the MMU on.
+ */
+.macro __init_el2_state_no_sctlr
 	__init_el2_hcrx
 	__init_el2_timers
 	__init_el2_debug
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-init.S b/arch/arm64/kvm/hyp/nvhe/hyp-init.S
index 318598e41f3a..d7c3245b57ce 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-init.S
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-init.S
@@ -226,11 +226,24 @@ SYM_INNER_LABEL(__kvm_hyp_init_cpu, SYM_L_LOCAL)
 	b.eq	.Lhyp_init_cpu_nvhe
 
 	msr_hcr_el2 x0
-	bl	__kvm_init_el2_state
+
+	/*
+	 * Run __kvm_init_el2_state() with the MMU and the caches on. It
+	 * overwrites VTTBR_EL2, which ___kvm_hyp_init_hvhe_resume() sets from
+	 * the init params, so keep the value in x24 (free on this path) and
+	 * write it back afterwards.
+	 */
+	ldr	x24, [x28, #NVHE_INIT_VTTBR]
 
 	/* Enable MMU, set vectors and stack. */
 	mov	x0, x28
 	bl	___kvm_hyp_init_hvhe_resume	// Clobbers x0..x2
+
+	/* The init code reads hyp data, so run it from the hyp mapping. */
+	ldr	x1, =__kvm_init_el2_state_late
+	blr	x1				// Clobbers x0..x2
+
+	msr	vttbr_el2, x24
 	b	.Lhyp_init_cpu_leave
 
 .Lhyp_init_cpu_nvhe:
@@ -336,3 +349,14 @@ alternative_else_nop_endif
 SYM_FUNC_END(__pkvm_init_switch_pgd)
 
 	.popsection
+
+/*
+ * Same as __kvm_init_el2_state(), for callers that run with the MMU on from
+ * the hyp mapping. SCTLR_EL2 is left alone, as __init_el2_sctlr writes
+ * INIT_SCTLR_EL2_MMU_OFF.
+ */
+SYM_FUNC_START_LOCAL(__kvm_init_el2_state_late)
+	__init_el2_state_no_sctlr		// Clobbers x0..x2
+	finalise_el2_state
+	ret
+SYM_FUNC_END(__kvm_init_el2_state_late)
-- 
2.34.1


