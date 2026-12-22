Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0BB606A698
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s5ZWO9UC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLxP2P6v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=57MZhBaRA1Qo99iXl3ekl2yTEekNnOHU/cTNFbBI+8w=; b=s5ZWO9UCwzmW8+1bSgDUZrB/8u
	csV4woAqJwqD+Y/cMmKS4n0fbjHRwD1eRg/d8POxJdfPk+ArLSv+em7GOzTr3T+n3HmXjcvJgSvUc
	Zw+b2CwL34T4iyEGzn3AFcZ6mIynn1GMuUSdwvlXvBYZRSvMbTxFICWPmSpWHuqTz0Qn4nAHUjdiO
	3oDLXYIV1JvTPTbogR7ELMxwUTyT0FeBv/cjNxQhwaGBzcp5IjstyVkPkz7BZcHQwy+qk359vRBFC
	SbubfnfbvjvMVgL2N/ngBoe033vpP8d/+uqqjFmj4S1QeH0xDKKfExVODkOYzyWe9U2D62NSdHyHh
	lnWQtZ/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6pH-0000000BXwA-0gWx;
	Tue, 22 Dec 2026 20:51:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6pF-0000000BXtQ-1DJ4;
	Tue, 22 Dec 2026 20:51:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC5E0444D3;
	Tue, 22 Dec 2026 20:51:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972672;
	b=f63EdEx17yduvG1TFapjav1lVCgJAiXkTf+pjn9F+PmStqsG0WgAlQ2MpRiQH93lYkMG
	 oBIqBF30f2s0IQdBeh7E5HtehGl3/XEJAjVvpVL3ICHFa1R7jiPyWRnBd7KoYDSrd0e6Y
	 8OjOX5+rUNiN19PpYlHQ4erB5tIZiq1F6egVgkIsYkB9CjlJfxrHVQkpZUAJ05wuKgGIx
	 gsD0xrxHRWHuGa0ZOXCdGdlEdUkk4PNG6MTDgn3OrG81/n1oDCK1BsRcoAjrmQSR3mBkg
	 Uvw1A39XNEI4kkMZtan6Lx837zwmrZrvDX7wljfxGIXx6o6JzM5Lm1/xkc+eWrq6NMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972672;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=57MZhBaRA1Qo99iXl3ekl2yTEekNnOHU/cTNFbBI+8w=;
	b=ARIeqM594xwqZIr2JjhkI0XbU3mfhMcGotVdcUR/NZjGhvx6sq7wDMcdI9GbdHDkTCPw
	 kgzlRk5PfmwO2RhPdUvCu3ZWv4cJEJLEtHPgHvzQPviS6v6h6U6ap/XMRoP86DQ1n1vke
	 VROnLwqUh5p631cCm0kYrKx1VX1VPGR1QHwkRSnmt35s4jeaUjNjsm/4N4acV5DfujMjv
	 NfjCmOUnHFlUrpEeDofF+Cei/cFF97bmo6sZY57nN8u7+E2ACbd8M7Az7vBFFgyR0bwfC
	 CCsj47PVL/Zs5MQ8D+w5uagiDUi0g2rnAP6UF2XLaopZm7XRLKJi3trHqcFswvqYOng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A5CC01F000DD;
	Tue, 22 Dec 2026 20:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972672;
	bh=57MZhBaRA1Qo99iXl3ekl2yTEekNnOHU/cTNFbBI+8w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cLxP2P6vCLpPp+lpOrYxAleQxHxrCHcJaCKlmLGBW6RGq8l3YdCgn5x96GLEsfOQ+
	 UbQN1V3fJ4BCDNWFmh1srJdXDSVeI6x1W/txgXmBPsMOz2cU+G5OY5eYG2Rr4lwNRE
	 De7SUSxJffI60odOjwVJ/1THJf61eFAFeGwT3L97uOel0N6Cj3XFh38eVCz2PgtP2F
	 1t74WxTdTsg+hgHOy701QaZ9xKp5fEmBbRtB+C8T2/NKWD7j3d7JwtLhcH5HsYhAZU
	 aaHmzOD+3oV2tUXppfLY01RlV9BUm2QsJRZXK+N6U55jAEYn3s2o+/vLoinj3S70QN
	 vKSQb9QOotHVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2F0D056AD6;
	Tue, 22 Dec 2026 20:51:11 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:15 +0100
Subject: [PATCH RFT v4 03/13] clk: meson: vid-pll-div: add set_rate and
 determine_rate support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-aml_pll_clock-v4-3-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
In-Reply-To: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4935;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=LPza1cn7JGvHlhOYqih2TWScNgr+6G8qH+NmS3jgJxA=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWo417Zjn4dItOTZx2OzvI1PeKkKrs7ePzlF4cSF2xY
 9PjlsstHaUsDGJcDLJiiiz9cy1PvLt89MzXPeopMHNYmUCGMHBxCsBEKp8x/OHhiJyRPPOJc/QX
 xx1vP7C8OmL89dz2u7om/JVutYf0FnIz/OH0KNiV1MmreEzFyPXDlidv2jduntF/YNUPhZppu4x
 MP7MCAA==
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Currently, the Amlogic video PLL divider driver only provides read-only
clock operations (`meson_vid_pll_div_ro_ops`).

Add a `preset` parameter to `struct meson_vid_pll_div_data` and implement
`determine_rate()` and `set_rate()` callbacks to allow changing the
divider ratio at runtime. Export the new `meson_vid_pll_div_ops`
under the `CLK_MESON` namespace.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/vid-pll-div.c | 102 +++++++++++++++++++++++++++++++++++++++-
 drivers/clk/meson/vid-pll-div.h |   2 +
 2 files changed, 103 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-div.c
index 2a3cdbe6d86a..961c6ad733b8 100644
--- a/drivers/clk/meson/vid-pll-div.c
+++ b/drivers/clk/meson/vid-pll-div.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/clk-provider.h>
+#include <linux/delay.h>
 #include <linux/module.h>
 
 #include "clk-regmap.h"
@@ -72,6 +73,13 @@ static const struct vid_pll_div *_get_table_val(unsigned int shift_val,
 	return NULL;
 }
 
+static unsigned long vid_pll_div_calc_rate(unsigned long parent_rate,
+					   const struct vid_pll_div *div)
+{
+	return DIV_ROUND_UP_ULL((u64)parent_rate * div->multiplier,
+				div->divider);
+}
+
 static unsigned long meson_vid_pll_div_recalc_rate(struct clk_hw *hw,
 						   unsigned long parent_rate)
 {
@@ -86,9 +94,101 @@ static unsigned long meson_vid_pll_div_recalc_rate(struct clk_hw *hw,
 		return 0;
 	}
 
-	return DIV_ROUND_UP_ULL(parent_rate * div->multiplier, div->divider);
+	return vid_pll_div_calc_rate(parent_rate, div);
+}
+
+static int meson_vid_pll_div_determine_rate(struct clk_hw *hw,
+					    struct clk_rate_request *req)
+{
+	const struct vid_pll_div *div, *best = NULL;
+	unsigned long best_rate = 0, rate;
+	unsigned long best_diff = ULONG_MAX, diff;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
+		div = &vid_pll_div_table[i];
+		rate = vid_pll_div_calc_rate(req->best_parent_rate, div);
+		if (rate < req->min_rate || rate > req->max_rate)
+			continue;
+		diff = abs_diff(rate, req->rate);
+		if (!best || diff < best_diff) {
+			best_diff = diff;
+			best = div;
+			best_rate = rate;
+		}
+	}
+
+	if (!best)
+		return -EINVAL;
+
+	req->rate = best_rate;
+	return 0;
 }
 
+static const struct vid_pll_div *meson_vid_pll_div_get_div(unsigned long rate,
+							    unsigned long parent_rate)
+{
+	const struct vid_pll_div *div;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
+		div = &vid_pll_div_table[i];
+
+		if (vid_pll_div_calc_rate(parent_rate, div) == rate)
+			return div;
+	}
+
+	return NULL;
+}
+
+static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long rate,
+				      unsigned long parent_rate)
+{
+	struct clk_regmap *clk = to_clk_regmap(hw);
+	struct meson_vid_pll_div_data *pll_div = meson_vid_pll_div_data(clk);
+	const struct vid_pll_div *div = meson_vid_pll_div_get_div(rate, parent_rate);
+
+	if (!div)
+		return -EINVAL;
+
+	/*
+	 * preset = 1 loads bits [14:0] into the cyclic shifter,
+	 * preset = 0 runs it.
+	 * First load an all-zero pattern to hold the output low
+	 * during reconfiguration.
+	 */
+	meson_parm_write(clk->map, &pll_div->sel, 0);
+	meson_parm_write(clk->map, &pll_div->val, 0);
+
+	if (MESON_PARM_APPLICABLE(&pll_div->preset)) {
+		meson_parm_write(clk->map, &pll_div->preset, 1);
+		usleep_range(10, 20);
+		meson_parm_write(clk->map, &pll_div->preset, 0);
+		usleep_range(10, 20);
+	}
+
+	/* Program the new sel and val, then load them and start the shifter */
+	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
+	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
+
+	if (MESON_PARM_APPLICABLE(&pll_div->preset)) {
+		meson_parm_write(clk->map, &pll_div->preset, 1);
+		usleep_range(10, 20);
+		meson_parm_write(clk->map, &pll_div->preset, 0);
+		usleep_range(10, 20);
+	}
+
+	return 0;
+}
+
+const struct clk_ops meson_vid_pll_div_ops = {
+	.init		= clk_regmap_init,
+	.recalc_rate	= meson_vid_pll_div_recalc_rate,
+	.determine_rate	= meson_vid_pll_div_determine_rate,
+	.set_rate	= meson_vid_pll_div_set_rate,
+};
+EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ops, "CLK_MESON");
+
 const struct clk_ops meson_vid_pll_div_ro_ops = {
 	.init		= clk_regmap_init,
 	.recalc_rate	= meson_vid_pll_div_recalc_rate,
diff --git a/drivers/clk/meson/vid-pll-div.h b/drivers/clk/meson/vid-pll-div.h
index c0128e33ccf9..297d05302dad 100644
--- a/drivers/clk/meson/vid-pll-div.h
+++ b/drivers/clk/meson/vid-pll-div.h
@@ -12,9 +12,11 @@
 
 struct meson_vid_pll_div_data {
 	struct parm val;
+	struct parm preset;
 	struct parm sel;
 };
 
+extern const struct clk_ops meson_vid_pll_div_ops;
 extern const struct clk_ops meson_vid_pll_div_ro_ops;
 
 #endif /* __MESON_VID_PLL_DIV_H */

-- 
2.56.1



