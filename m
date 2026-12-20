Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E69A606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sCJRHzSJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mp0UO5De
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+ftsbc0CZgJnbnOvbJKGj/L1B+TqiQfkFyYQfivtNzU=; b=sCJRHzSJIMM9HY6oAMQdTjMymW
	kIjVj13w+EqH+MjJC6f7ZN7zLFv/faM726OrHZXyo92ILmRSfxo3xHjUhMTNeG/Cy9SWL1EhAvOZ8
	A7/ztV0Xu5nf+xp/I/vOPyUrq8ISUDjgp/hE9qaS2W5hXP7SnQ4vQjymp5HgpCKj4id/XMRSWG4iY
	DaM5rGQCJ3tst6epyMYLTYOuhTXpTojiwho3ln31P+iJzrA3/cnmM6xgc+6auInxm0g/UvezSXEXs
	OjlBrPSb1meAQJ3FWOElj0e7WIrbDR0dfGSBHl9x9vviU3bu4w3J0Utz5mg3OtRezDnHl7veHw6sF
	93xTqlLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIIZ-00000006Nt8-1Xxg;
	Sun, 20 Dec 2026 14:54:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIIX-00000006Nsk-3H7b
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:54:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7367642E95;
	Sun, 20 Dec 2026 14:54:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778445;
	b=ervVTWWXzUEj2gi40hUCeYyvF1foshn0TDCccBuen1UanHe5yQ/tATFKyf1NSZ4yDFP9
	 dpS0IIe0MH+IyS9GfK12gypJlHc/XyiK4rknLp/YqfLWfpWvqFP5/WyyeeU96l9r7hdDL
	 jlJguB/OnMnvMuxN6CfX8LH8UujWXsbE39Syvxafd4R/oxfPGX6WS/EyCHNw54eAxo7xG
	 0TnTAHJzGPDPUvq/bEXDuoq66GufsYrGfIflE0e9NVkNM/w7XBF12fgUsrTZ39J5ZgSlR
	 2aNFjvgUaRjca/SuY9ucCHF9d+gKk3EPm33FJDTVOHLbUTm1V8AlCGvHjLgo6eQnshQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778445;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+ftsbc0CZgJnbnOvbJKGj/L1B+TqiQfkFyYQfivtNzU=;
	b=Z8uiPzzoScJ8Qy6RtKT8EK21ncgGUymvhbDdTgRGLllWB8Gvro9HG0R2h8DuSsG2gf7m
	 mTO1bPqYFerngMLpgKal00JYMsWPoX7JiC3STFSG9b+x1WF7ABFiidC1KJoXRvsew6f5e
	 rEiICfYGxHMGeXMG/VrHei3wrflZDr+yc4CFVObCojjpEThWISkJe7W+/J/d043dNbL/t
	 +KGYHS48jEeASSLOQADsZ9EJ8tgF5sYOxsRNu0M6qMgRxwvp1NhL1ujcp4wfHQaJUMxA8
	 A6yZKyOR5Tp5fWlV4G/GtRxmZ1+fnTJGppTP+KWds0yV0YYnNIyWSycruR0u8zGI58Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C42C51F000DC;
	Sun, 20 Dec 2026 14:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778445;
	bh=+ftsbc0CZgJnbnOvbJKGj/L1B+TqiQfkFyYQfivtNzU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mp0UO5DeOUaki4DIlet3+/MUVunlRr6TvjipjCjmRJLtA05FR48nqV179iVEm5DKo
	 OoSkwRavXJx6PAafmI1zaCAr4J4XR5pXMvIrZQn74Q9cCz0mwXxn7no9dPBLmpWZiG
	 CDv2kEsY3/RoM6uv1HOQdmF19D1GpARn/oOd2nUg+QC1Ofkyf7WcsRNCdhPBY+Hiba
	 mBpA4RlJ+swtPF88OH+H7Sa+0UdCT/QnrnhbJgmXFpATHEUpy9tHQBPDzKjdoofAl8
	 G1fkZwl+u8uJHmcHrdiiVmqbDIwLO250NAV1eJ6CJxtCuuijnepIMrUdL2oWk2gUnM
	 scttfhsD3Xg7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4FBA755CFE;
	Sun, 20 Dec 2026 14:54:04 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 14:54:04 +0000
Subject: [PATCH v2 3/3] clk: samsung: exynos7: Keep PERIS accessible and
 expose MCT and AUD clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-clk-exynos7-peric-mct-aud-v2-3-391eae0b2f32@gmail.com>
References: <20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com>
In-Reply-To: <20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com>
To: cw00.choi@samsung.com, krzk@kernel.org, sboyd@kernel.org, 
 s.nawrocki@samsung.com, conor+dt@kernel.org, bmasney+clk@redhat.com, 
 jbrunet+clk@baylibre.com, robh@kernel.org, peter.griffin@linaro.org
Cc: devicetree@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778441; l=4492;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=E7XCkCJI0xlM1Q60JVLZHuWTlErkCIR6325oQ3xl1Co=;
 b=/niNKTN9h9Ooi5Ed02lZ1DleyXGhsjiF3dFDJkmMS2UyHD7Ui9hBid636a+anBdf6jmk3UnkA
 yCXmGLYg2pJDwHLuQvhfmGGcOY0TSXQU/CK5iqL5KlBXLBm9RnfZ4QG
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

Export the existing AUD UART gates and add the audio SRAM gate next to
the DMA controller on the AUD bus. The two bus clocks supply the
Exynos7420 LPASS reset sequence.

When the PERIS user mux selects the bus clock, disabling the last
peripheral can cut off access to the CMU itself. Mark the TOPC bus
gate critical and save its enable register across suspend. Ignoring
unused clocks on a leaf would not hold a reference to the parent.

Register the MCT APB clock at PERIS bit 5. Older device trees use the
architected timer without requesting an MCT clock, so leave the firmware
gate state alone during unused clock cleanup.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index c3fd207..2f29a1e 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -82,6 +82,7 @@ static const unsigned long topc_clk_regs[] __initconst = {
 	DIV_TOPC0,
 	DIV_TOPC1,
 	DIV_TOPC3,
+	ENABLE_ACLK_TOPC1,
 };
 
 static const struct samsung_mux_clock topc_mux_clks[] __initconst = {
@@ -146,8 +147,9 @@ static const struct samsung_gate_clock topc_gate_clks[] __initconst = {
 	GATE(ACLK_MSCL_532, "aclk_mscl_532", "dout_aclk_mscl_532",
 		ENABLE_ACLK_TOPC1, 20, 0, 0),
 
+	/* Keep the PERIS register bus accessible after the last user. */
 	GATE(ACLK_PERIS_66, "aclk_peris_66", "dout_aclk_peris_66",
-		ENABLE_ACLK_TOPC1, 24, 0, 0),
+		ENABLE_ACLK_TOPC1, 24, CLK_IS_CRITICAL, 0),
 
 	GATE(SCLK_AUD_PLL, "sclk_aud_pll", "dout_sclk_aud_pll",
 		ENABLE_SCLK_TOPC1, 20, 0, 0),
@@ -847,6 +849,9 @@ static const struct samsung_mux_clock peris_mux_clks[] __initconst = {
 };
 
 static const struct samsung_gate_clock peris_gate_clks[] __initconst = {
+	/* Older DTs use the architected timer without an MCT consumer. */
+	GATE(PCLK_MCT, "pclk_mct", "mout_aclk_peris_66_user",
+	     ENABLE_PCLK_PERIS, 5, CLK_IGNORE_UNUSED, 0),
 	GATE(PCLK_WDT, "pclk_wdt", "mout_aclk_peris_66_user",
 		ENABLE_PCLK_PERIS, 6, 0, 0),
 	GATE(PCLK_TMU, "pclk_tmu_apbif", "mout_aclk_peris_66_user",
@@ -865,7 +870,7 @@ static const struct samsung_cmu_info peris_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peris_mux_clks),
 	.gate_clks		= peris_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peris_gate_clks),
-	.nr_clk_ids		= PERIS_NR_CLK,
+	.nr_clk_ids		= PCLK_MCT + 1,
 	.clk_regs		= peris_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peris_clk_regs),
 };
@@ -1278,7 +1283,8 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 			ENABLE_SCLK_AUD, 27, CLK_SET_RATE_PARENT, 0),
 	GATE(SCLK_I2S, "sclk_i2s", "dout_sclk_i2s",
 			ENABLE_SCLK_AUD, 28, CLK_SET_RATE_PARENT, 0),
-	GATE(0, "sclk_uart", "dout_sclk_uart", ENABLE_SCLK_AUD, 29, 0, 0),
+	GATE(SCLK_UART, "sclk_uart", "dout_sclk_uart",
+	     ENABLE_SCLK_AUD, 29, 0, 0),
 	GATE(0, "sclk_slimbus", "dout_sclk_slimbus",
 			ENABLE_SCLK_AUD, 30, 0, 0),
 
@@ -1287,7 +1293,8 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 	GATE(0, "pclk_wdt1", "dout_aclk_aud", ENABLE_PCLK_AUD, 22, 0, 0),
 	GATE(0, "pclk_wdt0", "dout_aclk_aud", ENABLE_PCLK_AUD, 23, 0, 0),
 	GATE(0, "pclk_slimbus", "dout_aclk_aud", ENABLE_PCLK_AUD, 24, 0, 0),
-	GATE(0, "pclk_uart", "dout_aclk_aud", ENABLE_PCLK_AUD, 25, 0, 0),
+	GATE(PCLK_UART, "pclk_uart", "dout_aclk_aud",
+	     ENABLE_PCLK_AUD, 25, 0, 0),
 	GATE(PCLK_PCM, "pclk_pcm", "dout_aclk_aud",
 			ENABLE_PCLK_AUD, 26, CLK_SET_RATE_PARENT, 0),
 	GATE(PCLK_I2S, "pclk_i2s", "dout_aclk_aud",
@@ -1298,6 +1305,7 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 	GATE(0, "aclk_smmu_aud", "dout_aclk_aud", ENABLE_ACLK_AUD, 27, 0, 0),
 	GATE(0, "aclk_acel_lh_async_si_top", "dout_aclk_aud",
 			 ENABLE_ACLK_AUD, 28, 0, 0),
+	GATE(ACLK_SRAMC, "aclk_sramc", "dout_aclk_aud", ENABLE_ACLK_AUD, 30, 0, 0),
 	GATE(ACLK_ADMA, "aclk_dmac", "dout_aclk_aud", ENABLE_ACLK_AUD, 31, 0, 0),
 };
 
@@ -1308,7 +1316,7 @@ static const struct samsung_cmu_info aud_cmu_info __initconst = {
 	.nr_div_clks		= ARRAY_SIZE(aud_div_clks),
 	.gate_clks		= aud_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(aud_gate_clks),
-	.nr_clk_ids		= AUD_NR_CLK,
+	.nr_clk_ids		= ACLK_SRAMC + 1,
 	.clk_regs		= aud_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(aud_clk_regs),
 };

-- 
2.56.1



