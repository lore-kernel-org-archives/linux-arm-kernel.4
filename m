Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB6A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 11:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dEQ3taXQ;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PzuehFJj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cIc2pfoxdC/pE+vYGpzy1x6OmIVslU5ceTIdcEYfX+E=; b=dEQ3taXQW2/InkqY2MfTfivi6C
	mTwVZTHNctkIyHUqJfhiqA7aaAnq3+6BAY3NzdGVIfiAaoOCgJnxPGtIGLuiEJyHL+Ae6wCkDPeZ8
	v9Qpfm7mF1PZjZFHV2oiPX+kTMTjUrfpBxcAwCcfbKpLKbQby0dV49tqRwGSVYd4Hgrxw/vvnGr2v
	+mSILpL8UKnIuRycY3JJmbw9/s1chfj0kFZYEU5rr5piuqK724yMs/9hUJMCEpfAoeTIcPqMzD+Gh
	W4cVrhHdJ88SnzibFQvpJ/3TlF+aT2G5rukVRipGSjz8gUbJsdEOsRssIvB8J4u/h8OgbS9BXoRE1
	tpSpK0rA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhmcI-00000000d4R-1Yf9;
	Sun, 27 Dec 2026 11:40:46 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhmbS-00000000cyK-0Xij
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 11:39:56 +0000
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 725bfd74d;
	Sun, 27 Dec 2026 19:39:44 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: mani@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: jbrunet@baylibre.com,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] clk: bm1880: Release clocks before unmapping their registers
Date: Sun, 27 Dec 2026 19:39:43 +0800
Message-ID: <20261227113943.1498289-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2b74ca80103a1kunm7a2c26c1285f56
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHhpMVh4eTktOHU0fGkhJQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	xJVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=PzuehFJjOu0cZPWl1A2Oz8HuqjkbiiR6IvrODsL6d3tzYRZ+lA4umrG8NQpfHz0DthtYOrZf5cmgbkWlkqxv70hYToSelByajoBLEu1RnquYr4BoFiughjT+Bp9OSmCXjDc7KcXvxxkMABTD8KRd6ATYUN9QrGS9wEigQROyUjg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=cIc2pfoxdC/pE+vYGpzy1x6OmIVslU5ceTIdcEYfX+E=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_033954_475166_0CC9C195 
X-CRM114-Status: GOOD (  16.43  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bm1880_clk_probe() maps its PLL and system control registers and
registers its OF clock provider with devres, but registers the PLL,
divider, mux, gate, and composite clocks without tying their lifetime to
the platform device, and ignores registration failures in probe. If a
later registration step fails or the device is unbound, those clocks
remain registered against unmapped MMIO regions.

Pass struct device to the registration helpers, manage the clock
registrations and composite sub-components through devres, and propagate
registration errors from bm1880_clk_probe().

Fixes: 1ab4601da55b ("clk: Add common clock driver for BM1880 SoC")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Pass struct device *dev directly to the registration helpers instead of
  storing it in struct bm1880_clock_data, and keep the base pointer
  argument on the per-clock helpers (Jerome Brunet).
- Drop the driver-local clk_init_data preservation workaround in favor of
  handling static clk_hw re-registration in the clk core (Jerome Brunet).

 drivers/clk/clk-bm1880.c | 185 ++++++++++++++++++---------------------
 1 file changed, 84 insertions(+), 101 deletions(-)

diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
index da8ff672ee0f..22dd8c197277 100644
--- a/drivers/clk/clk-bm1880.c
+++ b/drivers/clk/clk-bm1880.c
@@ -505,7 +505,8 @@ static const struct clk_ops bm1880_pll_ops = {
 	.recalc_rate	= bm1880_pll_recalc_rate,
 };
 
-static struct clk_hw *bm1880_clk_register_pll(struct bm1880_pll_hw_clock *pll_clk,
+static struct clk_hw *bm1880_clk_register_pll(struct device *dev,
+					      struct bm1880_pll_hw_clock *pll_clk,
 					      void __iomem *sys_base)
 {
 	struct clk_hw *hw;
@@ -514,14 +515,15 @@ static struct clk_hw *bm1880_clk_register_pll(struct bm1880_pll_hw_clock *pll_cl
 	pll_clk->base = sys_base;
 	hw = &pll_clk->hw;
 
-	err = clk_hw_register(NULL, hw);
+	err = devm_clk_hw_register(dev, hw);
 	if (err)
 		return ERR_PTR(err);
 
 	return hw;
 }
 
-static int bm1880_clk_register_plls(struct bm1880_pll_hw_clock *clks,
+static int bm1880_clk_register_plls(struct device *dev,
+				    struct bm1880_pll_hw_clock *clks,
 				    int num_clks,
 				    struct bm1880_clock_data *data)
 {
@@ -532,26 +534,21 @@ static int bm1880_clk_register_plls(struct bm1880_pll_hw_clock *clks,
 	for (i = 0; i < num_clks; i++) {
 		struct bm1880_pll_hw_clock *bm1880_clk = &clks[i];
 
-		hw = bm1880_clk_register_pll(bm1880_clk, pll_base);
+		hw = bm1880_clk_register_pll(dev, bm1880_clk, pll_base);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, bm1880_clk->pll.name);
-			goto err_clk;
+			return PTR_ERR(hw);
 		}
 
 		data->hw_data.hws[clks[i].pll.id] = hw;
 	}
 
 	return 0;
-
-err_clk:
-	while (i--)
-		clk_hw_unregister(data->hw_data.hws[clks[i].pll.id]);
-
-	return PTR_ERR(hw);
 }
 
-static int bm1880_clk_register_mux(const struct bm1880_mux_clock *clks,
+static int bm1880_clk_register_mux(struct device *dev,
+				   const struct bm1880_mux_clock *clks,
 				   int num_clks,
 				   struct bm1880_clock_data *data)
 {
@@ -560,29 +557,23 @@ static int bm1880_clk_register_mux(const struct bm1880_mux_clock *clks,
 	int i;
 
 	for (i = 0; i < num_clks; i++) {
-		hw = clk_hw_register_mux(NULL, clks[i].name,
-					 clks[i].parents,
-					 clks[i].num_parents,
-					 clks[i].flags,
-					 sys_base + clks[i].reg,
-					 clks[i].shift, 1, 0,
-					 &bm1880_clk_lock);
+		hw = devm_clk_hw_register_mux(dev, clks[i].name,
+					      clks[i].parents,
+					      clks[i].num_parents,
+					      clks[i].flags,
+					      sys_base + clks[i].reg,
+					      clks[i].shift, 1, 0,
+					      &bm1880_clk_lock);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, clks[i].name);
-			goto err_clk;
+			return PTR_ERR(hw);
 		}
 
 		data->hw_data.hws[clks[i].id] = hw;
 	}
 
 	return 0;
-
-err_clk:
-	while (i--)
-		clk_hw_unregister_mux(data->hw_data.hws[clks[i].id]);
-
-	return PTR_ERR(hw);
 }
 
 static unsigned long bm1880_clk_div_recalc_rate(struct clk_hw *hw,
@@ -666,7 +657,8 @@ static const struct clk_ops bm1880_clk_div_ops = {
 	.set_rate = bm1880_clk_div_set_rate,
 };
 
-static struct clk_hw *bm1880_clk_register_div(struct bm1880_div_hw_clock *div_clk,
+static struct clk_hw *bm1880_clk_register_div(struct device *dev,
+					      struct bm1880_div_hw_clock *div_clk,
 					      void __iomem *sys_base)
 {
 	struct clk_hw *hw;
@@ -677,14 +669,15 @@ static struct clk_hw *bm1880_clk_register_div(struct bm1880_div_hw_clock *div_cl
 	div_clk->lock = &bm1880_clk_lock;
 
 	hw = &div_clk->hw;
-	err = clk_hw_register(NULL, hw);
+	err = devm_clk_hw_register(dev, hw);
 	if (err)
 		return ERR_PTR(err);
 
 	return hw;
 }
 
-static int bm1880_clk_register_divs(struct bm1880_div_hw_clock *clks,
+static int bm1880_clk_register_divs(struct device *dev,
+				    struct bm1880_div_hw_clock *clks,
 				    int num_clks,
 				    struct bm1880_clock_data *data)
 {
@@ -695,11 +688,11 @@ static int bm1880_clk_register_divs(struct bm1880_div_hw_clock *clks,
 	for (i = 0; i < num_clks; i++) {
 		struct bm1880_div_hw_clock *bm1880_clk = &clks[i];
 
-		hw = bm1880_clk_register_div(bm1880_clk, sys_base);
+		hw = bm1880_clk_register_div(dev, bm1880_clk, sys_base);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, bm1880_clk->div.name);
-			goto err_clk;
+			return PTR_ERR(hw);
 		}
 
 		id = clks[i].div.id;
@@ -707,15 +700,10 @@ static int bm1880_clk_register_divs(struct bm1880_div_hw_clock *clks,
 	}
 
 	return 0;
-
-err_clk:
-	while (i--)
-		clk_hw_unregister(data->hw_data.hws[clks[i].div.id]);
-
-	return PTR_ERR(hw);
 }
 
-static int bm1880_clk_register_gate(const struct bm1880_gate_clock *clks,
+static int bm1880_clk_register_gate(struct device *dev,
+				    const struct bm1880_gate_clock *clks,
 				    int num_clks,
 				    struct bm1880_clock_data *data)
 {
@@ -724,31 +712,31 @@ static int bm1880_clk_register_gate(const struct bm1880_gate_clock *clks,
 	int i;
 
 	for (i = 0; i < num_clks; i++) {
-		hw = clk_hw_register_gate(NULL, clks[i].name,
-					  clks[i].parent,
-					  clks[i].flags,
-					  sys_base + clks[i].gate_reg,
-					  clks[i].gate_shift, 0,
-					  &bm1880_clk_lock);
+		hw = devm_clk_hw_register_gate(dev, clks[i].name,
+					       clks[i].parent,
+					       clks[i].flags,
+					       sys_base + clks[i].gate_reg,
+					       clks[i].gate_shift, 0,
+					       &bm1880_clk_lock);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, clks[i].name);
-			goto err_clk;
+			return PTR_ERR(hw);
 		}
 
 		data->hw_data.hws[clks[i].id] = hw;
 	}
 
 	return 0;
+}
 
-err_clk:
-	while (i--)
-		clk_hw_unregister_gate(data->hw_data.hws[clks[i].id]);
-
-	return PTR_ERR(hw);
+static void bm1880_clk_unregister_composite(void *hw)
+{
+	clk_hw_unregister_composite(hw);
 }
 
-static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_clock *clks,
+static struct clk_hw *bm1880_clk_register_composite(struct device *dev,
+						    struct bm1880_composite_clock *clks,
 						    void __iomem *sys_base)
 {
 	struct clk_hw *hw;
@@ -763,7 +751,7 @@ static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_cloc
 	int ret;
 
 	if (clks->mux_shift >= 0) {
-		mux = kzalloc_obj(*mux);
+		mux = devm_kzalloc_obj(dev, *mux);
 		if (!mux)
 			return ERR_PTR(-ENOMEM);
 
@@ -783,11 +771,9 @@ static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_cloc
 	}
 
 	if (clks->gate_shift >= 0) {
-		gate = kzalloc_obj(*gate);
-		if (!gate) {
-			ret = -ENOMEM;
-			goto err_out;
-		}
+		gate = devm_kzalloc_obj(dev, *gate);
+		if (!gate)
+			return ERR_PTR(-ENOMEM);
 
 		gate->reg = sys_base + clks->gate_reg;
 		gate->bit_idx = clks->gate_shift;
@@ -798,11 +784,9 @@ static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_cloc
 	}
 
 	if (clks->div_shift >= 0) {
-		div_hws = kzalloc_obj(*div_hws);
-		if (!div_hws) {
-			ret = -ENOMEM;
-			goto err_out;
-		}
+		div_hws = devm_kzalloc_obj(dev, *div_hws);
+		if (!div_hws)
+			return ERR_PTR(-ENOMEM);
 
 		div_hws->base = sys_base;
 		div_hws->div.reg = clks->div_reg;
@@ -818,27 +802,22 @@ static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_cloc
 		div_ops = &bm1880_clk_div_ops;
 	}
 
-	hw = clk_hw_register_composite(NULL, clks->name, parent_names,
+	hw = clk_hw_register_composite(dev, clks->name, parent_names,
 				       num_parents, mux_hw, mux_ops, div_hw,
 				       div_ops, gate_hw, gate_ops,
 				       clks->flags);
+	if (IS_ERR(hw))
+		return hw;
 
-	if (IS_ERR(hw)) {
-		ret = PTR_ERR(hw);
-		goto err_out;
-	}
+	ret = devm_add_action_or_reset(dev, bm1880_clk_unregister_composite, hw);
+	if (ret)
+		return ERR_PTR(ret);
 
 	return hw;
-
-err_out:
-	kfree(div_hws);
-	kfree(gate);
-	kfree(mux);
-
-	return ERR_PTR(ret);
 }
 
-static int bm1880_clk_register_composites(struct bm1880_composite_clock *clks,
+static int bm1880_clk_register_composites(struct device *dev,
+					  struct bm1880_composite_clock *clks,
 					  int num_clks,
 					  struct bm1880_clock_data *data)
 {
@@ -849,23 +828,17 @@ static int bm1880_clk_register_composites(struct bm1880_composite_clock *clks,
 	for (i = 0; i < num_clks; i++) {
 		struct bm1880_composite_clock *bm1880_clk = &clks[i];
 
-		hw = bm1880_clk_register_composite(bm1880_clk, sys_base);
+		hw = bm1880_clk_register_composite(dev, bm1880_clk, sys_base);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, bm1880_clk->name);
-			goto err_clk;
+			return PTR_ERR(hw);
 		}
 
 		data->hw_data.hws[clks[i].id] = hw;
 	}
 
 	return 0;
-
-err_clk:
-	while (i--)
-		clk_hw_unregister_composite(data->hw_data.hws[clks[i].id]);
-
-	return PTR_ERR(hw);
 }
 
 static int bm1880_clk_probe(struct platform_device *pdev)
@@ -873,7 +846,7 @@ static int bm1880_clk_probe(struct platform_device *pdev)
 	struct bm1880_clock_data *clk_data;
 	void __iomem *pll_base, *sys_base;
 	struct device *dev = &pdev->dev;
-	int num_clks, i;
+	int num_clks, i, ret;
 
 	pll_base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(pll_base))
@@ -901,25 +874,35 @@ static int bm1880_clk_probe(struct platform_device *pdev)
 
 	clk_data->hw_data.num = num_clks;
 
-	bm1880_clk_register_plls(bm1880_pll_clks,
-				 ARRAY_SIZE(bm1880_pll_clks),
-				 clk_data);
-
-	bm1880_clk_register_divs(bm1880_div_clks,
-				 ARRAY_SIZE(bm1880_div_clks),
-				 clk_data);
-
-	bm1880_clk_register_mux(bm1880_mux_clks,
-				ARRAY_SIZE(bm1880_mux_clks),
-				clk_data);
-
-	bm1880_clk_register_composites(bm1880_composite_clks,
-				       ARRAY_SIZE(bm1880_composite_clks),
+	ret = bm1880_clk_register_plls(dev, bm1880_pll_clks,
+				       ARRAY_SIZE(bm1880_pll_clks),
 				       clk_data);
+	if (ret)
+		return ret;
 
-	bm1880_clk_register_gate(bm1880_gate_clks,
-				 ARRAY_SIZE(bm1880_gate_clks),
-				 clk_data);
+	ret = bm1880_clk_register_divs(dev, bm1880_div_clks,
+				       ARRAY_SIZE(bm1880_div_clks),
+				       clk_data);
+	if (ret)
+		return ret;
+
+	ret = bm1880_clk_register_mux(dev, bm1880_mux_clks,
+				      ARRAY_SIZE(bm1880_mux_clks),
+				      clk_data);
+	if (ret)
+		return ret;
+
+	ret = bm1880_clk_register_composites(dev, bm1880_composite_clks,
+					     ARRAY_SIZE(bm1880_composite_clks),
+					     clk_data);
+	if (ret)
+		return ret;
+
+	ret = bm1880_clk_register_gate(dev, bm1880_gate_clks,
+				       ARRAY_SIZE(bm1880_gate_clks),
+				       clk_data);
+	if (ret)
+		return ret;
 
 	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
 				      &clk_data->hw_data);

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0


