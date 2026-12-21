Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0323760A5BE9
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B+EPIoq2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lg9OI9iI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=51XmdW0Mnf+Eo/core69tR+oJ8fqbM0s863H/FovC2s=; b=B+EPIoq2uPXYDRDdiNke0oddTt
	KK6DdxYXppBoiTjiP2ZNneCCq3y+zk1e4lz5ZINJpQAwE3wWC4kgbH7XS5wzpFbd2gVtdzrlK0xiU
	eSJZenAQhOvIwHiGr1AnkrIzRUA3zJlUZrGRcQTZL/pgIxGPLUYmC5Nyp56xkSrm0OlWfxszI7iGj
	CJyF2E+gZXCHqKeuFoETTMY8NO0zyxylJDvcXjFIO2Xlb4dyZ7kxabPQjLCxq/kr9PehEQye8Z0OZ
	zk0cxpr006veIuAwD418W9eu+6csMhb+Lts8Za3vsKLjSx78Em9N+WKtmZw1pe8xrNOj8BEmwqNvo
	oJM3ocnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdQD-000000087YM-3QCM;
	Mon, 21 Dec 2026 13:27:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdQB-000000087XG-38GM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:27:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7939C4052A;
	Mon, 21 Dec 2026 13:27:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859643;
	b=GgFw9bIdagKVQ2LpGq3t4y62HWKfS0hWVLu9fxTjp838le00IVlWcJr7B4tmPghCAnfL
	 OPrfQUBomwEHsCt7aSucjavXlyn29XEqku9BNvmJuFc+LyvgOib4eCIcLFMTKuCvdfgBs
	 T+qGY0dfvTB5Gw5RUUKekR/5ovMsMBOHYPtlY0jBuurUx0gWjFY5iS1wfhgflVXGFWPmz
	 6R29MqmAkJJLrkUfepD8rTYrryG3jeyE4WReVhvHbpjzkQF9/I8KesPDzI2xHQtXBKJC7
	 UXKNtmTrcxdST2qtmbI0eZ7qBSnVlbx4ftr3tq0yFwm6Pdf4ad6p7z324x6R7SNX45A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859643;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=51XmdW0Mnf+Eo/core69tR+oJ8fqbM0s863H/FovC2s=;
	b=SQK6S/Bickvqy1UOC7m1BYgYZubtWnkB2Xus8RCRgOsB/QqvGuJ3JUrkgt8w+TLzRDzV
	 bUH10LFqBmyuRnZkuls/hGRc02nLlUneUYpdIf7zIrwxsy1OrkIFRv/25Vy4YU6wrhAGg
	 d8MXLuOYQea0SYpPqxpDeEJETRPU1m1XH+DMnhOtUfssAUiCDkrRDn5jHv+0C5MDbSHIP
	 QTzbuhJotkDHylvr9PO2EgulhBrh8OR4VSg2K9RrQLXhZd6r4Z99kUs73nmVv5NTYizPy
	 lzEr/NXtLvozLWsyIl6uWoaUpbgVQ3zRGR/+ouXEkOQfqeCOvdaOz8Nz2qVBfNY194w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF7CE1F000DC;
	Mon, 21 Dec 2026 13:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859643;
	bh=51XmdW0Mnf+Eo/core69tR+oJ8fqbM0s863H/FovC2s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lg9OI9iIfry+Kt0bBRlz8FdXrJGBMa8UaKKW3GpmJZBPivUd/7wclymRVEGQPF6PX
	 Yqdlo1byFivOdVaYwYjcGz5M2qtyYtyB6rKbwcReWWpBduW03B5b+hPR2X8CtaEuGz
	 EZRJ5LEv9tQpmk7qoQpzZ//rRYcXf3K55XOQGLjTEAu4FXCdk4afKfuWmLtjPfu62V
	 ySq1FaHQdOydBi1EEoTm9C1uUpC0H4qDuEa/KjS7fu0HxyYK3FT1NLIpygoeZ+vteE
	 fIwSAkBrLyaMHs86OqKbXNrh3vsOVpusfSagIMGH6YnjGMgcTUGHjPr8i87rMsnB91
	 PO9zG6JOHKaUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D2045626E;
	Mon, 21 Dec 2026 13:27:22 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:20 +0000
Subject: [PATCH v4 1/4] clk: samsung: exynos7: Keep the PERIC bus clocks
 enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v4-1-9de60e4c7917@gmail.com>
References: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
To: bmasney+clk@redhat.com, s.nawrocki@samsung.com, 
 jbrunet+clk@baylibre.com, krzk@kernel.org, conor+dt@kernel.org, 
 sboyd@kernel.org, cw00.choi@samsung.com, robh@kernel.org, 
 peter.griffin@linaro.org
Cc: linux-samsung-soc@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859639; l=2134;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=Pvo99Ybq88o41ea5ovDNqRQUVdhowYeFy8d1FmO4Ux4=;
 b=/3PvsPl12pi+iJaWGMThIv/DJfqipXMYO3rIx286xiSiZa78KjwKjEmcFIQbBLIl9sgS2WmA5
 oHMnVVbpIJ3AxuV/MSDQwfOqf6q/mueFZQkkSO/G0cdIOYnHeXxHMCh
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 99e3095..cea010e 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -277,6 +277,7 @@ static const unsigned long top0_clk_regs[] __initconst = {
 	DIV_TOP0_PERIC1,
 	DIV_TOP0_PERIC2,
 	DIV_TOP0_PERIC3,
+	ENABLE_ACLK_TOP03,
 	ENABLE_SCLK_TOP0_PERIC0,
 	ENABLE_SCLK_TOP0_PERIC1,
 	ENABLE_SCLK_TOP0_PERIC2,
@@ -347,10 +348,16 @@ static const struct samsung_div_clock top0_div_clks[] __initconst = {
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



