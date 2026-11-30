Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C8D606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AXew7yz6;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=a3KSHvUO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IFuxvpnLMVY3azOS/E/IRBghPiqwBnWeOJIbdBP2Zp8=; b=AXew7yz6FJKIrk
	sXOuRgQq7EvW/BEvWxzyV9zz80KWpwfP2WUm38kXqPZiNlqT0PwLOOVRIgnZdYfqDKtGKXwwCc68J
	zlpEQIUmujM4CM+awu+Gyfi4y6mA9g9IN7SIGj90Apzt2pQRLIBhBEFLs7M0WvgwdI46Q7zpyEIGL
	Rux3tKiBew2fZnvfTHKCuiKyjaDZH926BFr9R6ir0tjHHE/3lokzewyyoDCCrkjtXDtQSPDeXv9ss
	cwMcbIgh1XM3rQmG/RKaUyxEL7+jl/bId+Kfr3ICyny6C1XcGd5Q0H4Wp/CLgPQVJS6bG+q17eAOv
	9CnFSCUOg6Y6VQKJk26w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3jQ-0000000563X-0XIE;
	Mon, 30 Nov 2026 15:55:56 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3jE-000000055zg-1a81
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:55:46 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 65C6D1650;
	Mon, 30 Nov 2026 07:55:40 -0800 (PST)
Received: from login2.euhpc2.arm.com (login2.euhpc2.arm.com [10.58.100.22])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9DCC93F86F;
	Mon, 30 Nov 2026 07:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796054143; bh=ZHD0wKBN2hbtqyZr1UrPPt5EYY5AvFG04EECeikSTYM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=a3KSHvUOwkI7X5NxXfISkP/j0wG1x/HMrNQetCRNnLy2bUUGBqp0NFloEP0y0R7YS
	 U7FvomfZGlpl9y1j7YsuehWsV4DFcTZkyHD+Dyl8Dza0/uRyNYVVkKIgY9lCRvszP+
	 tEScvmxi2K+wfYBi0dFSxuaJr5siFw2IZ3TfOT1I=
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
Subject: [PATCH v3 01/44] efi/runtime-wrappers: Restore IRQ flags before proceeding with prints
Date: Mon, 30 Nov 2026 15:54:23 +0000
Message-Id: <20261130155506.118408-2-vladimir.murzin@arm.com>
X-Mailer: git-send-email 2.24.0
In-Reply-To: <20261130155506.118408-1-vladimir.murzin@arm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075544_451040_C08FF650 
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

Sashiko reported that in case live IRQ flags do not match expected one
after EFI runtime call we proceed with prints before restoring IRQ
flags. That creates window where prints executed with unexpected IRQ
state. Instead, switch the order of operations: first restore IRQ
flags to know good value and only then proceed with prints.

Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
---
 drivers/firmware/efi/runtime-wrappers.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/firmware/efi/runtime-wrappers.c b/drivers/firmware/efi/runtime-wrappers.c
index eea4f32e6474..20d63d028922 100644
--- a/drivers/firmware/efi/runtime-wrappers.c
+++ b/drivers/firmware/efi/runtime-wrappers.c
@@ -165,14 +165,17 @@ void efi_call_virt_check_flags(unsigned long flags, const void *caller)
 
 	cur_flags = efi_call_virt_save_flags();
 
-	mismatch = flags ^ cur_flags;
-	if (!WARN_ON_ONCE(mismatch & ARCH_EFI_IRQ_FLAGS_MASK))
+	mismatch = (flags ^ cur_flags) & ARCH_EFI_IRQ_FLAGS_MASK;
+
+	if (!mismatch)
 		return;
 
+	arch_efi_restore_flags(flags);
+
+	WARN_ON_ONCE(1);
 	add_taint(TAINT_FIRMWARE_WORKAROUND, LOCKDEP_NOW_UNRELIABLE);
 	pr_err_ratelimited(FW_BUG "IRQ flags corrupted (0x%08lx=>0x%08lx) by EFI call from %pS\n",
 			   flags, cur_flags, caller ?: __builtin_return_address(0));
-	arch_efi_restore_flags(flags);
 }
 
 /*
-- 
2.34.1


