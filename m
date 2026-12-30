Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4773606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DpXPg3zX;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=iREWyh7w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:References:
	Content-Type:Content-Transfer-Encoding:Date:Message-ID:In-Reply-To:CC:To:From
	:Subject:Mime-Version:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x3XfGeZg5yuFqY0yfLhQRDVBwvXwVuEpUJpohDCc0ZI=; b=DpXPg3zXmtVgtV
	UVV43Z04XSdcrmYHZ9Q+A7ATWz/Db4MduAS2CGZ5zyNxD86p0hVcpwxpyR041fnmOtbreqsqP6Y0z
	+x9c6MuH6awJHBWOTvT9YwXRfhQl77RGyL/mJf2rlGS8nhzZZWX5eVMIR6oTFducGqgUFaHaPgoZq
	JrEZWOzCHLSBKyp71tJwDp5iw5yLvpQg6ELfvmSsraHwyoH1HcYhjKamQ9Ik7sEg3mmGgntyO5rqU
	2PTaIQ19xymLnOJY0MOTsc+5pt584rQGvaciwN29+hQl4YU8peBqOblzbLzTfpcHYD1rrUOf/uUGd
	sBZMIcObtFSqu8jiy4cQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipXf-00000005HyM-1ehm;
	Wed, 30 Dec 2026 09:00:19 +0000
Received: from mailout4.samsung.com ([203.254.224.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipXb-00000005Hxn-3zZS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:00:18 +0000
Received: from epcas1p1.samsung.com (unknown [182.195.41.45])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261230090011epoutp0475240d65d8297559110d40ce8af51e67~1-HZHjgVc0833108331epoutp04W
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 09:00:11 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261230090011epoutp0475240d65d8297559110d40ce8af51e67~1-HZHjgVc0833108331epoutp04W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798621211;
	bh=x3XfGeZg5yuFqY0yfLhQRDVBwvXwVuEpUJpohDCc0ZI=;
	h=Subject:Reply-To:From:To:CC:In-Reply-To:Date:References:From;
	b=iREWyh7wq0DYvhXy9nNFfetLjt3uhLPCRvlBnjNBTHVx1GRY5K9YiH8qrgsNXLHp0
	 lrDHaPo/L93aA79HQTmx6LR9bmUZ9k7oWVxTI8l8Wu+FqdD1rCaWLosey2mzX7KwZQ
	 T/hjS6ndQG1iwmJp7e3GgqafaJShmd1D8NCj2y1U=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas1p1.samsung.com (KnoxPortal) with ESMTPS id
	20261230090010epcas1p1336890dc5418b2134230b30c1a766571~1-HYMw04Z2137421374epcas1p1I;
	Wed, 30 Dec 2026 09:00:10 +0000 (GMT)
Received: from epcas1p2.samsung.com (unknown [182.195.38.207]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jzkYP5jlCz3hhTH; Wed, 30 Dec
	2026 09:00:09 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Subject: [PATCH RFC 3/3] KVM: arm64: Enable the EL2 I-cache early on CPU
 entry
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
Message-ID: <20261230090009epcms1p5a14f25fcebfeee773979b116a2d14e9b@epcms1p5>
Date: Wed, 30 Dec 2026 18:00:09 +0900
X-CMS-MailID: 20261230090009epcms1p5a14f25fcebfeee773979b116a2d14e9b
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 101P
cpgsPolicy: CPGSC10-234,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261230085532epcms1p2dca588f65dfbb082cfc662187a816715
References: <20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
	<CGME20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p5>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_010016_331592_48539422 
X-CRM114-Status: GOOD (  19.44  )
X-Spam-Score: -5.3 (-----)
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

CPU_ON and CPU_SUSPEND enter EL2 with the MMU off, and the I-cache stays
disabled until ___kvm_hyp_init() turns it on together with the MMU. The
I-cache does not depend on the MMU, so enable it as soon as the CPU has
been checked to be at EL2.

On the hVHE path nothing rewrites SCTLR_EL2 before the MMU is enabled, so
the I-cache stays on. On nVHE, init_el2_state still resets SCTLR_EL2 and
turns it off again.

Assisted-by: LLM
Signed-off-by: Donghyun Cha <dhyun.cha@samsung.com>
---
 arch/arm64/kvm/hyp/nvhe/hyp-init.S | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-init.S b/arch/arm64/kvm/hyp/nvhe/hyp-init.S
index d7c3245b57ce..0ab97ec9b0dc 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-init.S
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-init.S
@@ -214,6 +214,15 @@ SYM_INNER_LABEL(__kvm_hyp_init_cpu, SYM_L_LOCAL)
 
 	msr	SPsel, #1			// We want to use SP_EL2
 
+	/*
+	 * The I-cache does not need the MMU, so turn it on for the rest of the
+	 * MMU-off part of this path.
+	 */
+	mrs	x0, sctlr_el2
+	orr	x0, x0, #SCTLR_ELx_I
+	msr	sctlr_el2, x0
+	isb
+
 	/*
 	 * On a hVHE system E2H must be set before running
 	 * __kvm_init_el2_state(), or the replay in ___kvm_hyp_init() is needed.
-- 
2.34.1


