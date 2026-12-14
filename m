Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978A0606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1jzUDzsj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMlQVYdh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jkGBhtY89B6Wa5t28BHeC+ihA0FXntGdlSUtrLQSf2c=; b=1jzUDzsj2ovamK
	HruVrtkv72dsTPFzUY0EWdi3BljPfiw4HnAzZYyymGI8n8Zpz179wLkoscqSXuH7M0VOxJvni0akY
	2iQTKRTUdj0Szd6tOkxG1rRi1VeExId5bvySELgT565FUlku0rVeIv9YnKySYoHMJFsKUYaz2gSDZ
	UOdsKIa78VQtaO4JMDN+xYNjwfYZGGM+aFIBx0Y9lGfNlVXRO8q82LFkyLLRgDikoCoR9GF8afT31
	i/+613LQW/3LrB4RsAFQUZi1DjtoCXYi/NcUqn9vSw2io5cktw9rzZwBDxI3v7cHOvGyhDFMgPJFQ
	iNFImoDSmYNEDjFwmeeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0WT-00000006T2L-2v69;
	Mon, 14 Dec 2026 07:31:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Ul-00000006REJ-0VTA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:29:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DB08B411DB;
	Mon, 14 Dec 2026 07:29:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E3F31F01567;
	Mon, 14 Dec 2026 07:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233354;
	bh=jkGBhtY89B6Wa5t28BHeC+ihA0FXntGdlSUtrLQSf2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dMlQVYdhpSFbIuWioMN1WJKp51+8RJCcRbZf5l5keCDKMatffESEeNGJwm8vyb6G2
	 T3vYSNOFAVgRFNIxAXLVEDY+nmNAStICMkrrYnG+xvT5P1juuvEwg6b1QIcL2c1DLP
	 jMP8l/aDdDjWLOt5m4vhdljsDPDh+TSsK56uSo/byYeRKtTDZsqVO91Iy+GmCCumfu
	 MlHQwHo2kXmRa8OxQ4m08YjT2GWDNimPSXwdTQMUoqCSvQDSCvzk8TU1hArLoS2RZb
	 vE5nC+a90M/WG3rS1nBD3zIcfKnFkGABvmiXSEpem7VyrmYpNn3QzIDnaY5pj1LQNv
	 4JdsFVhxUSYIw==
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
Subject: [PATCH v5 06/22] arm64: vdso: Discard .discard.* sections
Date: Sun, 13 Dec 2026 23:28:21 -0800
Message-ID: <b7b69645ed227fe198d735801b6ff1c7e31e52ca.1797232818.git.jpoimboe@kernel.org>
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
Message-ID: <20261214072821.SOOq5ZrU3GytV-ZNQNfBPX5NwKmrWWVWKRJ0cSvY7wo@z>

In preparation for enabling objtool on arm64, add .discard.* to the
vDSO's /DISCARD/ section so objtool annotations don't cause orphan
section warnings or leak into the final vDSO binary.

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 arch/arm64/kernel/vdso/vdso.lds.S | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kernel/vdso/vdso.lds.S b/arch/arm64/kernel/vdso/vdso.lds.S
index 6334ca0a76734..343ffb7f90669 100644
--- a/arch/arm64/kernel/vdso/vdso.lds.S
+++ b/arch/arm64/kernel/vdso/vdso.lds.S
@@ -38,6 +38,7 @@ SECTIONS
 	/DISCARD/	: {
 		*(.note.GNU-stack .note.gnu.property)
 		*(.ARM.attributes)
+		*(.discard.*)
 	}
 	.note		: { *(.note.*) }		:text	:note
 
-- 
2.56.1


