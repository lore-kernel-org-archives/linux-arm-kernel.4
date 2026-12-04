Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1827606A335
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 07:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=beOwxQjl;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=IbnXwTgr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tRfluqQ4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YyFA7fnjrVEp1z6qtqDG20aDZfDeFf4ySYCEtgX+9Dg=; b=beOwxQjlC3Ighd
	Ng67RrYRCB0M7IUxTUGIfkNFq7q6TFj6XD7ml6yY4O3fUHq6DO5DRPx3cqhizS0+FKjgTHUpj78Wz
	cdHm4I675KcqzOSnIhvzsr+Or2uVS7akwsB00/EBaaY4MUOP1yF3aa8VX0Xjz7A35foGyLBITPKM+
	VIIJnbTiR8+ddHVGJIiYZMoUKurDeTjiQYhSWFGIgOlCSVmgI1KIxoiybcinhcE8e/uewIGTL3Txq
	n6gqVzcCzZkHc+CoWTyAhKlhiy5A8UqRGn/qfuPU8g1gDK5x9NHqz6CpsurdYXcLnoLIs9gD1tOsp
	ojVOim6N260ZtDC2kvqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNiV-0000000GvvG-11QB;
	Fri, 04 Dec 2026 07:28:34 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNhF-0000000Gvc2-3j3h;
	Fri, 04 Dec 2026 07:27:35 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YyFA7fnjrVEp1z6qtqDG20aDZfDeFf4ySYCEtgX+9Dg=;
	b=IbnXwTgrjIf6huwGG/iyv9hcmc+zXmtg/kd5AkMWehU9iUi9cTgTjtz4gem++3uL10+aHa
	3MmLgnlF8irMPlDV8E+vgkT8iEOp9ORx9d1bYvPPKh3S9mU11ta2yR+dcKpz7hnt8LxdY7
	7PGiLQ2lhp3keOTRU/9hyN8uVl63BkSMRYJfyNmn9BOpEgu22Tcbr3AMNntvsnxSIDdfiX
	t6ZL56wlyoZ9dzzgwPtq1SDD6mSNo5+A77QDDvMsfXQjltLAGcwflXuegUhoTFIV5c7nC3
	qAqHOca447Qy6qGWeYNNbHdcXbEi7n6dd/id3mbkriroOMYaDg4dZ3lYICdlIQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369185;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YyFA7fnjrVEp1z6qtqDG20aDZfDeFf4ySYCEtgX+9Dg=;
	b=tRfluqQ4D/1fTveGylFyA0fpnrnbstwlWnz2OXuA74u0VpgfXrBA/JaHCmygWurmqxoo0U
	S+t1STlsQvl034AQ==
Date: Fri, 04 Dec 2026 08:26:08 +0100
Subject: [PATCH 2/3] x86/vdso: Drop the include of asm/vdso/clocksource.h
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-vdso-asm-clocksource-v1-2-6fae836f286b@linutronix.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369181; l=626;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=tWqHvujf/eSmKDUhUIVHH9CHCj0pm51250vWUOWWIj0=;
 b=3sMONXsRh/v5k5OxmdDGshy2l6X37OE2x9ps4udXptSoMManO4AnK8mPDUiU/kIFMi87vqQZh
 LuYOw78xmwtCX8jwHwoo1CJatYJrFogNtqGJuBqEa1UwghDrSdOgGyt
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_232711_873530_F8C4E179 
X-CRM114-Status: UNSURE (   5.92  )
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

The inclusion is not necessary.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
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


