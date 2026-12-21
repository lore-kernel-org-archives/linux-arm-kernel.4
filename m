Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B4A606A6B1
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 00:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WC1YbSwo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGV1OURy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I0ZnvzYpGnBgwlO1wwuZbArM1Ht2z0NOuJvs5w4atWI=; b=WC1YbSwoTijpQpzS31GMPFy++k
	Dpqs/H14P4QXRVbXrv9coC8jsmF/S+nB2/I8sHXszBCpdeHMW+goeho6sm7v5D3zs1SdQAFv+iCSG
	XdaJO4zrm8012auwiln7W0OaPFGXFZoHcJBd30jJh6xV5EXC1iJTllTUGKPoLagjI7sFf9EnOlgs5
	ImoFBGFx/YG/uerIAEiYLS58IcCETvXVkV5S6wSOnmLlXS8z2zlRzgJTW0ebMDHJkZ49tsPPDJVAy
	uwfOBpiDsiinLhtaOc5y+8M1dO0meTaWaAE4micHu5obyaA8O7CJGTlWqNRZoS/B9KW3Kw8oWTYs0
	GzwsHEnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRMd-00000006yjF-0NAP;
	Mon, 21 Dec 2026 00:34:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRMb-00000006yia-3Aep
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 00:34:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 833574238E;
	Mon, 21 Dec 2026 00:34:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813293;
	b=XQkwrMXnmB3POELUFc53Sjd6S8FN5el1VW0cnby7/7WHn0VQrXtttPej6sjgsqSJl0Qi
	 F52NSUzThu4lIn1UPO2mV2bQx9fsecp9p95i3oCzPaLFF49AITFeRJNRC4Q8VwskhZpfN
	 8Bqe0oI8vy+OPFhiyrOTvi48orZNMpWz8YoGjQ0P9/KExc2A6FcbDNv1juxEatFgc7FJB
	 NyWvIWQkI2ahmt8FNtHaq/94kM5eRp3lYskLm9u2LWhmWFWE8KWOazCSvhNVG+c4PDjST
	 xA8Qe3AkjGNs+yjyZG6W3dn5ojAv7M55McesDO714V+Hcp2LM9pBoPRWmlRyvHqSKpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813293;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I0ZnvzYpGnBgwlO1wwuZbArM1Ht2z0NOuJvs5w4atWI=;
	b=lvUDoBd7Mc4jYeYPoOsi9OxLWlSqQEeLM0z+c7KTNf84P0RGlgJxWlEygs3QIgU2eeF6
	 FfBQc4lVakDioIYpBr5WhuqHB5HxxM77e43THxd2uxb7AAjuLiLw4nSgNJw93cQrkX0yB
	 YF5Qx5caQrQRYz6ooARy2mwtEt/oW8jY9GU7PSS5q93ekoOV3XwaFd1exLTe6KIs+/JaR
	 n1CWpKkTO6VegU2ekPC0d18YGOCl8swlxIxiMaQ/JmJUve/LCeViI/N0uH3s+BFSPVyBw
	 Xt7RQ72S1tTJratp5ruTrEKmDO0lBQgR3LMk/JhktwfXExFVAxubfra2w7GPhCH6Xqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D68E1F000DB;
	Mon, 21 Dec 2026 00:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813293;
	bh=I0ZnvzYpGnBgwlO1wwuZbArM1Ht2z0NOuJvs5w4atWI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QGV1OURyfXZf6I9a9LlSfWSQ5spIxTQTpAPwKyVPMZ3AUkyd1gYTRvJbwPYwsifMm
	 y9TmDFKwkXzwJ3n8iQc7d3Vj8bKTGRYi58ngthnuoL6+rU7jh/9zEN9xHSeThHz+rW
	 qHRkQiBJmM+cZDgPFnqxDImdEM/U4YSRhT1e6r2k6GqgmsAKqpteusYISA5vYMrG6W
	 KX+Nh3WWS0YmZt+BLKgKxFXlw+/YL7psb1kLty5d1vLfMTn3t/iEeZ/fo1IL0gUPmd
	 yC5I8Q8pkE5qvaYzPFYDjr15vuWKqjc0OIWSz6J6qjNAlpPdtp9XnR2Nb8U6iHFSIB
	 1lcTzsR6auxxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05FF755E40;
	Mon, 21 Dec 2026 00:34:52 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:34:50 +0000
Subject: [PATCH v3 1/4] clk: samsung: exynos7: Keep the PERIC bus clocks
 enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v3-1-b3c769a3b702@gmail.com>
References: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
To: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, 
 krzk@kernel.org, cw00.choi@samsung.com, conor+dt@kernel.org
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, alim.akhtar@samsung.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813290; l=2134;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=izWPcH6alTb5IkmJrxYlEbU97zKKypuJG+eXQcoB23g=;
 b=QdfxkKCDXKbqxo5eJjSOnGWXfVoZEDuk+P+WrD1ljgSgZ+p7T8eHqv4KAvcFvbATIlzFZ1DzS
 DlHZOM4zvDmAlnjPvTiGkFB6c1MUrztlKC66U+j2nOFRbokJEkNtm/3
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiang Tianyou <jiangtianyou189@gmail.com>

When a PERIC user mux selects its bus clock, releasing the last
peripheral clock (for example, when suspending a UART or I2C controller)
can propagate a disable to aclk_peric0_66 or aclk_peric1_66. The next
register access to that CMU can then hang. Skipping unused clock cleanup
alone does not prevent this last-user transition.

Keep both TOP0 gates critical, retaining rate propagation as for the
other bus clocks. Include their enable register in the TOP0 sleep state
so a restore also covers the two gates.

Fixes: 3f54fb1e09da ("clk: samsung: exynos7: Correct CMU_PERIC0 clocks names")
Fixes: 33b8b739ef5e ("clk: samsung: exynos7: Correct CMU_PERIC1 clocks names")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index fe0fa5b..c3fd207 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -264,6 +264,7 @@ static const unsigned long top0_clk_regs[] __initconst = {
 	DIV_TOP0_PERIC1,
 	DIV_TOP0_PERIC2,
 	DIV_TOP0_PERIC3,
+	ENABLE_ACLK_TOP03,
 	ENABLE_SCLK_TOP0_PERIC0,
 	ENABLE_SCLK_TOP0_PERIC1,
 	ENABLE_SCLK_TOP0_PERIC2,
@@ -334,10 +335,16 @@ static const struct samsung_div_clock top0_div_clks[] __initconst = {
 };
 
 static const struct samsung_gate_clock top0_gate_clks[] __initconst = {
+	/*
+	 * These clocks are required for CMU_PERIC0/1 register access.
+	 * Keep them enabled until runtime PM can manage these CMUs.
+	 */
 	GATE(CLK_ACLK_PERIC0_66, "aclk_peric0_66", "dout_aclk_peric0_66",
-		ENABLE_ACLK_TOP03, 20, CLK_SET_RATE_PARENT, 0),
+		ENABLE_ACLK_TOP03, 20, CLK_SET_RATE_PARENT |
+		CLK_IS_CRITICAL, 0),
 	GATE(CLK_ACLK_PERIC1_66, "aclk_peric1_66", "dout_aclk_peric1_66",
-		ENABLE_ACLK_TOP03, 12, CLK_SET_RATE_PARENT, 0),
+		ENABLE_ACLK_TOP03, 12, CLK_SET_RATE_PARENT |
+		CLK_IS_CRITICAL, 0),
 
 	GATE(CLK_SCLK_SPDIF, "sclk_spdif", "dout_sclk_spdif",
 		ENABLE_SCLK_TOP0_PERIC0, 4, CLK_SET_RATE_PARENT, 0),

-- 
2.56.1



