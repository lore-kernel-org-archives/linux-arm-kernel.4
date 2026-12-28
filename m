Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DCA606A684
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 04:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lyDQVGN4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFAg32lD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HkZ1b9LmHZVROtb1evEHsjUrVaB87MrEht5Q80yvCGg=; b=lyDQVGN4u78pmzETvrRdw/6Zg7
	zy+JEU86sTKqjGbbDUcZt6o0iw0Hnczmop8wJDhdLXoJGbWD0+kKt05PVkVUFkyVlK7bireh2LmOO
	lJUW+3OfhBSsU+eFZaMTJ7al2BZc84YMAYUDm8B5uwTKTr8hxYMFbY4UQeF1rcWwptp8ttrxkvmgA
	EzpuuU8ctsclYaA38iRUcR+TysT+H022sBrRlAPta/y6qF5A5y1Vv/qnCxMLbr3FxUUgykDLkSnKu
	RNgC8wHu4RxCp/iqGv8ltrB1eo6ZlRwGTYETkGuTSJ0XDEsyJ0RfT4ON+bgtTfVDB7u45BZPiawnP
	J8AFUnmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi2Ve-00000001ZRs-0fpl;
	Mon, 28 Dec 2026 04:38:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi2VP-00000001ZNL-1HUx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 04:38:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 69BBC605C6;
	Mon, 28 Dec 2026 04:38:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798432721;
	b=HE7IlJinvgRz7JRPq9HQgLugilGVQfpBo9rm49ocUllcqKDM7mxPJtP+K8GkJ8rc2iOa
	 A+dhx5Rxuk4oYdaO2XOPvuEG0m/CxbxC8gvsN3fjTJf6zdSVdZIQ+C2FlD8cvcFIc3R4w
	 9E5FrjkEiSEC6o1fQLz9MRZfieQvQNia+EZisUoKG3O37ZdyoYFVEqMfBTyetpu601ZOD
	 YOsDsTVlPWHW3tCdWaZjTgBiF7S33y8ska/yfPgl+caAYC09srzlGcqx6c/Mc5xLHtfOh
	 9W6VkzVebG+AqIuEWOByg6zE+o7noGlXoA/Y/Eq7qfo+yLUz6/8Sfl+i2VfC8a3NDyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798432721;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HkZ1b9LmHZVROtb1evEHsjUrVaB87MrEht5Q80yvCGg=;
	b=Z91iGjHEBSrZomiimyTfg4AthR1ygh0vgMFdqSIcJXWNICc0JXRrdjx2GZgut3RZsdtn
	 WxlC3Hv7PWfeWkT3NmTyTr+g3kD03sZOwRWlotZPWjrxYx/1FW0oaVnSfKDBDhChiWmZg
	 NKi4AIBQdp5qG9J72NZnIYXiZUORUORStDb5L2Ya888/FKJZZGQ0zLvI5/etvL+2zLwn3
	 zhI3rNrloSa3utH3iYXFQBRUWjk7TXqiA6+wnos7zvWmVWyDdatq2QLFT0SKv/4i6eedu
	 h+gA9JrV3LjV+sapxeZFonioRJNzgVTma/XI9MF0iB5GXSCuNZMCuVbcSoOE2Clv1sw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5A3041F000DC;
	Mon, 28 Dec 2026 04:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432721;
	bh=HkZ1b9LmHZVROtb1evEHsjUrVaB87MrEht5Q80yvCGg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OFAg32lDdGKqURza+iR2zLBBfWMuS2s7kpGna96OwgAt0b58suVEWi7UhcP8gz1dB
	 Xg9k05AYpezC4vfesZZP/4UPH+uuUP1P9m3rdDPnEXfJrEgYlkApZQspo8l/RNRSrI
	 WKymAcV3Tam6HEcwVd5rOiB8ZlFuru0dZD9RoT2o7ja4jbRMe54x7lkhLnK0ruMr9m
	 2i6ppqXSmQvzM5ypZ2qfvHxhK9shM+CcePLNcQ9ztSH1pCs74RSj01H7RBjehJnpNF
	 JRpbbn5z5Z7G2ImjETjTRRk2fZdrA95NFzdmwivbcFcFk3nxTMyiydjFiKVEIEKJCk
	 Yx/DhHbUsMEgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DAA0058291;
	Mon, 28 Dec 2026 04:38:39 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 23:38:40 -0500
Subject: [PATCH 2/6] clk: pxa27x: use the memory clock for the card timing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-b4-series-1-pxa27x-fixes-v1-2-a63c1416be8d@gmail.com>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
To: Daniel Mack <daniel@zonque.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Russell King <linux@armlinux.org.uk>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Dominik Brodowski <linux@dominikbrodowski.net>
Cc: Arnd Bergmann <arnd@kernel.org>, soc@kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xingjian Du <xingjian.du97@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798432719; l=1661;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=sL6pKtPxuJl7nNy0dUKNH3koEIQd5uErj6Qq/LUok1g=;
 b=J56ekRwQruuzJy5JnlKlvnGXbHDy9R7jsHSByx2gS4QCfyVs88JRvq7uljIfqxd+lscAoxbo4
 C1tX3L23QQtBCRYNy2qtCYUq0/HEdkYbNwbshjoRi6zTihR1rjjDmIr
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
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
Reply-To: xingjian.du97@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xingjian Du <xingjian.du97@gmail.com>

On PXA27x, PCMCIA and CompactFlash wait states are timed in memory clock
cycles, so the PCMCIA driver queries CLK_MEMC (pxa27x_membus) to
calculate its strobe durations.

Currently pxa27x_membus is parented to lcd_base instead of memory. Those
two clocks only run at the same rate while CCCR[A] is clear. When
CCCR[A] is set (the normal configuration on PXA270 systems such as the
Sharp Zaurus SL-C3200), the memory clock runs at the system bus rate (up
to twice as fast as lcd_base), so the PCMCIA driver underestimates
the clock and programs wait states that are up to half as long as the
card requires.

Reparent pxa27x_membus to memory. Observed in QEMU's terrier machine:
with CCCR = 0x02000210 (CCCR[A] = 1), MCMEM0 changes from 0x0002861f to
0x00050b3e, while timings remain unchanged when CCCR[A] is clear.

Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
---
 drivers/clk/pxa/clk-pxa27x.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/pxa/clk-pxa27x.c b/drivers/clk/pxa/clk-pxa27x.c
index 2bea89874..63644cd21 100644
--- a/drivers/clk/pxa/clk-pxa27x.c
+++ b/drivers/clk/pxa/clk-pxa27x.c
@@ -119,7 +119,7 @@ PARENTS(pxa27x_pbus) = { "osc_13mhz", "ppll_312mhz" };
 PARENTS(pxa27x_sbus) = { "system_bus", "system_bus" };
 PARENTS(pxa27x_32Mhz_bus) = { "osc_32_768khz", "osc_32_768khz" };
 PARENTS(pxa27x_lcd_bus) = { "lcd_base", "lcd_base" };
-PARENTS(pxa27x_membus) = { "lcd_base", "lcd_base" };
+PARENTS(pxa27x_membus) = { "memory", "memory" };
 
 #define PXA27X_CKEN_1RATE(dev_id, con_id, bit, parents, delay)		\
 	PXA_CKEN_1RATE(dev_id, con_id, bit, parents,			\

-- 
2.98.0



