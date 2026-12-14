Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1E460A3826
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hi6abX4u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bt/DN5DM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=udO2g5iieN/47pKr/Nl846aC/A+1EJxpCvWGuqHW6wk=; b=Hi6abX4uhh47oe
	kNSLjuuh24ol0DYcLF6G46lSN4gMFz8rrq/WTEXRCm2ZlDsSLtmHdyxmDUPBGUfOVCToA2ekYb6MN
	1TeEgLMxxTsvycKz7/dOptXjqt1OenYC9TjQm/iK4XBgc0BSEDABVLV6NEEdHUJ3PSsx/cNyRQvOt
	+kBvS/4pRCPbFpr0B4Zu3ZOCa/EWsJuplypG502L5oTSw/n0pGIN2RuJX6u18TUTLVG/aa7rDeJCv
	jmu5YGAVa9mXIWDKDui9+TzN1zJYhxVXt1lfAySV53jMIFTtfYcydS0wQkhCsoxRRxQvnfesxh/ZC
	ln/3gy0r4ejPdqhLr4sA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0UX-00000006Qvu-0esP;
	Mon, 14 Dec 2026 07:29:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0UT-00000006Qtg-04Ny
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:28:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C2E13436AF;
	Mon, 14 Dec 2026 07:28:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23FF21F0156B;
	Mon, 14 Dec 2026 07:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233336;
	bh=udO2g5iieN/47pKr/Nl846aC/A+1EJxpCvWGuqHW6wk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bt/DN5DMPtVHxF3d4a0+/2ZapN5ArRSF7sYO9CF8rUXhwTu7mHk9UoIztWzvNj6yD
	 dAFGk9hUOoMhT8Otks4djLehCmATn32JNub9zk5mZe8eVDI3uPbG3BqqfD0VE/ck5v
	 tyJ/PU8pd2SpVsd/8CtC2Jm1b3VCYODvDrxxFnW074eOB+dkW8vn1znELFbrU4wImQ
	 JovDkFIIF3/oSGAJox38oDQGgI8KlQNe7VN1VKZ0hTecXQMc+j85ih7OFKmN0j3DXx
	 82yrI/yhkYmPZ6r0H5JQafGceTWHkAXxGmd9aCI+Ts4O/PkVeTs9h0nzDOtC6Sy6Ai
	 3pIsQALBHi1mQ==
From: Josh Poimboeuf <jpoimboe@kernel.org>
To: x86@kernel.org
Cc: linux-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Song Liu <song@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Miroslav Benes <mbenes@suse.cz>,
	Petr Mladek <pmladek@suse.com>
Subject: [PATCH v5 04/22] arm64: Fix EFI linking with -fdata-sections
Date: Sun, 13 Dec 2026 23:27:56 -0800
Message-ID: <edcc0886152239b174458a34789321e0413940d6.1797232818.git.jpoimboe@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When building with -fdata-sections, the .init.bss section gets split up
into a bunch of .init.bss.<var> sections.  Make sure they get linked
into .init.data.

Acked-by: Song Liu <song@kernel.org>
Reviewed-by: Miroslav Benes <mbenes@suse.cz>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 arch/arm64/kernel/vmlinux.lds.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kernel/vmlinux.lds.S b/arch/arm64/kernel/vmlinux.lds.S
index c95243a8b24ec..402e3d3fd0b4a 100644
--- a/arch/arm64/kernel/vmlinux.lds.S
+++ b/arch/arm64/kernel/vmlinux.lds.S
@@ -289,7 +289,7 @@ SECTIONS
 		INIT_CALLS
 		CON_INITCALL
 		INIT_RAM_FS
-		*(.init.altinstructions .init.bss)	/* from the EFI stub */
+		*(.init.altinstructions .init.bss .init.bss.*)	/* from the EFI stub */
 	}
 	.exit.data : {
 		EXIT_DATA
-- 
2.56.1


