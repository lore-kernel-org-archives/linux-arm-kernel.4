Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008B0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EvwBImrp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aq/PNDTF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6sQTrkiYyHcWfa1PUzI98Af3len0YQ1EaIhNKlBHtw8=; b=EvwBImrpnN7tdt
	+Mlq8BtHI1CkcHqXx4GJ4MU1kNE7R8AIvWyXqZIySuzFSbsjvM5EG9bGkz2I+eh5FDnQy7m1RBi4K
	CZMAXnFKfleoFLkrIPJzugvI87Kn8CELy5FzWFsZsMBE2Hf1X4lhkTCKgg3fGYXp67OjI4ejBhUDS
	Coa12sp8j0o5MyqZL4VZcgeaKU/mTo7hfD9JBfl7UYAQMhQjGcg1ocD+rlNk1dzWo0PcFPBCVNZll
	dBCzopSFtqOheqr/VN7DlMzkyDuAZu9HAcWetZJgrlzEWAaehcLOqnyv5P9ET5Q0aPi8EHQgmjquX
	KKtD20UY3iYF1UEuavqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0WX-00000006T94-32L1;
	Mon, 14 Dec 2026 07:31:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Up-00000006RIS-0uEE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:29:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F2C2F45130;
	Mon, 14 Dec 2026 07:29:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5951B1F01564;
	Mon, 14 Dec 2026 07:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233358;
	bh=6sQTrkiYyHcWfa1PUzI98Af3len0YQ1EaIhNKlBHtw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aq/PNDTFBlutVjyUru7GkL4LyJMqARyT3pISuaqIEFksSsMsV5eZgd0KuDJRkX0RJ
	 TCPTVQP47SjnV6Cw/52jvzxbjRAy85vnTTYgddGYtS5yTdpcpAtflD4O9ttjjXSYE+
	 W/4Cqd1XopGb/meFTTjiGLoMp+FExgFrtyb1ZSI0s4UgcgMpEaj5Scakf7+A/kzsC/
	 BYxmFR1HRRTJ8Ag+zyUywsMrP0fasc8uyQTLX96wgKaeL1eCcFKHAlKeBe1CQFCyUf
	 YzBT/U1+GtVPEC2ExL1DwVGoUYKKqdmjqWxBoMmPJ9U1NcUC8OY2gJNV6lDuW7hgYN
	 v70wLEs4bnRpQ==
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
Subject: [PATCH v5 12/22] objtool: Ignore jumps to the end of the function for checksum runs
Date: Sun, 13 Dec 2026 23:28:27 -0800
Message-ID: <13c1a2d39f18c4b6a6e8d57f0487ba282a61eccf.1797232818.git.jpoimboe@kernel.org>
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
Message-ID: <20261214072827.skvWHhqPycML7nORvmWNeUMMOjNz4ttgbqX_MGHzLTY@z>

Sometimes Clang arm64 code jumps to the end of the function for UB.  No
need to make that an error for checksum runs, which are only run
manually by klp-build, and for which caring about UB is out of scope.

Such UBs are still reported for normal validate branch runs (for arches
which do that).

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 tools/objtool/check.c | 38 +++++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/tools/objtool/check.c b/tools/objtool/check.c
index 4ef5bf97d3335..59cf39ced21fe 100644
--- a/tools/objtool/check.c
+++ b/tools/objtool/check.c
@@ -38,6 +38,22 @@ struct disas_context *objtool_disas_ctx;
 
 size_t sym_name_max_len;
 
+static bool validate_branch_enabled(void)
+{
+	return opts.stackval	||
+	       opts.orc		||
+	       opts.uaccess;
+}
+
+static bool alts_needed(void)
+{
+	return validate_branch_enabled()	||
+	       opts.noinstr			||
+	       opts.hack_jump_label		||
+	       opts.disas			||
+	       opts.checksum;
+}
+
 struct instruction *find_insn(struct objtool_file *file,
 			      struct section *sec, unsigned long offset)
 {
@@ -1602,8 +1618,12 @@ static int add_jump_destinations(struct objtool_file *file)
 			/*
 			 * GCOV/KCOV dead code can jump to the end of
 			 * the function/section.
+			 *
+			 * Clang on arm64 also does this sometimes for
+			 * undefined behavior.
 			 */
-			if (file->ignore_unreachables && func &&
+			if ((!validate_branch_enabled() || file->ignore_unreachables) &&
+			    func &&
 			    dest_sec == insn->sec &&
 			    dest_off == func->offset + func->len)
 				continue;
@@ -2593,22 +2613,6 @@ static void mark_holes(struct objtool_file *file)
 	}
 }
 
-static bool validate_branch_enabled(void)
-{
-	return opts.stackval	||
-	       opts.orc		||
-	       opts.uaccess;
-}
-
-static bool alts_needed(void)
-{
-	return validate_branch_enabled()	||
-	       opts.noinstr			||
-	       opts.hack_jump_label		||
-	       opts.disas			||
-	       opts.checksum;
-}
-
 int decode_file(struct objtool_file *file)
 {
 	arch_initial_func_cfi_state(&initial_func_cfi);
-- 
2.56.1


