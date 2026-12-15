Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0714D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oNvmtkvM;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qCKkf12M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CY0vnKhkRarywexlRGt6dCZQGHHnntvqoaLIKEupV6E=; b=oNvmtkvMdVHB1j/nk0i/iAYzsP
	ugOM/CsueOtmgldwerRBh+dEeueiWzIOgB8hfDMRnD3PjYdCjiRb+ZXii9dqqJKY8GRh6g/nj++fd
	/YPJ353b5MiYNAtfbHqbGeGOm5mw8Zdd0p14MNcT/t4DWBO1Sk2TcegjJokA4sLbMWggHsPX+8Ar/
	BbwQQFbJugohA74tj/FuhCcfDz0CSgGZH7rOJNNY0Jm6UTCNoGx4qhvu8yLcQlB0WV8H+R4Sd8rgl
	JnT3KUEPZsrkbEBtP/IMAULPMwi5cLdFQ1PhhIiBEtUA+8UlL45tTEuF/06+/nzp9ZtBrYPks/RN+
	KRAQ/P7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdaoy-0000000Bh5c-1s17;
	Tue, 15 Dec 2026 22:16:32 +0000
Received: from mail-dl1-x1246.google.com ([2607:f8b0:4864:20::1246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdaou-0000000Bh5D-35nB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:16:31 +0000
Received: by mail-dl1-x1246.google.com with SMTP id a92af1059eb24-1b6202bd000so2488403c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797372987; x=1797977787; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CY0vnKhkRarywexlRGt6dCZQGHHnntvqoaLIKEupV6E=;
        b=qCKkf12MGTpYcf8tvXpRAJNSdegzAdh1w71D1OYivRGaSOuRdECMkLpZizJMTb8rZG
         Xjrl5apaNuQy3quCvKq2VhpsEXkALjHt9Dt0fHvVCwIv1KhfS96EztEPpa1wdBaSdnsv
         /OayfiY5ZtgP2gyEmDAa69IDulYLhRfAXB/BfLguiQzU70ZJhRedua8VvCIi3BVOhblI
         Qshswh+KdwxZloj5S6/I7G9y2wr3us/Y3ah3P27jznvT0uOvqt2w4vUy6RaBhBnikonZ
         iRHTWPhAloZA/JvSSpzUiUtkeNZzePf2e9w8Ebcu3B0RxDrY4jTQ0FHdA9r4hKSzeuLo
         atug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372987; x=1797977787;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CY0vnKhkRarywexlRGt6dCZQGHHnntvqoaLIKEupV6E=;
        b=g5V6ln2SGb4EzWjRlFixQo8nM7vWFlFfc+nwf8gH3Ozn7nW9ee6R3Hl5JUgrQJcd5j
         XsiFwqOkrvrCfuqaigACrlfzZcqEdJpuOgFmWUpx1MyS8F1u9FqbScF2FPvgvdHyfYVq
         4s79W1bIV86c+zHP2E+Xl4HhDTS3mYHuKBdC76ezvBTMtTkZRDnPuxE0xmti4ISf5G+J
         wtclKHcR5cFwe4MYEARsoCh22MEXCUEcZZKyPJ5ASAyBHXYDn2AdVaaTSeKBEVnutEb5
         kSHyrOvtkdef4/t48hNeiGFa5tDluK/OQS35UXLqZ54XJEw9h8NGkRU1gU7ncsWCAXge
         5ypA==
X-Forwarded-Encrypted: i=1; AL+hErEF6C05d2wrhjQP7g/8e/QsshtY2TCbfrEeZM7TQhzteZp7IQUtqbVxvSriMF71l597UjVHEx0kS89Bct2j7qu8@lists.infradead.org
X-Gm-Message-State: AB4q+uEfAVqjHDNFhJTPoJNiV/3t7IcrSWR/5hKTeOdwWT2rvGS68cw7
	FDgppUkAmfDH9Iwoewd3VTS2h40juKCJMA4lCEjIemaUdodmypUgbpAryOe5HjmyVau3CvWU5Um
	qWsGQ55fcUmIzzg==
X-Received: from dloo27-n1.prod.google.com ([2002:a05:7023:a5b:10b0:1b6:109:3d9e])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cbc5:10b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1b8ee2cfebbmr141980c88.31.1797372986456;
 Tue, 15 Dec 2026 14:16:26 -0800 (PST)
Date: Tue, 15 Dec 2026 22:15:54 GMT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Message-ID: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
Subject: [PATCH] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock gate parents
From: Mo Elbadry <elbadrym@google.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Yongbing Chen <yongbingchen@google.com>, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_141628_783157_667F289E 
X-CRM114-Status: GOOD (  15.13  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-25.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In drivers/clk/aspeed/clk-ast2700.c, SCU0_CLK_GATE_BCLK ("bclk-gate")
and SCU1_CLK_GATE_MAC{0,1,2}CLK ("mac{0,1,2}clk-gate") are registered
with parent_id = -1. Because parentless clock gates report a rate of
0 Hz in the Common Clock Framework:

1. Consumers of bclk-gate (such as PCIe root-complex clock queries)
   observe 0 Hz instead of the MPLL-divided P-Bus clock configured in
   SCU0_CLK_SEL1[22:20].
2. Ethernet MAC drivers querying mac{0,1,2}clk-gate observe 0 Hz instead
   of SCU1_CLK_MACHCLK, forcing slow fallback MDIO clock dividers during
   probe and PHY bring-up.

Register the internal SCU0 "bclk" divider clock directly via a local
struct clk_hw pointer in ast2700_soc0_register_bclk_div() parented to
hws[SCU0_CLK_MPLL] when registering SCU0_CLK_GATE_BCLK. This avoids
adding an undocumented clock ID to clk_hw_onecell_data->hws[],
preserving both the DT binding ABI and the __counted_by(num) invariant
on struct clk_hw_onecell_data. Reparent mac0clk-gate, mac1clk-gate, and
mac2clk-gate to SCU1_CLK_MACHCLK.

Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Notes (not for commit message):
- Cross-compiled cleanly on ARM64 (W=1 KCFLAGS="-Werror",
  CONFIG_UBSAN_BOUNDS=y) and boot-verified on an AST2700 QEMU model;
  clk_summary verification on physical AST2700 silicon against mainline
  HEAD has not yet been performed.
- Assisted by an AI coding tool (drafting and compile verification),
  reviewed and signed off by the author (per
  Documentation/process/coding-assistants.rst).

 drivers/clk/aspeed/clk-ast2700.c | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 62f490d9e..eb06a41bd 100644
--- a/drivers/clk/aspeed/clk-ast2700.c
+++ b/drivers/clk/aspeed/clk-ast2700.c
@@ -540,11 +540,11 @@ static const struct ast2700_clk_info ast2700_scu1_clk_info[] __initconst = {
 		 SCU1_CLK_STOP, 6, CLK_IS_CRITICAL),
 	GATE_CLK(SCU1_CLK_GATE_LPCHCLK, CLK_GATE_ASPEED, "lpchclk-gate", -1,
 		 SCU1_CLK_STOP, 7, CLK_IS_CRITICAL),
-	GATE_CLK(SCU1_CLK_GATE_MAC0CLK, CLK_GATE_ASPEED, "mac0clk-gate", -1,
+	GATE_CLK(SCU1_CLK_GATE_MAC0CLK, CLK_GATE_ASPEED, "mac0clk-gate", SCU1_CLK_MACHCLK,
 		 SCU1_CLK_STOP, 8, 0),
-	GATE_CLK(SCU1_CLK_GATE_MAC1CLK, CLK_GATE_ASPEED, "mac1clk-gate", -1,
+	GATE_CLK(SCU1_CLK_GATE_MAC1CLK, CLK_GATE_ASPEED, "mac1clk-gate", SCU1_CLK_MACHCLK,
 		 SCU1_CLK_STOP, 9, 0),
-	GATE_CLK(SCU1_CLK_GATE_MAC2CLK, CLK_GATE_ASPEED, "mac2clk-gate", -1,
+	GATE_CLK(SCU1_CLK_GATE_MAC2CLK, CLK_GATE_ASPEED, "mac2clk-gate", SCU1_CLK_MACHCLK,
 		 SCU1_CLK_STOP, 10, 0),
 	GATE_CLK(SCU1_CLK_GATE_UART0CLK, CLK_GATE_ASPEED, "uart0clk-gate", SCU1_CLK_UART0,
 		 SCU1_CLK_STOP, 11, CLK_IS_CRITICAL),
@@ -877,6 +877,18 @@ static inline const struct clk_hw *get_parent_hw_or_null(struct clk_hw **hws, in
 		return hws[idx];
 }
 
+static struct clk_hw *
+ast2700_soc0_register_bclk_div(struct device *dev,
+			       struct ast2700_clk_ctrl *clk_ctrl,
+			       const struct clk_hw *mpll_hw)
+{
+	return clk_hw_register_divider_table_parent_hw(dev, "bclk", mpll_hw, 0,
+						       clk_ctrl->base + SCU0_CLK_SEL1,
+						       20, 3, 0,
+						       ast2700_clk_div_table2,
+						       &clk_ctrl->lock);
+}
+
 static int ast2700_soc_clk_probe(struct platform_device *pdev)
 {
 	const struct ast2700_clk_data *clk_data;
@@ -1004,7 +1016,17 @@ static int ast2700_soc_clk_probe(struct platform_device *pdev)
 		} else if (clk->type == CLK_GATE_ASPEED) {
 			const struct ast2700_clk_gate_data *gate = &clk->data.gate;
 
-			phw = get_parent_hw_or_null(hws, gate->parent_id);
+			if (!clk_data->scu && id == SCU0_CLK_GATE_BCLK) {
+				struct clk_hw *bclk_hw;
+
+				bclk_hw = ast2700_soc0_register_bclk_div(dev, clk_ctrl,
+									 hws[SCU0_CLK_MPLL]);
+				if (IS_ERR(bclk_hw))
+					return PTR_ERR(bclk_hw);
+				phw = bclk_hw;
+			} else {
+				phw = get_parent_hw_or_null(hws, gate->parent_id);
+			}
 			reg = clk_ctrl->base + gate->reg;
 			hws[id] = ast2700_clk_hw_register_gate(dev, clk->name, phw, reg, gate->bit,
 							       gate->flags, &clk_ctrl->lock);

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193

