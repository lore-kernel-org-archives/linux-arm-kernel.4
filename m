Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52306606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ddTERWbY;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fkwQUVMd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OrW+6vzvR0MI/5pRWv0I6eJbXZSsY+0Qeki7X0ZdAwY=; b=ddTERWbYOeAbHdmVw2EyPxUMog
	aj+IEjD7pVUAUHtXdm9R2caivUAT/X9KhJt1AuofHMAPJjCTmFCT5o07JDUrSTG1ZF/74zqbTBeIA
	cPkXyjA5NwtxWy//9rZiNKOv8qGz1RW7w1ePxvvDLa03J66h5wkiB2juobjpAG1x5aQVtlWhcejds
	Y7p/pUtlN3ejnmoqqYSD2gin4F52VQBQTXyUoAg0lbxvpXoOm2Gix5n5UMvEvAv7g8g2jttnDv9mG
	C3QtLTMzYJnZOrCSdqaPyr+EmZ1YD2oPK3PcXPSMq/j+qEuVGpYocPJQet9vL8SjtwPa+HyRfrI6y
	uzw238rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTNL-00000009Bd6-2AEe;
	Tue, 01 Dec 2026 19:18:51 +0000
Received: from mail-qk1-x764.google.com ([2607:f8b0:4864:20::764])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTNI-00000009Bck-42ZI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 19:18:50 +0000
Received: by mail-qk1-x764.google.com with SMTP id af79cd13be357-93f2f2edb19so999973785a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 11:18:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152727; x=1796757527;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OrW+6vzvR0MI/5pRWv0I6eJbXZSsY+0Qeki7X0ZdAwY=;
        b=zbL9K1llMUbve2DVpcY7lxs56c7B8+epxGevUJJrO77dwsuylH4hDv09RsroRaq4OA
         XrodRT5CkNb0qupMg0jjOzJ/48QW7axGYT++s9mRcUgtT/J9S9v9bVajMDp6ejH7AULi
         Uk6KyX6ARKPgcPMuJpOa7hnguvMnJ4HsjRPqCzmx8mi4twgLyB0CRNWs1dLLD/qXP469
         NYkSzmUIuyzczzEwFEwXNrbic/uqPpHj2gq7OWoD4FSE2y1nf/sNo1cqmeKV4X4C9yZT
         NsHqcyIzQXEUPmnKtynkHjHQS2uWNj5vU095vaAf4zqiToU7qMpz7eU0xBygSuZh3iWg
         GwDw==
X-Gm-Message-State: APuU4Z953rNQo1UR5TEfMtzpC00ffCCvNk6PgB3A22t6BqlLHd+Q2NQN
	dSOJ29V6cDmG2IeFPNokWJnut+ytjucF4e9DAdUSsd2XGVRo9JShWFLHcIUCxb4QwQlOwBhEjkn
	hhLvfKwlq7T5hp5MMk+hb80ve++rislT48aVtYqTyksFTvm9HYO+Rn3e4xk0/Dg4OuU/a1vc6M1
	TYv8yqgVF0dJ2OTBJPg/G+fPE2DFGY9VAtTlRXmvxD/zUtBI+udtulsVYeASdLbpf/tgF+baaN2
	tlJnkTdS6/zs+Wz4CEv/gbvIRsXxzJbbjE=
X-Gm-Gg: AZFdTZe0bSZC8onZ7l7Twy6FH9clbD0RzAB0d4iar1SU6fvvK1CVYXkX9PTo/5Wwyv3
	tI99tvBDRXgbdjnWYQlJo538IEHy2lEoeUhCJKkdIt8ghr6MmtLSI4YXiAOVarcHc3Qm8PHS3Mx
	voKiitEBSi228EkysAl/zbyIoDVxSlWShwtJoMZZlL0OYsmgV0LVxVBFF8ROA1M+1CVrDluCk+t
	xZCcnfnQ+T/Xi1lu3sJhwYVAV7qMDM8A+h1KcQS1WTPGyDYULoIdI7yZDmJsh9NQfhYLBIccVSS
	FViYtPy2bgTDd2NRuN2WxNFd4ALPNNv2qbypNQ6nnC1GNroSRcasqsRWHIrWhbIHqbFhMpOCKms
	XriN7D3ZYDW5yaLtraEkJ8qvLLMufjWjS5tItjdsSd9lz255zt4mZbhiIh0AZVU9Do0PMU1LD0j
	46lyabQpJb6BqriAorqtqmxX2EUalS3y/XLzNoxVIn6+o=
X-Received: by 2002:a05:620a:8005:b0:949:3066:5569 with SMTP id af79cd13be357-949bab2f113mr7270488585a.46.1796152727531;
        Tue, 01 Dec 2026 11:18:47 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb22480asm320677885a.5.2026.12.01.11.18.47
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 11:18:47 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so432993985a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 11:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796152727; x=1796757527; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OrW+6vzvR0MI/5pRWv0I6eJbXZSsY+0Qeki7X0ZdAwY=;
        b=fkwQUVMdbCVM+jXhr86EXs2/hGlJBtSlkembpZD90MQu4kR0t9IFRdo+QZqmeLfYNs
         lmB4eu2HA6HjTj3f7FmMlISVVCWjACUycuIxLpYm9wfeTao8d7HvVOzE6X6ZntjjUjO1
         5026h6WY8j/ucMvKpgLq07d46cxNmu9PLSMW0=
X-Received: by 2002:a05:620a:29c8:b0:949:7270:b95 with SMTP id af79cd13be357-949baa0b256mr6766387685a.32.1796152726685;
        Tue, 01 Dec 2026 11:18:46 -0800 (PST)
X-Received: by 2002:a05:620a:29c8:b0:949:7270:b95 with SMTP id af79cd13be357-949baa0b256mr6766383085a.32.1796152726047;
        Tue, 01 Dec 2026 11:18:46 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm2889857085a.36.2026.12.01.11.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:18:45 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-arm-kernel@lists.infradead.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	Farhad Hussain <farhad.hussain@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] ARM: use a register-indirect load for TEXT_OFFSET in head.S
Date: Tue,  1 Dec 2026 11:18:41 -0800
Message-Id: <20261201191842.4115983-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_111849_034192_78DACAB1 
X-CRM114-Status: GOOD (  14.37  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Farhad Hussain <farhad.hussain@broadcom.com>

add/sub with #TEXT_OFFSET requires TEXT_OFFSET to fit ARM's 8-bit
rotated immediate encoding. Platforms that need to run the kernel
from a start address above the default (e.g. to avoid colliding with
a firmware-reserved low-memory region) can end up with a TEXT_OFFSET
that no longer fits, breaking the build. Load it into a register with
ldr =TEXT_OFFSET instead, which works unconditionally and has no
effect on normal configurations where the immediate already fit.

Signed-off-by: Farhad Hussain <farhad.hussain@broadcom.com>
[florian: commit message, forward porting]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 arch/arm/boot/compressed/head.S | 3 ++-
 arch/arm/kernel/head.S          | 6 ++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/compressed/head.S b/arch/arm/boot/compressed/head.S
index 9f406e9c0ea6..8b54af9b5140 100644
--- a/arch/arm/boot/compressed/head.S
+++ b/arch/arm/boot/compressed/head.S
@@ -309,7 +309,8 @@ not_angel:
 1:
 #endif /* CONFIG_USE_OF */
 		/* Determine final kernel image address. */
-		add	r4, r0, #TEXT_OFFSET
+		ldr	r3, =TEXT_OFFSET
+		add	r4, r0, r3
 #else
 		ldr	r4, =zreladdr
 #endif
diff --git a/arch/arm/kernel/head.S b/arch/arm/kernel/head.S
index a22403a629ef..71c15c1f9b52 100644
--- a/arch/arm/kernel/head.S
+++ b/arch/arm/kernel/head.S
@@ -65,7 +65,8 @@ kernel_sec_end:
 	.popsection
 
 	.macro	pgtbl, rd, phys
-	add	\rd, \phys, #TEXT_OFFSET
+	ldr	r3, =TEXT_OFFSET
+	add	\rd, \phys, r3
 	sub	\rd, \rd, #PG_DIR_SIZE
 	.endm
 
@@ -120,7 +121,8 @@ ENTRY(stext)
 
 #ifndef CONFIG_XIP_KERNEL
 	adr_l	r8, _text			@ __pa(_text)
-	sub	r8, r8, #TEXT_OFFSET		@ PHYS_OFFSET
+	ldr	r3, =TEXT_OFFSET
+	sub	r8, r8, r3			@ PHYS_OFFSET
 #else
 	ldr	r8, =PLAT_PHYS_OFFSET		@ always constant in this case
 #endif
-- 
2.34.1


