Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F86606A338
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DOpzTYul;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlfrbjB5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pBiuxL3IsH0yX1t/nRHIhRqz9aokYM+Jkx8fRVc4oA4=; b=DOpzTYulvlJT/T
	QPkNFn2mvegQZFe6XGmymsXGAt8SBCflKS3sIY07hzv52livELkRVzClTr4U+02hrrs3elwqBluxb
	unmQtlSpCmwWPE0XoIWpu28KmtUzEydGW7MQq3nFbq2IiiePl7SDzW5UbrGN5PoIdPkzaaAJJD6A6
	Np4yOCRU2zAqkIJXzLytThkD1mZZXnC40t8aCVfoXLQFWVn3xFUlajqJMMx6h3EQdjfWS9hrLGJNS
	QPFBbwVb/LKlZrFROaHzBYi5bbOuh4590rA/WeHe/HZ+V0RuX+bJXOl28jVf3diTEeTCMVgtdeDih
	sXCvWsL9LQubDpKXHARQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0V3-00000006RT5-10t9;
	Mon, 14 Dec 2026 07:29:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0UY-00000006Qxe-0JRR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:29:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7B75561CED;
	Mon, 14 Dec 2026 07:29:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EC671F0156E;
	Mon, 14 Dec 2026 07:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233341;
	bh=pBiuxL3IsH0yX1t/nRHIhRqz9aokYM+Jkx8fRVc4oA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LlfrbjB5Bp5SvvH/SHM0h2PqOGx2d5dMl/1bnsUHzkJ42658NQMS46rnIfPDUnBVa
	 xzLeCxLeIa+HImnT5qfPUJUk4P9oJmjwkgR6vU4Qfp9b/pmkuZJVaJUwCSrpgZFHrz
	 y2w7OBDX1V/pxjSH4Q8mNHBKeJxprmNq6zmqrA4JNZqhV0ESPUYjXv1UivZknA7yPj
	 whPKNNQUwHBeGAFA7KOG2Pqms7Yc21y4cbckAJeGo7wG3ynPF0DXoVO74ENZB+7UOB
	 pmN5mr6BCMFL0avaxIsEtKkzjzgZCVjwBi0clcgnE5Di8hBpOmqVI/8GbPzEae4M/i
	 tKea+8buvByXQ==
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
Subject: [PATCH v5 10/22] objtool: Allow setting --mnop without --mcount
Date: Sun, 13 Dec 2026 23:28:02 -0800
Message-ID: <f207d747dab11661afbfbb4821b73ded09e50e7f.1797232818.git.jpoimboe@kernel.org>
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

Instead of returning an error for --mnop without --mcount, just silently
ignore it.  This will help simplify kbuild's handling of objtool args.

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 tools/objtool/builtin-check.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/tools/objtool/builtin-check.c b/tools/objtool/builtin-check.c
index 75b11dc85010e..b89c7dc7983f3 100644
--- a/tools/objtool/builtin-check.c
+++ b/tools/objtool/builtin-check.c
@@ -145,11 +145,6 @@ int cmd_parse_options(int argc, const char **argv, const char * const usage[])
 
 static bool opts_valid(void)
 {
-	if (opts.mnop && !opts.mcount) {
-		ERROR("--mnop requires --mcount");
-		return false;
-	}
-
 	if (opts.noinstr && !opts.link) {
 		ERROR("--noinstr requires --link");
 		return false;
-- 
2.56.1


