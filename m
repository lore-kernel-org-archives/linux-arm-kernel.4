Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928C1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 11:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uXFboDY6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jik7oDbW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V/9kZv1fAwtDjd2LX+OEN1MH96XlfhsOMyHb1QIADKE=; b=uXFboDY6swFK5AWkb+QiuN+0CL
	VqbayR2Sqq3nhrzzPY2emuKFvDW2stBBSUy7it0bWINPzSCzcSpLNJ5ww0DTnCWz84N0GQE3BTWZl
	nfhzUogv2hbSwqsuAH4BaBZz33G7vOkXE9icMTgaXqzCogbdL/9tvA9hCfGPdPqOresQwVH4VNRfH
	Vzl5Pe3q70T26A9VjUc+CmAPzvVyyW5kRxkuJgTGtpFaSZLDenxu7d0ScHUIoCGDXnJNT95ZRkj8o
	0plN1ohaegRYdctGONYVTgeHJ+WdwCZwfWWCqwRjURJW62XLRm/tvJ0laofZbH2FpNlhn7z6az4gp
	dijuL0iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQFC-0000000HNV1-0KrX;
	Sat, 26 Dec 2026 11:47:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQFA-0000000HNUb-0hd3
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 11:47:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E008E44166;
	Sat, 26 Dec 2026 11:47:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285643;
	b=DDRZ8VIVTtw1zvrYsgEMJVYuI8pJDMd18xMjQGTw52U+o6dOjys35fq9ZGq4vXPcBiTa
	 NLKAiKbTzPwXU7KxgauqrBGIGFKmCZ3PA6Vr8HyvSlYxN45bjFksNZ5Q/HZ4sl2ly+snI
	 o6Tqh5SUIYMv66mrdC6qa+RDKet3Egir2RPdXQHJ34pbGpbfVmBdEEH4pG8AYL5FAWAM6
	 51s9ukfCaJ4NuuTdaytJ/VK/aF4n9Zjii+IfpPRmkGqVipcg5ShHQ9zWhJom+IzgZOTmm
	 h0t1euaswcIAzrQYndeLp0/MWs3XUvDy44tZffHogz9YG4n5cK7aBG6Asmsu2IdD0Pg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285643;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V/9kZv1fAwtDjd2LX+OEN1MH96XlfhsOMyHb1QIADKE=;
	b=ie2decsGyku2bwrU4B5UnErx2NwiplWTwFzk5V6zHkt9t7fFNTol8HiiSvCGK0oGLgmr
	 obvWTsrUiCfQG1wlFlHqqjLEEoLqgdHcQFxcG+CNbdbxxetxhskBOYp4gMqzDZY7GEMJ4
	 lu05E/0GWmlok6miHHx8vdarwHP5nmkGeG/ylZ2G9A5LnOZonj9MPio5D0jTkwKySClYv
	 L8UxskeB5D97Rdx5qJOsrRyPWnb085lJozEmdIB1p9iD1u3DiEYCePZ0/fGDz8x5Ltr1g
	 Ki0UDrgrP7W42smoTd73PoaSXGMTIW088t8znBAH7QaC6T3jx7W1aSbAoGs9jkWkn0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 417F01F000DC;
	Sat, 26 Dec 2026 11:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285643;
	bh=V/9kZv1fAwtDjd2LX+OEN1MH96XlfhsOMyHb1QIADKE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jik7oDbWEyksSG8HqZWBVq8CTXPPFu1imK8xMChSc2iScHwQ6A1wm1H3C61NRS9Tg
	 Xt1FL6F7yOdEXKSuWvRSOZRZUX9NDyRHZBtcY18A4Wc1XkD+X2xV4sPlB0kyfjLC7I
	 76RN8/9EUlAi7jVEQuSSHi2vuld9s0Jsvf9S6k+WA5+3KQ0561xBXnybhCaRKHlKxn
	 urBTMfWSydnhrTwUjlc/6JYHIVB22DDEH30GqiKpdGWRAMvtqRfQ3igf0glOD09WoF
	 XazU8pXY5artFTciTkCwfVZPIno37XeYRXUd4TI/wdAsQUe5NCWs04QBsVnVaT5OgL
	 Vk9R5djVbgOww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF2E757C04;
	Sat, 26 Dec 2026 11:47:22 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:47:21 +0000
Subject: [PATCH 2/2] clk: samsung: exynos7: Save AUD_PLL_CON1 across
 suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-clk-samsung-pll1460x-v1-2-b337082de12b@gmail.com>
References: <20261226-clk-samsung-pll1460x-v1-0-b337082de12b@gmail.com>
In-Reply-To: <20261226-clk-samsung-pll1460x-v1-0-b337082de12b@gmail.com>
To: peter.griffin@linaro.org, bmasney+clk@redhat.com, sboyd@kernel.org, 
 krzk@kernel.org, s.nawrocki@samsung.com, jbrunet+clk@baylibre.com, 
 cw00.choi@samsung.com
Cc: linux-clk@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285640; l=1413;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=WBGRy37NA6XOzErUhW07NWeX2AdI3zJFbTS53LPAEgc=;
 b=LQK08vOKxIdBFWn701bCY67ds5RxLvnFy+I6UP55P1AptqOYuKbfoWIJzsmEZ0R0AkaVH3HJ0
 W1Yfwx/pJY9BC7YzBJm8uWJUF34VEp+nARWbQfsj1SV2c7oC43XZjqK
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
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
Reply-To: jiangtianyou189@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Exynos7 AUD_PLL uses the pll_1460x fractional PLL type, storing its
16-bit fractional K divider in AUD_PLL_CON1 (0x0144). topc_clk_regs[]
saves AUD_PLL_LOCK and AUD_PLL_CON0 across suspend, but omits
AUD_PLL_CON1.

Add AUD_PLL_CON1 immediately before AUD_PLL_CON0 in topc_clk_regs[],
so samsung_clk_restore() writes the fractional KDIV value before
AUD_PLL_CON0 re-enables the PLL. Register coverage matches
clk-exynos5433.c and Samsung's universal7420 vendor driver
(drivers/clk/samsung/clk-exynos7420.c:579-580).

Compile-tested only; suspend/resume of AUD_PLL_CON1 has not been tested
on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index fe0fa5b..2ef04a9 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -20,6 +20,7 @@
 #define BUS1_DPLL_CON0		0x0120
 #define MFC_PLL_CON0		0x0130
 #define AUD_PLL_CON0		0x0140
+#define AUD_PLL_CON1		0x0144
 #define MUX_SEL_TOPC0		0x0200
 #define MUX_SEL_TOPC1		0x0204
 #define MUX_SEL_TOPC2		0x0208
@@ -74,6 +75,7 @@ static const unsigned long topc_clk_regs[] __initconst = {
 	BUS0_PLL_CON0,
 	BUS1_DPLL_CON0,
 	MFC_PLL_CON0,
+	AUD_PLL_CON1,
 	AUD_PLL_CON0,
 	MUX_SEL_TOPC0,
 	MUX_SEL_TOPC1,

-- 
2.98.0



