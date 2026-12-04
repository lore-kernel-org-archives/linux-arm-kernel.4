Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E93D5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 07:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b0H4W2PS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hGYNWgnp;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=x3eLvFn+;
	dkim=neutral header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cz/jm35y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MVTXOIHzLTcZXFdF3HvGCxl3S0VskmQrsJPxiFE5y34=; b=b0H4W2PSaYOqvs
	+BYhqNK96mBt46r+19Y0rKty/s27DVE5MPyF8maqBWoX5VvNUKLHl1wMSvclcTxQwijqVDfADDwLF
	V5A9f9IkEh1LBrph31i4SEHjUmEaBgjMz4/2lZg3OqyaGhsccPLQiccOuDwrS4yKu2zwLtLD1kynj
	tC/+NhnDRVpjAqI9Ha2Qtcx58XiwnVvBCaOwSVhbjPKKNIDvH5dMKjiADKQWR7MA8kYMeojdjGU00
	IMlV5zTaw3Ulad6PkYpwyykR2QFlPXwZtOTDDHWkt9l3JJJx0LcXqZOqh9UgsfrREkOItzvw5uF3G
	Vt+6YYwcUXqZVVQ6HtJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNnM-0000000GxVd-1TPY;
	Fri, 04 Dec 2026 07:33:28 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNld-0000000GwyB-1CoC;
	Fri, 04 Dec 2026 07:31:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=MVTXOIHzLTcZXFdF3HvGCxl3S0VskmQrsJPxiFE5y34=; b=hGYNWgnptakA+2QgDqSXbwL/w9
	Ed1P4ChW+JrT9PLAUXpGTbUbsS3EehuUYHzCA9hyiP8sLxERviYP6xR9pZdltyh5QY9V0o3hCLXn7
	1VhtLc3aB/miE9/8S3taK+rc4jgcyJmwxHQHyAYhaTtbrdlKGSv/qoLFBDku4Hhn4XjN2VA93+WuF
	O/E5vuwuO7R2+oaMsJELBcmrp7G3cSZxMJA3qt0qBDXGGVoyAPDKYXgkkil8Vlu8T+36h753yldSw
	Uoq6Lw6j+vTUqaHsqo3pPFERElnNKIQyDdm8qO7Ca1YRvyKyyNicoH7x0C5Q4zMIc0ZwJ0k96b9D3
	zlG7uPwQ==;
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNla-0000000E6w4-2Pig;
	Fri, 04 Dec 2026 07:31:40 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MVTXOIHzLTcZXFdF3HvGCxl3S0VskmQrsJPxiFE5y34=;
	b=x3eLvFn+dkH9mDWlXPQZBOa/Ta7Uh7zvI2xXk/BuuYBxgrNRuM9kLAVw5UnZgKsYBTgwgU
	pO33HOLEJr7YCClOLKNyPmjKXEGqAYFfR6uqVOVNzIZQt7ODC7sqjdfrfSorqmnGDOl/q+
	Mno6APHZMsI9k2RXVcPPwARqoFHuNNEp0BHZQ1KYZRATPCEj9C6Z399uChaoCrbrRiPrke
	kVgu0GlETqvdrinU8OikqAEqemkYCBIiW2dGf9V6KRLAdTqoo1UdoqcJyyuQHKZTpiqrDx
	I/PQq91pc4qix6XnW+c8ICsKC5xV2qjZCdSnWi6FBbi22GGe2xB7Fp2jqp1gzA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MVTXOIHzLTcZXFdF3HvGCxl3S0VskmQrsJPxiFE5y34=;
	b=cz/jm35yt4DAyfb0DK7txCtDF+ACuMLCfQ/Xvj8fShShAPHjinXk+N9v1nkPHRgJpVaO5/
	alT63MDHG4qeOCBA==
Date: Fri, 04 Dec 2026 08:30:35 +0100
Subject: [PATCH 8/9] s390/vdso: Directly include the generic vDSO
 implementations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-vdso-generic-include-v1-8-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=1454;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=JnGOR5wxBu2+iTye6zNKrBN6FfyPJ7tt7LorDpwShBw=;
 b=Gh8oLyHCQBTRV9H8Gfv2Uc+94wl5JgOn/yxA2FXTyL6Zivs2qLn1Buip9+GJjOo0Fi1Ysgji0
 LGDOFl2nXVbA94USXpV0b/VwasIbUZS087PtRFdDG/uFulg5TcpOuXr
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_073138_564173_7ABE33B6 
X-CRM114-Status: UNSURE (   8.61  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.5 (--)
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

gettimeofday.c already used this pattern.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/s390/kernel/vdso/Makefile     | 4 ----
 arch/s390/kernel/vdso/vgetrandom.c | 2 ++
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf2984ca1..8c43fde99151 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -10,10 +10,6 @@ CFLAGS_REMOVE_getcpu.o = $(VDSO_CFLAGS_REMOVE)
 CFLAGS_REMOVE_vgetrandom.o = $(VDSO_CFLAGS_REMOVE)
 CFLAGS_REMOVE_vdso_generic.o = $(VDSO_CFLAGS_REMOVE)
 
-ifneq ($(c-getrandom-y),)
-	CFLAGS_vgetrandom.o += -include $(c-getrandom-y)
-endif
-
 # Build rules
 
 targets := $(obj-vdso) $(obj-cvdso) vdso.so vdso.so.dbg
diff --git a/arch/s390/kernel/vdso/vgetrandom.c b/arch/s390/kernel/vdso/vgetrandom.c
index b5268b507fb5..dd7e0fd50d44 100644
--- a/arch/s390/kernel/vdso/vgetrandom.c
+++ b/arch/s390/kernel/vdso/vgetrandom.c
@@ -4,6 +4,8 @@
 #include <uapi/asm-generic/errno.h>
 #include "vdso.h"
 
+#include "../../../../lib/vdso/getrandom.c"
+
 ssize_t __kernel_getrandom(void *buffer, size_t len, unsigned int flags, void *opaque_state, size_t opaque_len)
 {
 	if (test_facility(129))

-- 
2.56.1


