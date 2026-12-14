Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E626606A6BC
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xCBHsWUF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JI2KAhuM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NsSRKS8hUrdYVoP5tfWe8WD2eEXqp4jWYPD79l2b23I=; b=xCBHsWUF1KI2Tz
	MteM7vAGSqQfO6b+EAsZZoVOy29qnLpYThHR3hIj06dfDEXrItcdfP4wxz8h4weimM3UvVjg6i9Ur
	fuVfvoahqf92nvmU0av/SzLmitnPUNIWwaVEPbM3X4u8iSQi+skVbUwW/3iwmZ/YKmLEFifYFGt9c
	gaXYnmz40oF6zdw9CB+HxI8cgeqk8nIUQNEFKf9GZR+rQ1q/WL8Mwuj0/WyDSfyK1fWxUKXzSVJbO
	0LgvQLgAqti7mIDZ8+4ATlQifYKmGNBt+FR88UGyckMGKeNANqrKpklPxr6tBMaXqC/98UJsmCM4p
	wDtfRuqrF5kao3iB8Iow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Vf-00000006SAa-3f0u;
	Mon, 14 Dec 2026 07:30:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Uh-00000006RAE-2Ppi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:29:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 56EF2444F1;
	Mon, 14 Dec 2026 07:29:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0BF61F01568;
	Mon, 14 Dec 2026 07:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233351;
	bh=NsSRKS8hUrdYVoP5tfWe8WD2eEXqp4jWYPD79l2b23I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JI2KAhuMKE+h5zvQhGd3nt0ufG0+vFg5nCIhxz3B/EH5l4kiAXszeD7g+sJljBWPB
	 AZiptUaX9dhIhifDp+2gKMJ/P0Ns7KBAgxSlW2FYdPefJbP3cw5BVA9oayDe4uFGTK
	 oK2QV/Msaiv4AN612e4cxyS2jyexi9W74rK1FXHsjcIv1z4t57h2JCNRnEK3/Rvnlc
	 M72IILW/5VJ9Qu7fGyo6a287MaqvWtINN83F3nZpUI3E0RBOF89AJu5JNUYHh0dHWC
	 XhR2o3JeQYgasvSnQMjAzDDBN9Uly/dnWZ/HI0sJQoHZuZ/c6O/fef1XcFzx5B39Aw
	 eOnEi/Cj6zKkQ==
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
Date: Sun, 13 Dec 2026 23:28:16 -0800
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
Message-ID: <20261214072816.XbWxuiTPT6KIgKqRhNS3Q4mYbDc81yiiaeErsvNEWxU@z>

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


