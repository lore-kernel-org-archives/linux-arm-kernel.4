Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D580606A684
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z6zv7TAC;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QdlzJshY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YjnZOKK/mQ8dQuVtRG3J+7DEgErNXNVkeVNOgGRbs30=; b=Z6zv7TAC8APqVBFe7dNKG0DqB5
	jXzvSrmSOJW2bvGQ6BtJiJ+AUyj13uAdYQr3IoUwgPPSNQj8P0JD5MDo6z6hlG1Qd1VSk26BXPNAh
	8dfq9zUZjsK/kYqYRBp85uUCFj8qylD5cnwb70GITZ3sUnloYKeiW9x5+012h6guS92g0s4BuWO7w
	BQzCSM/R0tzk6C9E5PnfdV91LR70p/9VnGQj0Et2SgsH78g5Zb/sJsSO+m6vkw7QIs/KmLNbJFO8f
	I7caWWOXbrc2QkxNJstLcHqzBEEDppuGxbsWeUGzfH+4WbxBfPonb1OPWLIvHTh4WEZcV29uYZ0CU
	761Rd8jQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbAd-0000000Bj3F-1A4D;
	Tue, 15 Dec 2026 22:38:55 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbAb-0000000Bj2r-0dLn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:38:54 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-38355b03cb8so1327117eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374331; x=1797979131; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YjnZOKK/mQ8dQuVtRG3J+7DEgErNXNVkeVNOgGRbs30=;
        b=QdlzJshYR8uUhJ/HsmfOxPSGX5yZS9PMQkBbO4g8X1A24c1k/XvxmSXAhvytAr6ZvR
         Q9xwqsQUPmRbsJ4OdEAsbBu42dzq6FYrXx/EwvRQUM+b4GNdEH+Q/Bz1d/2OW73UNlyd
         jcOReFlELgGkb9QJCnHKFsom4RH5ylg9hjMk+0g8+YCanJlD7hEl497pH3ieWIkr7C8J
         kSCkaHe5abPs/cbWwrXwh4R+34HogJGoQWJJPO3qBtDiSNA4fucfTYbMQQTRS4yVZkJd
         mA9pTOvhQ3u8nNSarCtC2etmxBAbvu7KNv1XWALVxHO/nMhl6ydtolePhcgjUWQmvJ2w
         CG8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374331; x=1797979131;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjnZOKK/mQ8dQuVtRG3J+7DEgErNXNVkeVNOgGRbs30=;
        b=aVOvf4lDjt+YAPXw5uKQAQcu5kTZ10i5+Bq73AqZjsvmp3IVsOc//OkT9W+fRWbI/a
         cGTQK6VsMlMuadR8T4GbBd6CHpUhama8kgFW+dp2WhTcbc7yihvRjVOAQ/PbLCVbDPtj
         vPbePv80VIPUhNpKcmD5fmwxpWTxil1EZnCO7EDZnVNqxYFuhfWKHAXUNwF2IjkrJG8w
         fW/G+3468KEMm+2HYNdjvo/AAwes+A9uTMC53l5oggXivMibBHe/xMHcayTJb0QTEqCv
         4A20ehCoyFgkpsBCESLq5dUqs2oSX1jVLvcpa4y6+gdwKca8P4SR56q4JOcjymFr4z0l
         3k1w==
X-Forwarded-Encrypted: i=1; AL+hErFFIh/gVpLScUvu2k6iDapDbI5eUF1LcjlBX8CBVR0JO9d9yscISpeboc/Gp30nwdKfzVPt9cRaLX/HWC+ECTdo@lists.infradead.org
X-Gm-Message-State: AB4q+uF75JkfdJL68goAPXFR9GEr1/aIfGD8ozvgRwnpux/Wjhc+m2N3
	K2pYnsZep97I1aXlogFxu7P4y5kHU2WkxKveLk+Cf6dtvaW4Zx38fTIOSZCB1KWvC4nU7WniO+x
	FHP9+OZAH+e5iBg==
X-Received: from dlgn11-n1.prod.google.com ([2002:a05:7022:b18b:10b0:1b5:35b8:3a82])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7023:ce0:10b0:1b6:1e04:6f2 with SMTP id a92af1059eb24-1b8e706b3f7mr228290c88.3.1797374331062;
 Tue, 15 Dec 2026 14:38:51 -0800 (PST)
Date: Tue, 15 Dec 2026 22:38:23 GMT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Message-ID: <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
Subject: [PATCH v2] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock gate parents
From: Mo Elbadry <elbadrym@google.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Yongbing Chen <yongbingchen@google.com>, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_143853_196358_B36E2EDC 
X-CRM114-Status: GOOD (  16.81  )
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
on struct clk_hw_onecell_data. Unregister the divider through a devm
action so that it is torn down before clk_ctrl and its MMIO mapping on
probe failure or unbind. Reparent mac0clk-gate, mac1clk-gate, and
mac2clk-gate to SCU1_CLK_MACHCLK.

Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Changes in v2:
- Unregister the internal bclk divider via devm_add_action_or_reset()
  so it does not outlive clk_ctrl on probe failure or unbind (reported
  by the Sashiko AI review of v1).
- v1: https://lore.kernel.org/r/1797372954.series_2_clk_ast2700.00.elbadrym@google.com

Testing: compile-tested only against mainline (ARM64, W=1 with
-Werror, CONFIG_UBSAN_BOUNDS=y). The v1 logic was boot-tested on a
downstream 6.18 tree under QEMU; the devm unwind path and clk_summary
on AST2700 silicon have not been exercised.

An AI coding tool assisted with drafting and compile verification;
the patch was reviewed and signed off by the author.

 drivers/clk/aspeed/clk-ast2700.c | 46 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 42 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 62f490d9e..f5ff59656 100644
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
@@ -877,6 +877,34 @@ static inline const struct clk_hw *get_parent_hw_or_null(struct clk_hw **hws, in
 		return hws[idx];
 }
 
+static void ast2700_clk_unregister_divider(void *data)
+{
+	clk_hw_unregister_divider(data);
+}
+
+static struct clk_hw *
+ast2700_soc0_register_bclk_div(struct device *dev,
+			       struct ast2700_clk_ctrl *clk_ctrl,
+			       const struct clk_hw *mpll_hw)
+{
+	struct clk_hw *hw;
+	int ret;
+
+	hw = clk_hw_register_divider_table_parent_hw(dev, "bclk", mpll_hw, 0,
+						     clk_ctrl->base + SCU0_CLK_SEL1,
+						     20, 3, 0,
+						     ast2700_clk_div_table2,
+						     &clk_ctrl->lock);
+	if (IS_ERR(hw))
+		return hw;
+
+	ret = devm_add_action_or_reset(dev, ast2700_clk_unregister_divider, hw);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return hw;
+}
+
 static int ast2700_soc_clk_probe(struct platform_device *pdev)
 {
 	const struct ast2700_clk_data *clk_data;
@@ -1004,7 +1032,17 @@ static int ast2700_soc_clk_probe(struct platform_device *pdev)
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

