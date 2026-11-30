Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEB0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 23:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pwj8Ctgs;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lI84z5CI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GM/fpkwKFWY6iEtr1j6zpv//GMpP6a+L0/52JNo64K8=; b=pwj8Ctgsz0I75lwKPnJ5uXN6A+
	5ju5u6O7wyRb8Mk+gnHBC7RtO21UzadtC587kiz77Q+04HP9fY2h0GYkCW3X0woILIQjATmv9LKZ3
	5IBXX75kVoEXTfAJTAn77H4W1GV4ANKFFw3DnZWkQBs1fuD/A2+2c7NZvOJLd1h/QQser8F+oBYvX
	fdwamL0Ctwfy+fynzWVoCCeBSRp1DFBK65RrhQMxX1GA2BtlLFXmgzsS66Tv10m3hxnMdMiuWvc0D
	1dVy7/isIEvwPcJXqiQn9SRZ+C+vMb9259Rc4l7KGxOwqlfUAUwaNtym5JZbBfPFVN0DkIZo+E5K7
	6VHb6CpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAk4-000000062y9-3wnY;
	Mon, 30 Nov 2026 23:25:04 +0000
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAk1-000000062xO-1sr8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 23:25:02 +0000
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-341eff9e381so16123689eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 15:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796081100; x=1796685900; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GM/fpkwKFWY6iEtr1j6zpv//GMpP6a+L0/52JNo64K8=;
        b=lI84z5CIpMEZnq6IMn9u5FwzpFKm5gkzjRR3LVVR0RwRdCfKTibLsdUY3lVWIH5pJU
         rKQaVOpYPPiKKUSwcYYT5zgrA1l/2vaIypoaNCqZFy3D4gU85GeLIR939xh+JFtg5Kt/
         /Vu2lXlYDmf2G3bxDr4TkVog4U7l+IngQvl3JMRxlmobvQYxtqqukYWd7XFBM9SWl1W+
         rR5ThBExCTu4TOv3uYJvlM8xklO851BuKBETU28QSXfKCZVuIDHTTPCk/bjbl0L9QNIX
         YdjvnlxWxGt4NUrZ6Ys0jhNFeUU1dxvU6BN1ZGgGmWEMwzFSMhlh0iPOuNKe3N0m+osd
         M2ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796081100; x=1796685900;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GM/fpkwKFWY6iEtr1j6zpv//GMpP6a+L0/52JNo64K8=;
        b=s70mYV+i4AUqqvmmR+3yNg8oCrT1kXgztn6O/VuGZz1xdyA60SKRi8B0Ed7pP/1Aen
         9X7fzU6KQYjWCkQ+4jb7/iWpOtF6u1zpV5KY2Na95UtA+1Ii4oCrdYV29qIskMeNCXn5
         nSQ1yzH7L3xENiNQXBSOQvuuSGZdDOxgihmcFuk6PZTWG01Z9wmseUIOE5gSC46hlPep
         FVXlTqF3eamrFFpvdG69vegnLSM4uBqHmncig/pBbbFscs1bc4PN6eMAbv6+Gu3xjmMb
         B3Ko328SV+9WgIIuRI2n0Hrr9xH8WLEirD1qK4sEp4wJJZJ9ojqfmN7CuF5vCWtOLh7+
         GOlg==
X-Forwarded-Encrypted: i=1; AL+hErEzS6dm0gd2puoW3FIsVZY64nO5JwXVxQoDIkc/4Ez4ndAdiPtjiMhbLBZHTyiYYidKFClo39uvHYvQkOGOYQZR@lists.infradead.org
X-Gm-Message-State: APuU4Z8J+0l0MV9xXBuxBYL8HA3KQXx7XnzqOKR/XN3JbKOgzcn8icz7
	A6FDasEBw3UYwUgxr2vqQ0l4zBq55RmIgZw+TbKQWsviOrTi76XSSKiDciOJRAkX8OfLltLlbXY
	GoLLAKw==
X-Received: from dyp12.prod.google.com ([2002:a05:693c:65cc:b0:381:fb4c:34e1])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:62d4:b0:386:ad86:21a9
 with SMTP id 5a478bee46e88-386ad862c8emr24383989eec.13.1796081099598; Mon, 30
 Nov 2026 15:24:59 -0800 (PST)
Date: Mon, 30 Nov 2026 23:24:54 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130232454.176395-1-weihsu@google.com>
Subject: [PATCH] ARM: stacktrace: Fix Clang frame pointer upper bound and
 alignment check
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>
Cc: Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Wei-chung Hsu <weihsu@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_152501_493417_919CC715 
X-CRM114-Status: GOOD (  14.48  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When built with Clang (CONFIG_CC_IS_CLANG) and frame pointers
(CONFIG_FRAME_POINTER), unwind_frame() reads two 32-bit words starting
at fp: *(unsigned long *)(fp) and *(unsigned long *)(fp + 4), i.e. 8
bytes [fp, fp + 7].

However, frame_pointer_check() copied the GCC upper-bound check
(fp > high - 4), which assumes accesses stay below fp (fp - 12 .. fp - 4).
It also does not verify 4-byte alignment of fp.

With CONFIG_VMAP_STACK=y, if an interrupt or lockdep trace_hardirqs_on()
unwinds through hand-written assembly that uses r11 (fp) as a scratch
pointer (such as __aes_arm_encrypt / __aes_arm_decrypt), an unaligned or
top-of-stack fp value in (high - 8, high - 4] (e.g. 0xf554bffb or
0xf6733ff9, 5-7 bytes below high) passes frame_pointer_check(), and the
subsequent read of *(unsigned long *)(fp + 4) faults into the unmapped
VMAP_STACK guard page:

  Unable to handle kernel paging request at virtual address f554c000
  Internal error: Oops: 207 [#1] SMP ARM
  PC is at walk_stackframe+0x11c/0x17c
   walk_stackframe from return_address+0x6c/0xa8
   return_address from trace_hardirqs_on+0x158/0x1e8
   trace_hardirqs_on from __aes_arm_encrypt+0x4b8/0x500

Reject unaligned frame pointers via !IS_ALIGNED(fp, 4) and tighten the
Clang upper bound to fp > high - 8 so both *(fp) and *(fp + 4) stay
strictly within [low, high).

Fixes: b4d5ec9b39f8 ("ARM: 8992/1: Fix unwind_frame for clang-built kernels")
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
 arch/arm/kernel/stacktrace.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm/kernel/stacktrace.c b/arch/arm/kernel/stacktrace.c
index 620aa82e3bdd..3cbab5286f10 100644
--- a/arch/arm/kernel/stacktrace.c
+++ b/arch/arm/kernel/stacktrace.c
@@ -64,8 +64,10 @@ static int frame_pointer_check(struct stackframe *frame)
 	high = ALIGN(low, THREAD_SIZE);
 
 	/* check current frame pointer is within bounds */
+	if (!IS_ALIGNED(fp, 4))
+		return -EINVAL;
 #ifdef CONFIG_CC_IS_CLANG
-	if (fp < low + 4 || fp > high - 4)
+	if (fp < low + 4 || fp > high - 8)
 		return -EINVAL;
 #else
 	if (fp < low + 12 || fp > high - 4)
-- 
2.56.1.839.g22a8290db9-goog


