Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC06D606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QrC1wn/o;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoyXFPc+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qMR9urgQwBZIeDCWcPohDU8NknsVjQIgyq7Y+iwhkWA=; b=QrC1wn/oLPfy3b
	6H2/9VpiuaKIRvtBpGAHbxFRIxJ7YCmJbg/CSfVu1P0GemkSG+z1hVr6vWQogHJRxCXys8SsmlMZo
	4nI8UpRgemsrmIJ3voV6kly7p6V13BU+VydFdrFj1BMRNZYkc0KumrpjcL5w9c6iVFJ0AKg/Y/DAW
	XHvg3pOfpw04CtC1hHDiuVWLDsYwZ6h+CTNh+CR5MM3hZTMA8sGnMiDeA4Wc09GK+luILMaiG0vPx
	nmsULz0D5KomeKWtjL4lEb7fvgsQhhqvpUyOS1V8kOuo0ayxopkePTv6FY8CfkNmrfRXS6MAgMa8n
	nIDcjEsSjawfA560XUKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Wb-00000006THg-1IjT;
	Mon, 14 Dec 2026 07:31:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Ut-00000006RKu-0bso
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:29:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93C8461D0D;
	Mon, 14 Dec 2026 07:29:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69071F01566;
	Mon, 14 Dec 2026 07:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233362;
	bh=qMR9urgQwBZIeDCWcPohDU8NknsVjQIgyq7Y+iwhkWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZoyXFPc+g8GBHmR0AqEwMc4lgpyzTcboSiJ+jQZDqW3d+thiEvdm6in0HW6ndyTE0
	 t5bIZDJgEbwuXChhVJWcPziqLoola/sEtGHIBPL8y0Yi4XbBQjijjnho5mZO+U8Ge8
	 XaB2zQ1qQ6JB9PsjZYfTyBiw8InP0uZWceFkQOi4iimEEtOLNzUDNNPFwStJlM4VAN
	 cNAv1kDYxAwzBPDhGyUZLybQB7wjyASESx5i6dwt1Rp/2eKpW2gZNErZROshm54CVm
	 Hfwys6N7iwJlf2dAXE6mQ1KeLNitgBPmwwd15jnj0wO4o2sN9KWyJzY1yc2bHScMP8
	 pYLd3BetNIg2w==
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
Date: Sun, 13 Dec 2026 23:28:32 -0800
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
Message-ID: <20261214072832.cRkL2SFVKg-GjU1jF4UOpBL9vxD_68Adv6KJHUkA_cU@z>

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


