Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D0D606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LlMwEsSV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DomSlUyr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qMR9urgQwBZIeDCWcPohDU8NknsVjQIgyq7Y+iwhkWA=; b=LlMwEsSVfn/bdP
	WPtzu21MjQM8sWNesGl8g0uc0nRQbx4OwAIqbYgKNxk56RYcubaENnEgEBqvAMuK6dtX2PybNCYN9
	ja0vnIud8e4i4SvmgMYjrUt9oUssMliUB7Ee1avH6uYWBhkt7knNwXpeOH453Txvnlpw8urRRCVcg
	XRfmBmR4zolCUjrbJS9ItASkt0+qSDTVsz7j1mHIiKRS2FH1CBsrhr+OYlKKcanmrSSPbF9cHm0ii
	yv1Y3M8x4iXNNHxecOxCPggrGc0xwFaMEWIuPIiBjZfx7AaBGMnm7qcSjgHhyLuMVjNSWdglGf/2T
	mjMM2xnJ9V2IPDgss3Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0WT-00000006T15-0uKe;
	Mon, 14 Dec 2026 07:31:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Uc-00000006R3G-2jPn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:29:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 680DB44F87;
	Mon, 14 Dec 2026 07:29:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1AC31F01572;
	Mon, 14 Dec 2026 07:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233346;
	bh=qMR9urgQwBZIeDCWcPohDU8NknsVjQIgyq7Y+iwhkWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DomSlUyrXA4uz3SkzWrlm6YX/jahOmx28+aBoz077SoULWDHrvD/PdNUNnDoIXIKK
	 6e+7AQDRcMV7T3YfTNJeKv1YHoLUTetmW37qAvV206XsIV4/9Uot4k1IZwHrBIyMZP
	 m5rT/lVwyokmvDoqwl2MJIS4D5KXUaspnyxw+5RbamzIl7Xl3hh/Lwo0Zitx18JjCr
	 6UI3i3B91Vk2TM9YvHTioeg6BLLW6wqKx+d0zmOsxCmsdqyz4lDK0ifrGZGOccj6Wz
	 hO3f6iVNoBs95dMc1LcMtGoQyDDDfzKze1wNZT+bP3YS/IcV/eUFnR626NXw4JsI6f
	 ixrx+K6AU1JHg==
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
Subject: [PATCH v5 17/22] objtool/klp: Filter arm64 mapping symbols in find_symbol_by_offset()
Date: Sun, 13 Dec 2026 23:28:09 -0800
Message-ID: <0de7606c072df3439d172560510a9fd9a29791bc.1797232818.git.jpoimboe@kernel.org>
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

ARM64 ELF objects contain $d/$x mapping symbols (STT_NOTYPE) at offset 0
in data/text sections.  These aren't "real" symbols so filter them from
find_symbol_by_offset(), consistent with the existing section symbol
filter.

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 tools/objtool/elf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
index 2b8d3ab869017..0eed690cb2b55 100644
--- a/tools/objtool/elf.c
+++ b/tools/objtool/elf.c
@@ -160,7 +160,7 @@ struct symbol *find_symbol_by_offset(struct section *sec, unsigned long offset)
 	struct symbol *sym;
 
 	__sym_for_each(sym, tree, offset, offset) {
-		if (sym->offset == offset && !is_sec_sym(sym))
+		if (sym->offset == offset && !is_sec_sym(sym) && !is_mapping_sym(sym))
 			return sym->alias;
 	}
 
-- 
2.56.1


