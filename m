Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B25C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 18:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HruYr1co;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ceVB3Xtk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=29cqcK/N2UKxlM4U0ZifDabA3khiPrPNs01rQX+BBqw=; b=HruYr1coS5OoFDNPMb8aFjOib4
	jzEewdrm4CUGCN82q2bEYFQS74M8xg3mm6nV8x5ZtpO+A8pLQxFHjMOesVcCWo3B9PUvGqTbF0DZi
	jBgy8FQDxDvmugnE0Ipkuu9Pvc36KUqdDPLKszeECR8gUy3JsAvdHBoOMhPHvrbqlTGgBivoqziHU
	LF0SH+7bafig5eEGzZLJEEAPmE9DVqEGT7+MR33MZr2vb4QJsYl/vvpM8WQXmCN+QMpZD5AU87aoY
	kDtA53xmZw2mH+yb+TKo27RDtMj7JTsJS8npTEKSFgGk3cqp03QkC05PmmJUhyfpX8qHDagoHKFpc
	BXTghYtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecJI-00000003KU1-3kUD;
	Fri, 18 Dec 2026 18:04:04 +0000
Received: from mail-dl1-x1248.google.com ([2607:f8b0:4864:20::1248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecJG-00000003KTQ-388a
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 18:04:04 +0000
Received: by mail-dl1-x1248.google.com with SMTP id a92af1059eb24-1b5d6036854so5943057c88.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797617041; x=1798221841; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=29cqcK/N2UKxlM4U0ZifDabA3khiPrPNs01rQX+BBqw=;
        b=ceVB3Xtkl2HTS8A1ezdjhfqop0yPykKfO3tRvS5OsoPsRpnNGFLdYuku/o1NSjMZT4
         yQZ/tt+E8iNgSsimlVH/kxmROSjapUR4zlV6qSB5C83r3Dk2bYsZc2yhi+LYzXPmbZ3D
         ijo/aM95iFcQ73QiXQS+2aSaL6SxgG0j7tW0hUF1krRrw8kLVzi5nf3zEHHjM82T98B5
         rSaUX8OnTHOfrWlLBxCkau7muhcANz/3cLemsMBnvJZlbjL6yUarSeq56YIqSiCNt6UF
         vvEYqMlb9TNVBwsq5NiOfJLYn+tu6gIDt46vMsChfHcY5Iqj7nq0zzs8GGZ44L9P6OTP
         LcLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617041; x=1798221841;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29cqcK/N2UKxlM4U0ZifDabA3khiPrPNs01rQX+BBqw=;
        b=2apJoIlu+M/oXzXpJavsjWkryjWpfn4a+0CBAR2scdpYh3+0Udbwh/YLl2uu1Q6se4
         7wGCjqBg4DYvW3acJ+QxCEekOBQ+F1+7A4Q8gWrWXQH1c9a8rjqt9dMnTfsi8zD6e3C5
         SmgPl2PhMRgV1ZqnTq8sGL5HATvTZ5K/9XzYkuJXGLt/XPM+Q5FdYxCLnurw95w/v6ND
         CDNaKOOU2gQy3UBHiCv9RPqOEhWozUy7qi9sss3DcpoJ/iANxinPRTDKOR48mKAwxO1a
         4aVMS0W3fvabM+EjBT3a6IGcVpkK1m+ca/FGXROjGbcMATaE/zYxHpITC8eWHggp6xHB
         e/UA==
X-Forwarded-Encrypted: i=1; AL+hErFCdt8ySt17+C9ibGfkzEoKcjOLQ+c9B309F82tRBLKfhE+76XqSt+bJXaPzZplbNqXRhUPOZnbF8KiFrTdExEt@lists.infradead.org
X-Gm-Message-State: AB4q+uED/e1lrBgIeIIRcUDwhlk3DuJ66YGPt7bBf4WH2qrWkbOhERbR
	RCnHZBClrbSOymq98PgNv37mMaviKd0E+m9PDyp9imACWspM9Qg3r9If/a6621HKyBiEhGgImWt
	nJt7bXfgBwW1JYg==
X-Received: from dlbts5-n1.prod.google.com ([2002:a05:7022:b045:10b0:1ba:54f5:33f7])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:1719:b0:1b7:7637:2513 with SMTP id a92af1059eb24-1bc0aeb1f2fmr5422463c88.13.1797617040877;
 Fri, 18 Dec 2026 10:04:00 -0800 (PST)
Date: Fri, 18 Dec 2026 18:04:00 GMT
In-Reply-To: <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
 <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com> <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
 <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
Message-ID: <1797617040.series_2_clk_ast2700.v3.elbadrym@google.com>
Subject: [PATCH v3] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock gate parents
From: Mo Elbadry <elbadrym@google.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Cooper Huang <cooper_huang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Yongbing Chen <yongbingchen@google.com>, linux-clk@vger.kernel.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_100402_793000_4B166F14 
X-CRM114-Status: GOOD (  16.52  )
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
X-Spam-Status: No, score=-24.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In drivers/clk/aspeed/clk-ast2700.c, SCU0_CLK_GATE_BCLK ("bclk-gate")
and SCU1_CLK_GATE_MAC{0,1,2}CLK ("mac{0,1,2}clk-gate") are registered
with parent_id = -1, leaving them as parentless root gates that report
0 Hz in the Common Clock Framework.

On AST2700:
- SCU0_CLK_SEL1[22:20] (SCU0 0x280) selects the P-Bus BCLK divider from
  MPLL as MPLL / ((div + 1) * 4) (divisors 4..32, default 0 = MPLL/4),
  gated by SCU0_CLK_STOP[4] (SCU0 0x240).
- SCU1_CLK_STOP[10:8] (SCU1 0x240) gate the MAC controller bus clock
  (SCU1_CLK_MACHCLK, selected by SCU1_CLK_SEL1[31:29]) for all three
  MAC controllers (MAC0/MAC1/MAC2).

Register an internal read-only "bclk" divider using a dedicated
ast2700_bclk_div_table ((div + 1) * 4) via
devm_clk_hw_register_divider_table_parent_hw() parented to
hws[SCU0_CLK_MPLL] when registering SCU0_CLK_GATE_BCLK, and reparent
SCU1_CLK_GATE_MAC{0,1,2}CLK to SCU1_CLK_MACHCLK. Keeping "bclk" local
avoids exposing a new clock ID in the DT binding and preserves the
__counted_by(num) invariant on struct clk_hw_onecell_data. Since
ast2700_clk_hw_register_gate() is already devm-managed on clk-next,
LIFO devres teardown unregisters bclk-gate before bclk, mpll, and
clk_ctrl.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Changes in v3:
- Confirmed both SCU0 0x280[22:20] (P-Bus BCLK divider) and
  SCU1_CLK_STOP[10:8] (MHCLK gate for MAC0/1/2) with Ryan Chen on the v2
  thread.
- Rebased onto clk-next (where ast2700_clk_hw_register_gate() is already
  devm-managed and devm_clk_hw_register_divider_table_parent_hw() is
  available), eliminating the v2 devm teardown ordering UAF reported by
  Sashiko AI.
- Replaced ast2700_clk_div_table2 (divisors 2..16) with dedicated
  ast2700_bclk_div_table ((div + 1) * 4, divisors 4..32) and marked the
  internal "bclk" divider CLK_DIVIDER_READ_ONLY.
- Rewrote commit message to remove unsupported consumer impact claims and
  dropped Fixes: tag since this targets clk-next as a clock-tree topology
  cleanup.
- v2: https://lore.kernel.org/r/1797374303.series_2_clk_ast2700.v2.elbadrym@google.com
- v1: https://lore.kernel.org/r/1797372954.series_2_clk_ast2700.00.elbadrym@google.com

Testing: compile-tested only against clk-next (ARM64, W=1 with -Werror,
both CONFIG_PM=y + CONFIG_UBSAN_BOUNDS=y and CONFIG_PM=n). Runtime
/sys/kernel/debug/clk/clk_summary on AST2700 hardware has not been
exercised yet.

Disclosure: An AI coding assistant (Gemini) assisted with drafting and
compile verification against clk-next; code and register definitions
were reviewed by the author.

 drivers/clk/aspeed/clk-ast2700.c | 45 +++++++++++++++++++++++++++++---
 1 file changed, 41 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 963cc271e..5ce817c5a 100644
--- a/drivers/clk/aspeed/clk-ast2700.c
+++ b/drivers/clk/aspeed/clk-ast2700.c
@@ -183,6 +183,18 @@ static const struct clk_div_table ast2700_clk_div_table2[] = {
 	{ 0 }
 };
 
+static const struct clk_div_table ast2700_bclk_div_table[] = {
+	{ 0x0, 4 },
+	{ 0x1, 8 },
+	{ 0x2, 12 },
+	{ 0x3, 16 },
+	{ 0x4, 20 },
+	{ 0x5, 24 },
+	{ 0x6, 28 },
+	{ 0x7, 32 },
+	{ 0 }
+};
+
 static const struct clk_div_table ast2700_hclk_div_table[] = {
 	{ 0x0, 6 },
 	{ 0x1, 5 },
@@ -413,6 +425,7 @@ static const struct ast2700_clk_info ast2700_scu0_clk_info[] __initconst = {
 	GATE_CLK(SCU0_CLK_GATE_ECLK, CLK_GATE_ASPEED, "eclk-gate", -1, SCU0_CLK_STOP, 1, 0),
 	GATE_CLK(SCU0_CLK_GATE_2DCLK, CLK_GATE_ASPEED, "gclk-gate", -1, SCU0_CLK_STOP, 2, 0),
 	GATE_CLK(SCU0_CLK_GATE_VCLK, CLK_GATE_ASPEED, "vclk-gate", -1, SCU0_CLK_STOP, 3, 0),
+	/* Parent overridden with internal "bclk" divider in ast2700_soc_clk_probe() */
 	GATE_CLK(SCU0_CLK_GATE_BCLK, CLK_GATE_ASPEED, "bclk-gate", -1,
 		 SCU0_CLK_STOP, 4, CLK_IS_CRITICAL),
 	GATE_CLK(SCU0_CLK_GATE_VGA0CLK,  CLK_GATE_ASPEED, "vga0clk-gate", -1,
@@ -540,11 +553,11 @@ static const struct ast2700_clk_info ast2700_scu1_clk_info[] __initconst = {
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
@@ -873,6 +886,20 @@ static inline const struct clk_hw *get_parent_hw_or_null(struct clk_hw **hws, in
 		return hws[idx];
 }
 
+static struct clk_hw *
+ast2700_soc0_register_bclk_div(struct device *dev,
+			       struct ast2700_clk_ctrl *clk_ctrl,
+			       const struct clk_hw *mpll_hw)
+{
+	return devm_clk_hw_register_divider_table_parent_hw(dev, "bclk",
+							    mpll_hw, 0,
+							    clk_ctrl->base + SCU0_CLK_SEL1,
+							    20, 3,
+							    CLK_DIVIDER_READ_ONLY,
+							    ast2700_bclk_div_table,
+							    &clk_ctrl->lock);
+}
+
 static int ast2700_soc_clk_probe(struct platform_device *pdev)
 {
 	const struct ast2700_clk_data *clk_data;
@@ -1000,7 +1027,17 @@ static int ast2700_soc_clk_probe(struct platform_device *pdev)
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
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e

