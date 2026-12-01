Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704A3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JKDpJpQy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L42L3xRK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NA6YzAhhIO0WB2bOlA0a59DT9w430WmZW0ou63rjyuw=; b=JKDpJpQy3YNET8IIrzHhgCYg3Y
	aprUDyETCDaYMzh5k2yz1d2ZO/Zzs9bCUcDNKX6CJmwQqOKU73vLgxkADjqK4XDuzJIXUgWutpIb9
	L6IVLVtMwzpbOB1X3A/pIxFILipm1GINQyiSq0CBTj4Fbg2Tf/oTO4BdM4pjkjFptg7Rm9vYKFyIV
	R2bg+Ri8+K505QHYuHRmkWfs/D30M0Eu5ayk7ElwEXQ7oj9hYvNHsUbC1/Ocd3iXiRCtkFGCXEjc/
	NjZ7NTC9sCJ9niQYTJEY9WBEq02PS/VSMJ+TDujB3QEpN7jEEAsqF9kAV4vsRdIEa9XsaTwjcsHyx
	5oq+yaSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJrW-000000079Ip-298t;
	Tue, 01 Dec 2026 09:09:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJrO-000000079Fx-3dyR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:09:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0348F60600;
	Tue,  1 Dec 2026 09:09:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E51421F00899;
	Tue,  1 Dec 2026 09:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116153;
	bh=NA6YzAhhIO0WB2bOlA0a59DT9w430WmZW0ou63rjyuw=;
	h=From:To:Cc:Subject:Date;
	b=L42L3xRKyBbKaY42TuApMt5tbev2Q48mSF3XmncmigEeUdwjErrznsYQmpHHRKHQV
	 l2JRVu4FjSrRupjMcPxP/x+P5KdDDYPnX1dxVkPC1K+Gd6i+WikYU18pucS37R9AMy
	 M5m0/rTPhYwT4XeDD1D9WEL2/d9xNz0+Olgu+yJKYlry0th86cthyfF96ABRkFq3yo
	 Ekxb0Ujp+VcwwrI6KVW/KsL9Ix/JSo7fOJecahiRTVMrc2p0PteFblRgg0uixU2TKP
	 O0bveOJThOyk4bRkf6oRA0OMhDw75JPocI/3AH8GFR0QiAfAcOc3VtCJymfHbfWn2N
	 94IiSWvlcKqdg==
From: Arnd Bergmann <arnd@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Mark Rutland <mark.rutland@arm.com>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Mark Brown <broonie@kernel.org>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH] arm64: signal: reduce stack usage in rt_sigreturn
Date: Tue,  1 Dec 2026 10:08:58 +0100
Message-ID: <20261201090907.718820-1-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arnd Bergmann <arnd@arndb.de>

The floating point register state is rather large, and clang may end up
putting both the fpsimd and sve version on the same stack, which ends
up larger than most functions:

arch/arm64/kernel/signal.c:1112:1: error: stack frame size (1376) exceeds limit (1280) in '__arm64_sys_rt_sigreturn' [-Werror,-Wframe-larger-than]
 1112 | SYSCALL_DEFINE0(rt_sigreturn)
      | ^

Since only ever one of the two functions is called here, mark them
both noinline to ensure that the stack usage stays as low as possible.
There is no risk of actually overflowing the kernel stack here, but
addressing the warning helps find real bugs elsewhere if we can reduce
the warning limit.

Signed-off-by: Arnd Bergmann <arnd@arndb.de>
---
 arch/arm64/kernel/signal.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
index 80398ac83c3b..38774fcd0033 100644
--- a/arch/arm64/kernel/signal.c
+++ b/arch/arm64/kernel/signal.c
@@ -313,7 +313,7 @@ static int read_fpsimd_context(struct user_fpsimd_state *fpsimd,
 	return err ? -EFAULT : 0;
 }
 
-static int restore_fpsimd_context(struct user_ctxs *user)
+static noinline_for_stack int restore_fpsimd_context(struct user_ctxs *user)
 {
 	struct user_fpsimd_state fpsimd;
 	int err;
@@ -427,7 +427,7 @@ static int preserve_sve_context(struct sve_context __user *ctx)
 	return err ? -EFAULT : 0;
 }
 
-static int restore_sve_fpsimd_context(struct user_ctxs *user)
+static noinline_for_stack int restore_sve_fpsimd_context(struct user_ctxs *user)
 {
 	int err = 0;
 	unsigned int vl, vq;
-- 
2.53.0


