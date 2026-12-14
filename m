Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A050460A3828
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rmWegfr5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fx1nLUiR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NsSRKS8hUrdYVoP5tfWe8WD2eEXqp4jWYPD79l2b23I=; b=rmWegfr52Grz4C
	gh8YKS0srmbNI1Vv236vZGC+VCdHfcB/c1oxwqnvciJsRhav2LoDhsMYwVp8SwcKFmLAdimnSjolt
	Dkg/j5ssSwoOtDtabeMhy0LcJxpqsYMAPFSAq9+QAmr3RGbC9LkqIg3dhY++DdQKAdnxlCwFV6r+3
	34kcezzG9sfdegaP6blzJGkL6Q5zK0Z8i4/lpTnURnsZOwo+hhInxyL1UicbuI/UMn1Xzc6UXTJ4U
	/Isw0S/KgeFVZto2iGlN0EPTf3F79CZ56JMiU0fHSWj9sq/ymPfl28YpXXoILznXT730lGjMZCJdK
	Ceq8NTMxIo9XpEkWWYHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0UW-00000006Quz-28KH;
	Mon, 14 Dec 2026 07:29:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0UR-00000006Qsy-1R8W
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:28:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B112944908;
	Mon, 14 Dec 2026 07:28:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 052AD1F01565;
	Mon, 14 Dec 2026 07:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233334;
	bh=NsSRKS8hUrdYVoP5tfWe8WD2eEXqp4jWYPD79l2b23I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fx1nLUiRAELMlPna/ddNFh7t26fh325gBkqiUWATUBv7q7NNbTmLl3LXepomBO6B6
	 xlOtub/pRRxzZscErAoo5lSaUN1S1vzQtY3lGjopjTSBfTbWlRly07kAwReDbk9StP
	 +vS5IXISn6V4tF2VKwdvDy4D5hM8CS+FIXC+JFqwTV0ODrfBDtEV/ZsHW4uTE6g0Ea
	 eCogMwPQet+UfdVi0J611PGo6SKhL4NiONAE2D0Qzf4/qU2+9MUKFGUBM/HoPFGNK0
	 UT8V+hDy1GHRFRIIxLYw0FoXbTCZxiqLwTPzwtiiwsMNiUxQl0uElqOt3+1pzQQ9UW
	 s3wqkkX+8ecLA==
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
Subject: [PATCH v5 01/22] klp-build: Reject patches to init/*.c
Date: Sun, 13 Dec 2026 23:27:53 -0800
Message-ID: <51f6fbccb28d8123b2691fbf5d4630628a890f0f.1797232818.git.jpoimboe@kernel.org>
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

init/Makefile hard-codes -fno-function-sections and -fno-data-sections,
overriding the klp-build flags needed for patch generation.

Don't allow any changes to those files; being init code they aren't
really patchable anyway.

Acked-by: Song Liu <song@kernel.org>
Acked-by: Miroslav Benes <mbenes@suse.cz>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 scripts/livepatch/klp-build | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/livepatch/klp-build b/scripts/livepatch/klp-build
index 1fd405d43ef43..a303a15c4d2e7 100755
--- a/scripts/livepatch/klp-build
+++ b/scripts/livepatch/klp-build
@@ -378,7 +378,7 @@ check_unsupported_patches() {
 
 		for file in "${files[@]}"; do
 			case "$file" in
-				lib/*|*/vdso/*|*/realmode/rm/*|*.S)
+				lib/*|*/vdso/*|*/realmode/rm/*|init/*|*.S)
 					die "${patch}: unsupported patch to $file"
 					;;
 			esac
-- 
2.56.1


