Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD4C606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 07:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mWIzrq8A;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lNZmLmkB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sdJNLDsD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=L0aGZ4Fso3870MXqX0Efn+lHPPoTGBz8PKP3XNBU+WQ=; b=mWIzrq8AKLPpUM
	LPZi39gjbu6kBoxa1CdVFIhVX03wI1PiJvo8N7IMQFf+rCh4xyhz5WrDtLt61PTLRWs/jo7I4A80Z
	0o/9hw/Rsf0ss6NjgRk9td6v/A8osk2hLM/LEjZnG2RWkZMbx1YgAVc9GdVXHXEk5orTkGER+QVyE
	4dmhhHWeA4SaW6s1pyIIPIAlGgC0xL0UKNgRht/3P/Pa4QmPt6dXS87CN2JJgiQnSF9Jfo3qE7fFC
	lfZpp6Y3s/LsG3oP+4p8Nb0rbeHgbO7DH45UQI9vZKGnfhDFBlWDRIWeCXC3IDPdsgKLf3rPMo5hm
	Bv56zfObKriKJoARxMYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNmc-0000000Gx9G-0X3T;
	Fri, 04 Dec 2026 07:32:42 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNkp-0000000Gwpz-0AA8;
	Fri, 04 Dec 2026 07:31:30 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L0aGZ4Fso3870MXqX0Efn+lHPPoTGBz8PKP3XNBU+WQ=;
	b=lNZmLmkB9nSxbZNeFrYHKQG4lD7GX0cSzdou+shIcwCx9N9jn6LncSiSnWunbt3oJRfLDw
	G5k8bDkL0Gsa6Ss+Qe8hvgGpzYKmxao/LX6lnQiLxqqjTl0khhGhdwRcvRfLEdPIBjRktC
	ZysADIOLL7eKCpJH1YhG00GlHBf/YGssSbd5Awn8fXcQrZ0yaOuE72CoKxqDiQUGQ6CR0O
	kCZpAfPxC+tdhOvzy3XKel968pJLxsRC7K+9Tk08Jivr/ypUTraL6MtXnUGLHrqlwcFir5
	7Hsy3K4SNc5DNTVADErUkw2Zcs+DieacRHeFqbCXlmTKB4I50euGz5o7JnaY9w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L0aGZ4Fso3870MXqX0Efn+lHPPoTGBz8PKP3XNBU+WQ=;
	b=sdJNLDsDB2neCBenccDIhQ9XYGxaryhqBoS8SfM1YELa5L8aaA+lDozYWdqOXLGvaqwm+p
	WqPTKAgg9d/OJgCg==
Date: Fri, 04 Dec 2026 08:30:29 +0100
Subject: [PATCH 2/9] arm64/vdso: Directly include the generic vDSO
 implementations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-vdso-generic-include-v1-2-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=3195;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=TmZxgfp85eUyCPXrgd/WTq83PKEDLMiFmJdPM41y5Fw=;
 b=ZRXgacTK48Te7Fjyj5UzpuRd7X6ZqUOXa3Cs0Z8BVFFkQeZYk1gceL1OQR3gboBOpALIfA8kr
 TvSkPPnlZ93BZJblQNtKDD1h3sbfg+PpMEaB0DcGZmuOLTBKSubwnOa
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_233113_583120_0333E6A0 
X-CRM114-Status: UNSURE (   8.35  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The inclusion of the generic vDSO implementation through compiler
arguments is complicated and non-obvious.

Directly include the .c files instead.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/arm64/kernel/vdso/Makefile          | 8 --------
 arch/arm64/kernel/vdso/vgetrandom.c      | 2 ++
 arch/arm64/kernel/vdso/vgettimeofday.c   | 2 ++
 arch/arm64/kernel/vdso32/Makefile        | 4 ----
 arch/arm64/kernel/vdso32/vgettimeofday.c | 2 ++
 5 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/kernel/vdso/Makefile b/arch/arm64/kernel/vdso/Makefile
index f6619e1cb2ce..b119f08a14da 100644
--- a/arch/arm64/kernel/vdso/Makefile
+++ b/arch/arm64/kernel/vdso/Makefile
@@ -49,14 +49,6 @@ CFLAGS_REMOVE_vgetrandom.o = $(CC_FLAGS_REMOVE_VDSO)
 CFLAGS_vgettimeofday.o = $(CC_FLAGS_ADD_VDSO)
 CFLAGS_vgetrandom.o = $(CC_FLAGS_ADD_VDSO)
 
-ifneq ($(c-gettimeofday-y),)
-  CFLAGS_vgettimeofday.o += -include $(c-gettimeofday-y)
-endif
-
-ifneq ($(c-getrandom-y),)
-  CFLAGS_vgetrandom.o += -include $(c-getrandom-y)
-endif
-
 targets += vdso.lds
 CPPFLAGS_vdso.lds += -P -C -U$(ARCH)
 
diff --git a/arch/arm64/kernel/vdso/vgetrandom.c b/arch/arm64/kernel/vdso/vgetrandom.c
index 832fe195292b..e77f45e1fa1d 100644
--- a/arch/arm64/kernel/vdso/vgetrandom.c
+++ b/arch/arm64/kernel/vdso/vgetrandom.c
@@ -2,6 +2,8 @@
 
 #include <uapi/asm-generic/errno.h>
 
+#include "../../../../lib/vdso/getrandom.c"
+
 typeof(__cvdso_getrandom) __kernel_getrandom;
 
 ssize_t __kernel_getrandom(void *buffer, size_t len, unsigned int flags, void *opaque_state, size_t opaque_len)
diff --git a/arch/arm64/kernel/vdso/vgettimeofday.c b/arch/arm64/kernel/vdso/vgettimeofday.c
index 9941c5b04f15..090e6a45751d 100644
--- a/arch/arm64/kernel/vdso/vgettimeofday.c
+++ b/arch/arm64/kernel/vdso/vgettimeofday.c
@@ -6,6 +6,8 @@
  *
  */
 
+#include "../../../../lib/vdso/gettimeofday.c"
+
 int __kernel_clock_gettime(clockid_t clock, struct __kernel_timespec *ts);
 int __kernel_gettimeofday(struct __kernel_old_timeval *tv, struct timezone *tz);
 int __kernel_clock_getres(clockid_t clock_id, struct __kernel_timespec *res);
diff --git a/arch/arm64/kernel/vdso32/Makefile b/arch/arm64/kernel/vdso32/Makefile
index 00efdc5d2354..f521d5e4b5cd 100644
--- a/arch/arm64/kernel/vdso32/Makefile
+++ b/arch/arm64/kernel/vdso32/Makefile
@@ -95,10 +95,6 @@ hostprogs := $(munge)
 c-obj-vdso := note.o
 c-obj-vdso-gettimeofday := vgettimeofday.o
 
-ifneq ($(c-gettimeofday-y),)
-VDSO_CFLAGS_gettimeofday_o += -include $(c-gettimeofday-y)
-endif
-
 VDSO_CFLAGS_REMOVE_vgettimeofday.o = $(CC_FLAGS_FTRACE) -Os
 
 # Build rules
diff --git a/arch/arm64/kernel/vdso32/vgettimeofday.c b/arch/arm64/kernel/vdso32/vgettimeofday.c
index 12d0255cc2cf..1e3f141f0fd4 100644
--- a/arch/arm64/kernel/vdso32/vgettimeofday.c
+++ b/arch/arm64/kernel/vdso32/vgettimeofday.c
@@ -8,6 +8,8 @@
 #define BUILD_VDSO32_64
 #include <vdso/gettime.h>
 
+#include "../../../../lib/vdso/gettimeofday.c"
+
 #ifdef CONFIG_COMPAT_32BIT_TIME
 int __vdso_clock_gettime(clockid_t clock,
 			 struct old_timespec32 *ts)

-- 
2.56.1


