Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4ACE606A6BC
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WPCOWErv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INhAvt79
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w2sCPNEH7rcWrwknjr0c1G385grTeG/FN1ASQevQ6l0=; b=WPCOWErvZKcomKVibxUbrQ5Vde
	GSTn0uAI/M0iNkBgi9qItd+SDoR7DeRH0dcXVaiENQCkEGPqpCTNyn2Y3ncPcSIKv1c8ZRTe7nQwx
	TLkqQkFWEl0BGCSYymeZQnZgx3lR4J/uc49G6r2f4vCw67AyPtf6d4p5M7Oa/Pg1oodEpzby9rXAJ
	XscJ4w/oaOMYZ6MjlR5pVN5Rl2UqChAsOjjv5rZ1o1W2vDn93nCjihMe7R2lvj0qCNCtQW7KkpfxK
	ty0hYtqFGNCOe7gl9SEB9Q0HNk556WbA+NtlCdK9DWZTMkV7gAikFT+joAUoOcEYW+bKna+/69Cte
	m4G0t0Kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip98-00000005E0H-3kIN;
	Wed, 30 Dec 2026 08:34:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xip96-00000005Dzv-3f0Q
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:34:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 96EC94447C;
	Wed, 30 Dec 2026 08:34:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798619696;
	b=hz4p37amFiwLqbZnN08sB7CvL5zC7+wLyBxf0NVsADg8wCytfk0BH8WktHuFJoDXZSmv
	 L6KR/cO9crXbpHpwZm39z3R2vQM1Xhtf/Zldc9w7f1Q1BVfBnk5skynMnBewtKWaW9/DM
	 55L/s38vZC0RrudivA+vM/pOcGEMwjjPjsNG+44uws1BHuCxibmyhPZLZExtb7fEgn9Sn
	 P3kbid3swy+s5ojEtVQ63jsh5vXtw9sUhLxV4Kz58t2tWIhtL/ZYVCiyfNgHBg4pJ+K78
	 pXeeD5XC5wXgx7WwozcM6gbYCH0HL6oSHB0M4SngK8FJq9YsOHxflEh+mSlz1UpWWtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798619696;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w2sCPNEH7rcWrwknjr0c1G385grTeG/FN1ASQevQ6l0=;
	b=oRklnUs6rroXZuOmsHmhC7eDCKrRYU3vyOHwKcE40I1RePCcJY1kT0+XEjn/ZeWpcpYm
	 +Ooh7NDZvqCdFPmEV+NCCPbEFCQi/vaSRuQ+gS7mKr3jJSJcypuThtLOlB1OW9Kl/sTfh
	 Jh4HudSUgPVsQL+AbvUIG0uvmmdTnu0fWdPhxREzi3Cy0tD16f/o8DPGlkCt+Ww2MvUul
	 o0l4dZPlEAZ7mldSaba3TlYGCGeH5neqgkU7C5RmW6aGrX5jIbjNlncexPm9lf93WC3CY
	 M3pBqYGtP1n5kvSjIebCzz//YBtNwtfRxr1o89DlbrbHjyv/rbh0kulOMDlU0ZT53LA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC6271F000DE;
	Wed, 30 Dec 2026 08:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619696;
	bh=w2sCPNEH7rcWrwknjr0c1G385grTeG/FN1ASQevQ6l0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=INhAvt795r+pBj1a9y0sUpBK789AXgcH8BzaS09HarGI4CHPtefsS73lw8Nfvm6za
	 H5tTMaGuU6ts8JncyhDhxXRtnVmzcfocwNXhnMjzTlhzDFs8R5Y8DTa8OiPZv47IrZ
	 HXdzv8aGCmINaJSxQ/sVaUElo+mpyDC6sWwkLW9YdmyTN4SdmiR0nzGYkRBHRwHCB3
	 sy5XY1LjmxWgi3Ldq0hX50yh+OQhV+ir8GX39IEdMqE7YouZempYJBKgJsCpnqn6L8
	 q+Wc0EX+ZnO5MT2krfWMH2yaodetGv2sNkjJmZUIN5A4Gl38E0kBDQ0SOI5eZRP5UP
	 dwiL/G+WLF99Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7A0F358A5D;
	Wed, 30 Dec 2026 08:34:55 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 16:34:55 +0800
Subject: [PATCH v2 1/2] Input: stmpe-keypad - size the keymap for 12 rows
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-stmpe-keypad-keymap-v2-1-6ffdc4d740d6@gmail.com>
References: <20261230-stmpe-keypad-keymap-v2-0-6ffdc4d740d6@gmail.com>
In-Reply-To: <20261230-stmpe-keypad-keymap-v2-0-6ffdc4d740d6@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 linux-arm-kernel@lists.infradead.org, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 linux-stm32@st-md-mailman.stormreply.com, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619694; l=1690;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=SYdALsdBABWtMws/a90QnAAF0TIM7dOpINp8ogA/KBo=;
 b=RW+KrOZq/HRb2iyUOHTeDhsbqOFB2BTw/+VytbZPp/wXvDdkX6dS5Kkzqqc8pulYq8wEb7w1A
 5eNPaG9Bi8BDiG/DcssJ4gwAWUTnQHqTRPCmUHWMeTz+X/Jh4CL1CJP
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: maoyixie.tju@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maoyi Xie <maoyixie.tju@gmail.com>

STMPE2401 and STMPE2403 support 12 rows, but keypad->keymap[] has room
for 8. If the device tree has keys in rows 8 to 11,
matrix_keypad_build_keymap() writes them past the end of the array at
probe.

Size the keymap for 12 rows, and reject a larger matrix.

Reproduced in a userspace harness under AddressSanitizer. Not tested
on hardware.

Fixes: a4164863e150 ("Input: stmpe - enforce device tree only mode")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20260804151530.8D0881F000E9@smtp.kernel.org/
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/input/keyboard/stmpe-keypad.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/input/keyboard/stmpe-keypad.c b/drivers/input/keyboard/stmpe-keypad.c
index c295caeecfe0..70ef4a5813a2 100644
--- a/drivers/input/keyboard/stmpe-keypad.c
+++ b/drivers/input/keyboard/stmpe-keypad.c
@@ -43,7 +43,7 @@
 #define STMPE_KEYPAD_MAX_DEBOUNCE	127
 #define STMPE_KEYPAD_MAX_SCAN_COUNT	15
 
-#define STMPE_KEYPAD_MAX_ROWS		8
+#define STMPE_KEYPAD_MAX_ROWS		12
 #define STMPE_KEYPAD_MAX_COLS		8
 #define STMPE_KEYPAD_ROW_SHIFT		3
 #define STMPE_KEYPAD_KEYMAP_MAX_SIZE \
@@ -365,6 +365,11 @@ static int stmpe_keypad_probe(struct platform_device *pdev)
 	if (error)
 		return error;
 
+	if (rows > STMPE_KEYPAD_MAX_ROWS || cols > STMPE_KEYPAD_MAX_COLS) {
+		dev_err(&pdev->dev, "invalid matrix size %ux%u\n", rows, cols);
+		return -EINVAL;
+	}
+
 	error = matrix_keypad_build_keymap(NULL, NULL, rows, cols,
 					   keypad->keymap, input);
 	if (error)

-- 
2.34.1



