Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC5B606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VNs7kRRY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfDYcbTI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mUDJNuoeVVbX9QUs7PGipw9fsOJ6/uuQmqMbWITIKms=; b=VNs7kRRYgYaDoY
	E73YJZhCX2pQypQK81gEjZOu0zkZbRo/49s3xpAzTQeXGvmH4aXyh12VeUIYZzCc4IeHLgYdM2E1O
	Yy5M8keIfzjKGxwAZuW6zKf4cEnYCDXtd0CQzob5ODbgk8gn/Q1Y6OPjYV4uqvkqz+sEss9+PSh5i
	qX0tUusM+bMstNlBV1bQ+h/gl6NZGKzkSrT1icppYVfzPE5p4oFlGgW4md3DhN8w+MdICNMQsNdqn
	H0ttxcCpUOKlvD6Av604VjbQDCM4LidGEL8ZBgTsKEbSf2APkYkc9rKNUzcDb4sq2LrKjfkj4CSld
	iTfosE3C3vGiU0XLErrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Wb-00000006TIV-3GMC;
	Mon, 14 Dec 2026 07:31:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Ut-00000006RL3-1N8w
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:29:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 18DFE4094A;
	Mon, 14 Dec 2026 07:29:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70C131F01564;
	Mon, 14 Dec 2026 07:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233363;
	bh=mUDJNuoeVVbX9QUs7PGipw9fsOJ6/uuQmqMbWITIKms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OfDYcbTIL2I3QDobrhkvAi7dMb2ucesbpxuJnMA/m0dwmUhb+HkMNpyXaevzwPgYv
	 yYQOwwfYkFQqL9wgMd5YKwgdj+4Kbz00seqxFhviFBZ1qmIyQkJ4APWEBhYGDJw99P
	 nMDBvet4JE77bQUpmnoik01EeuAaS4tPPOaJPGMRwMCxHVT83S8CiT2NLY9CBt70ei
	 0btpkCLbuyYywqxai35OfhgiUk1gp8CKCRx69leRmecVAc1nzp7lnf96r4R0siIET7
	 glOJ2IISUjvn0k8NtGHRWx4o1g17BdJTIySJmh29cYN951sUmK8Y02BJqOtGpgThwQ
	 /SWZx1EhJT58A==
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
Subject: [PATCH v5 18/22] objtool/klp: Don't correlate arm64 mapping symbols
Date: Sun, 13 Dec 2026 23:28:33 -0800
Message-ID: <ed576313f93a6eee0d55ff02318f5f08568b0d50.1797232818.git.jpoimboe@kernel.org>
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
Message-ID: <20261214072833.1x8en9gSznoI-89HBzcDZGChBdsspPzNWYkzgy_kv0E@z>

ARM64 ELF files contain mapping symbols ($d, $x, $a, etc.) which mark
transitions between code and data.  There are thousands of them per
object file, all sharing the same few names.

They aren't "real" symbols so there's no need to correlate them.

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 tools/objtool/klp-diff.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 6c15222864a73..54dedc4f34f53 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -547,6 +547,7 @@ static bool dont_correlate(struct symbol *sym)
 	       is_prefix_func(sym) ||
 	       is_uncorrelated_static_local(sym) ||
 	       is_local_label(sym) ||
+	       is_mapping_sym(sym) ||
 	       is_string_sec(sym->sec) ||
 	       is_anonymous_rodata(sym) ||
 	       is_initcall_sym(sym) ||
-- 
2.56.1


