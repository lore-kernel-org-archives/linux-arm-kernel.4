Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65218606A331
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 15:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CeB8bxDD;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pHyjMYXJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ESz4B4mLLJsl9MG48W9b0rYLwkJpJeItyOp1B3uEGuY=; b=CeB8bxDD1tI3NW
	gM4ocx43egjKi9vyOmA/zdG0nMCZDv7axuib2aTlrxm4dfDc0jFEJVOyhlufIYsEOn0J2NSjaddCK
	CBSlUnuTQOeE8rCPrlghc5Uh10C+MTAY1yZs+wD1aYKGKUtCD2oPMyXoacMmtFdseoM9270DK7m7L
	LLqocRDfYAWapioz1vg8ZxfaLXamxJ0XqYH/496/tOxlrsTtHvW8/HAuqQJ8m5dSZMWHGjqdqIjE0
	8jxFHwi+qd5ym/sDV8RI+aEoXgBmFTnKeNdwprQxTqUuNtGps/0YgHtG6Zf05sG92qA1CHOKouNGR
	B1JRR6zprP2Qvupjczaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3l1-000000057U9-1VUl;
	Mon, 30 Nov 2026 15:57:35 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3kI-000000056i8-2ppW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:56:52 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 747891650;
	Mon, 30 Nov 2026 07:56:47 -0800 (PST)
Received: from login2.euhpc2.arm.com (login2.euhpc2.arm.com [10.58.100.22])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9A21C3F86F;
	Mon, 30 Nov 2026 07:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796054210; bh=weKkTFVgKbIs/LQwnkiFvsbvVCpsDu4V357ue6Ib/K8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pHyjMYXJGelUQ0wmt5PTu/JbknR+jILaGLlKg1ZjCPVRbmYRewKHuQZAjr0WasSwa
	 UkqZd84HUPlzZZ9lD2KuMyZhCjH7McF7Qk4mQ8FHk9S4NTMQaVxAb/fP78V6QzHTSE
	 xWS08DBw8iXPyEWATFaa5IFcVXLyeXh3r+ReBGo8=
From: Vladimir Murzin <vladimir.murzin@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	lpieralisi@kernel.org,
	ruanjinjie@huawei.com,
	liaochang1@huawei.com,
	ashok.raj@oss.qualcomm.com,
	maz@kernel.org,
	kas@kernel.org
Subject: [PATCH v3 34/44] KVM: arm64: Propagate ALLINT masking on exception injection
Date: Mon, 30 Nov 2026 15:54:56 +0000
Message-Id: <20261130155506.118408-35-vladimir.murzin@arm.com>
X-Mailer: git-send-email 2.24.0
In-Reply-To: <20261130155506.118408-1-vladimir.murzin@arm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075650_775598_5B970942 
X-CRM114-Status: UNSURE (   9.98  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marc Zyngier <maz@kernel.org>

Hardware with FEAT_NMI implemented always sets PSTATE.ALLINT to
the inverse of SCTLR_ELx.SPINTMASK on taking the exception
regardless of the value of SCTLR_ELx.NMI. Reflect hardware
behavior when injecting an exception.

Signed-off-by: Marc Zyngier <maz@kernel.org>
[vm] add nVHE side, add commit message
Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
---
 arch/arm64/kvm/hyp/exception.c     | 5 +++++
 arch/arm64/kvm/hyp/nvhe/hyp-main.c | 3 +++
 2 files changed, 8 insertions(+)

diff --git a/arch/arm64/kvm/hyp/exception.c b/arch/arm64/kvm/hyp/exception.c
index 7521bddf73e4..4cb278bb12ac 100644
--- a/arch/arm64/kvm/hyp/exception.c
+++ b/arch/arm64/kvm/hyp/exception.c
@@ -138,6 +138,11 @@ static void enter_exception64(struct kvm_vcpu *vcpu, unsigned long target_mode,
 	if (sctlr & SCTLR_ELx_DSSBS)
 		new |= PSR_SSBS_BIT;
 
+	// PSTATE.ALLINT is set to the inverse value of SCTLR_ELx.SPINTMASK
+	// See ARM DDI 0487M.a.a, R_WTXBY
+	if (system_supports_nmi() && !(sctlr & SCTLR_EL1_SPINTMASK))
+		new |= PSR_ALLINT_BIT;
+
 	// PSTATE.BTYPE is set to zero upon any exception to AArch64
 	// See ARM DDI 0487E.a, pages D1-2293 to D1-2294.
 
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 0c023ee0cf42..5fde28bffef5 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -1726,6 +1726,9 @@ void inject_host_exception(u64 esr)
 	if (system_supports_mte())
 		spsr_el2 |= PSR_TCO_BIT;
 
+	if (system_supports_nmi() && !(sctlr & SCTLR_EL1_SPINTMASK))
+		spsr_el2 |= PSR_ALLINT_BIT;
+
 	if (esr_fsc_is_translation_fault(esr))
 		write_sysreg_el1(read_sysreg_el2(SYS_FAR), SYS_FAR);
 
-- 
2.34.1


