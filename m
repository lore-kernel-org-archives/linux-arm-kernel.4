Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC1A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qvzvcqON;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TO0EmlOr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lAuJFsWC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FLF8MzDHMxIi9gVQnwLayDy23WSRHRSRY3x89taFy6I=; b=qvzvcqONiSf0Af
	mjVINQWOKQT6VdWppYDjMwHyiojxk6Baab1pCXkbE12T483UJoitS2uBgW9Pir0jaddNo8MjRe86q
	8GyREkqbumEnMULWl2P4iJgL7z11x3nugwVOON1eO25PQ9cBFEWqH4CwySVWTyia5Tb47ZAdOAZKI
	HXX29AA0R0kh9a79hdJACxcrc6InjwVxqCjzdUOEaVjwYZKIJHQGkTzgFw1mmsHVfRFRdInLiVYfD
	SZ6syivpjcdOK3dq8nBE8i+q9hIar+s4w4VE3SvLOW/9/UjocrZ0MzFSymFwnJwAJYOzwxW7NFr5K
	mX7fjA1sf7WAtZWmWepQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUh-00000004zq9-0hn0;
	Mon, 07 Dec 2026 08:54:47 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUY-00000004ziM-32IX;
	Mon, 07 Dec 2026 08:54:41 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FLF8MzDHMxIi9gVQnwLayDy23WSRHRSRY3x89taFy6I=;
	b=TO0EmlOrak7xp2MzOMrBSs5uZI/aTINyBiiD+53mSScOSlOiOnZBlL3EuhQEYG4UhDdg9K
	X5FTXidabP4yvjvg8ArbwVsRvzq6SJSihF6cXfymh7sGO+M3A582zUHUt1Vd3Im8RUVmfG
	TOHmCMH6GvrbUOwebRIr8fRlwvwOoufP/+JKzngbRsggk9CaRfjj0INrTYYkDQLGbXzvRi
	XsDBCjb1kRZScBnSjDl98DheevJR5B/5metZs3JPo35duVfXniOyEttBB1uDsM6ZY6HRhd
	+vXRkiO3WNc0aVBSp63FS6XXOjmIjIxkI+bo2Do57ojKg370KIaD8K3oq+28QQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796633674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FLF8MzDHMxIi9gVQnwLayDy23WSRHRSRY3x89taFy6I=;
	b=lAuJFsWCYoJZe2opg78Fhmu29zXt9hEIRfW3t1ePp9MpJbuQxgPZgNQrc+GUeihrEI/0le
	yzTfR+nn4I0rbkAA==
Date: Mon, 07 Dec 2026 09:54:21 +0100
Subject: [PATCH v2 2/4] x86/vdso: Drop the inclusion of
 asm/vdso/clocksource.h
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-vdso-asm-clocksource-v2-2-b18f58d1758b@linutronix.de>
References: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
In-Reply-To: <20261207-vdso-asm-clocksource-v2-0-b18f58d1758b@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796633668; l=689;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=3RAP2xIRoMOitNJiQ/PWG0RPhPbv9zhUwuwhtnBbCFw=;
 b=/Sl09fz7Ij7VREMCHSkmyvRrhZWY6/dhWmvXLohFvGtOY75Lbe77pV1zRfL/z+uYAjM4qTWar
 MFmiLTBXRHpAQSuGQaNcfLH0m/NYUDpo4z8EDIiW+Pip4CWxDaZLgUJ
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005438_904314_634E95D2 
X-CRM114-Status: UNSURE (   5.70  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The inclusion is not necessary.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
---
 arch/x86/include/asm/clocksource.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/x86/include/asm/clocksource.h b/arch/x86/include/asm/clocksource.h
index dc9dc7b3911a..70f0981d212c 100644
--- a/arch/x86/include/asm/clocksource.h
+++ b/arch/x86/include/asm/clocksource.h
@@ -4,8 +4,6 @@
 #ifndef _ASM_X86_CLOCKSOURCE_H
 #define _ASM_X86_CLOCKSOURCE_H
 
-#include <asm/vdso/clocksource.h>
-
 extern unsigned int vclocks_used;
 
 static inline bool vclock_was_used(int vclock)

-- 
2.56.1


