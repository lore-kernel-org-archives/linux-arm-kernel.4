Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A31606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 07:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QMQi2LRd;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OwqEsquH;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uvBIECab
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WJ6HfB3PA2cKnG8gYHzf6VuHym9xnlLfMYptA/7HeeY=; b=QMQi2LRdmR6dQG
	Q+bplIAlQtFPcmDPDE8T6bc2mn8bmAU4+ZaDa7/wKIlBVg8u3t21fdRIoR0fAFgIEpQMIb2eunzRa
	rIayNQNc5lN5dY1+8MqMm2KnYFiHbhAdw5LUXo8G0o8i84wQptV1gPz49GwnVxgrXmZU8oaCVBwFE
	b5GCCrLqlkjTRRLAfV7Li1Mdfx767sRisbByt0GUVD/X2BF919sJO0LxyGkyjGkQ5pVtw1qurf4bV
	EVkWgAIEo66X9qq2qnpXh4fvl9+3D9PHGpZ+dyLwuj6WVKJz2cZh2GCr5Rw5JTV+GBoTyi15PkE+w
	blQ2WmUkFszojhlO1Y5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNhg-0000000Gvla-32xv;
	Fri, 04 Dec 2026 07:27:44 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNhF-0000000Gvc1-2ikT;
	Fri, 04 Dec 2026 07:27:34 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WJ6HfB3PA2cKnG8gYHzf6VuHym9xnlLfMYptA/7HeeY=;
	b=OwqEsquHVwMv+IG5YE818EeaOqGhl3j/wJJOZ7duWNRtEEMzCyyAU5o1u7p44kgE3M/KV0
	BFg25ahJcmX1T/plhIHWPu6mP79LPYGgt2aWDJkkoX+KzD1OHBPisFf1AxPgl7MF1M3iqN
	NMfEIu6thI9SteZDExYKnApxToNlneMKx2JxYbQfENxOUmiyKmAnKVcuQeG8RyQRF+Jtqc
	yXCqdMuaP11CqRsBIbHapJJHHmYx84IlDmLiTzFw2z5D0WuqQ0STEQzr+TepPt7aKRmGt2
	FBIKvrfryzlm/zZIV4Du1KtYQxR1wLP8aBscS8OQoBLrM2gMzelTbTFCWugdIA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WJ6HfB3PA2cKnG8gYHzf6VuHym9xnlLfMYptA/7HeeY=;
	b=uvBIECabIP6w1B0tbKFRAFscgFSWJf8wsqrEcWoRLy7rTxLs2G52DYx+4FPfxRAnCsLF9W
	7LK7e9gyaCR5R+DA==
Date: Fri, 04 Dec 2026 08:26:07 +0100
Subject: [PATCH 1/3] MIPS: vdso: Drop the include of asm/clocksource.h
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-vdso-asm-clocksource-v1-1-6fae836f286b@linutronix.de>
References: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
In-Reply-To: <20261204-vdso-asm-clocksource-v1-0-6fae836f286b@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 sparclinux@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369181; l=638;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=MHPPDGGVJpLEsrznQRM/BEAZGXldL5lY1EXw5Lwd44U=;
 b=gT3MA6tmqvmZLJXs935CEOvdIfqCrWsW1iVFeMC3DmOBmjo6AS0DKj9uzWd7j12CDNTHXaWIo
 4tnYbAyyBViDK1+LFw+Le6zfYKu5wr49U/GPo11fY1ikZLdu3QDdClD
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_232711_856020_430C3809 
X-CRM114-Status: UNSURE (   7.24  )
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

The inclusion is not necessary and the header will go away soon.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/mips/include/asm/vdso/gettimeofday.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/mips/include/asm/vdso/gettimeofday.h b/arch/mips/include/asm/vdso/gettimeofday.h
index 32d2d173fdc0..807cddd090ce 100644
--- a/arch/mips/include/asm/vdso/gettimeofday.h
+++ b/arch/mips/include/asm/vdso/gettimeofday.h
@@ -14,7 +14,6 @@
 #ifndef __ASSEMBLER__
 
 #include <asm/vdso/vdso.h>
-#include <asm/clocksource.h>
 #include <asm/unistd.h>
 #include <asm/vdso.h>
 

-- 
2.56.1


