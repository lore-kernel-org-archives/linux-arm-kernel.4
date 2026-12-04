Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317DD606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 07:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NSjBTMGu;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FPmb3o6E;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=I/Zxn/KZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2zdkSpqYJqAMVYTIQ4ZKQ2AeSNwFaFz5e14AZwa4bYQ=; b=NSjBTMGujAzlSY
	0mXH5MqRypAI3WSNayC1C9j4YSq6N1ySpJdYOyf65dUsU4k9Ok5zi7WdSAYWTmZUcBcfX6c8i6pF1
	ws6kPQ3MhrrbiVfcYVQ5THtl33Kh8OImSQr/TpszxODEFW04y1TnhG5XN1uinuuSQ93bhHvGnIq3L
	cZS/faPqWFEDtQhhe6tWgn0+GbWpYMPQA8LDDJVLQ7vC7yfmw8Vhl6MyE2TJe5s5h+ppEpl0WCZGO
	6q1NjLslLNldDLnNNNMPsp+aKGTZF6S6YCGDHDQT17fWNo1NegxvnD+HnUoO6KZeg80mlZrSKKNfo
	ewsb+pVKWxizxjlBNyiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNnu-0000000GxoM-27X1;
	Fri, 04 Dec 2026 07:34:03 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNla-0000000GwxD-2Kwq;
	Fri, 04 Dec 2026 07:32:16 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2zdkSpqYJqAMVYTIQ4ZKQ2AeSNwFaFz5e14AZwa4bYQ=;
	b=FPmb3o6EO8sxfPofGI646mVNhpzjpqnAjGtKyej71uXIrQhwzyt5Cb2S55XTkw1YU6QR31
	8sodCc7j5ySG68b+H1LsSJh7P+IOy+xRBIq8DcoYiZZlfGoriPLbm+pEZyoG5fe4cR5mzY
	NMstGT0ofXJBLfHnQlSDtVSMAOm1+0ChrUOAxdZInj2rZ7yyqbGWrtzBtXrn9C2z0JaD5r
	hbkqy/vemeCsL9/LOzYKpNi690e6iBRxLPxx6Fe9tUganH3Dg8KgoyuVKydVIu/nRR5iN3
	0+bVmlcdVLArD1+ZsGi9FFNewQtZvw1lruXIAivI3mE3/+wFmJvg4ZuU426jCQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2zdkSpqYJqAMVYTIQ4ZKQ2AeSNwFaFz5e14AZwa4bYQ=;
	b=I/Zxn/KZr41/ExQKYDoR8YVGwyssuSm/bFKIrdzJWBECxZ1CLjLjYFXTw3n3UGjU0mF1Mw
	Z6AE5VtoZwil91DA==
Date: Fri, 04 Dec 2026 08:30:36 +0100
Subject: [PATCH 9/9] vdso: Drop the old inclusion machinery
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-vdso-generic-include-v1-9-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=940;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=IfXcrhU1ofRFzs4gxXq+r0Md0wfWBE8lh1+UpnK7xfI=;
 b=dqQGpccIvixgvbjlHLDVKqWaHFEnMGW3O6QTbl/zh9wEbHIYe8q6lHFtMa9vndqA5bFGx0wQy
 hbWkGIRoc0yDKUsBM8p7/FgJNX9XZ5K8XJUkCG0dYWTbiK31irLZTk8
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_233156_061504_D53D3186 
X-CRM114-Status: UNSURE (   6.09  )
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

All users have been replaced by direct inclusions.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 lib/vdso/Makefile.include | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/lib/vdso/Makefile.include b/lib/vdso/Makefile.include
index cedbf15f8087..25aa53cfdc3b 100644
--- a/lib/vdso/Makefile.include
+++ b/lib/vdso/Makefile.include
@@ -1,11 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
 
-GENERIC_VDSO_MK_PATH := $(abspath $(lastword $(MAKEFILE_LIST)))
-GENERIC_VDSO_DIR := $(dir $(GENERIC_VDSO_MK_PATH))
-
-c-gettimeofday-$(CONFIG_GENERIC_GETTIMEOFDAY) := $(addprefix $(GENERIC_VDSO_DIR), gettimeofday.c)
-c-getrandom-$(CONFIG_VDSO_GETRANDOM) := $(addprefix $(GENERIC_VDSO_DIR), getrandom.c)
-
 # This cmd checks that the vdso library does not contain dynamic relocations.
 # It has to be called after the linking of the vdso library and requires it
 # as a parameter.

-- 
2.56.1


