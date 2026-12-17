Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12AF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y8Oq6XUL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtbrHNF5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uSzoEWcpg6tu6O2lqRhoAgbNBjnGT1ZX+PrgvhdrnH0=; b=y8Oq6XULR3+80x/uVYHpSYODkO
	3zSBClxluOnqeZGg36ryfN96LKUw7f1Y89FEeZBmiLmPOMJFahiSLuT4s7TXBT6hoLI+87XYws0vm
	b/HFeuWJuGmAK7ySJdRHyAo5I4MkJ86tIRzv/Ix5HdLgljxElCXf6K00ecTaxw3nutsdVh1VD4Zlf
	+Oew5c4bKz1q97KJ2oWiYZyI9byc77jx6qcs2gMZ63L/JQm7sO/9h1RcwgjR+s+PvDmlcxkBX05kW
	owtIfU360eACgbWYAgC+bHQ0Zl/AqraP0g1nZh03PryqqZiVCiN3tMUEVMO0jg6CKyL5Q+cYfGQHl
	j8L6sh+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG9L-000000005QZ-1t1b;
	Thu, 17 Dec 2026 18:24:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG9J-000000005PB-3Kc9;
	Thu, 17 Dec 2026 18:24:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C37740842;
	Thu, 17 Dec 2026 18:24:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531857;
	b=anY6jUh5DQocyoSG9YaN7de0eMRub3ce/p2ua7vqnChabrun3y/FN735DtMF/UApcEXn
	 M7wEGMQfsbbxz+2hQCcBJS/K16/RBQ5JFXkp+tmWBHxsjCeG7LeOHWlTnc4VvcgmetyWp
	 cFKWZCD8bQP4QQ4U1cycEvO0iqMygJAF71Z8zp5JfRHWc8euIsl9Yjd3Jeuz0elsiD/KI
	 xPSmT3EDEwufdfDOH/wEWotScCfyH9t0oQN1IZvuXLLdXCK/mwWYW2SK9V6iJ5qeXJwdj
	 KH16XFfTqNWLYavqHMvR3AUwVv4ZOcstHABMR4o15QCE9YucIrGHYpFyrVSDpZxjh0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531857;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uSzoEWcpg6tu6O2lqRhoAgbNBjnGT1ZX+PrgvhdrnH0=;
	b=WQMC/a8nO1pf+FjNwz/zfXSbkzJEk4ZSiqp3yzLtrF1cQUCv0hnZkSuMsDiGwK2MsO6t
	 Q2oa5hl8GGphzJ14UXmOtfK2gBrlXv31ELNoW7S9bSPCGa4iVYLL20jNjmZIJtoq5OYIo
	 6/CPcEqIwhPq+D1SXstNLu0py86+m9pka+m6tcSIMYCn+npHJVTdcW92n+SySQhjQ1tk1
	 DMAfrfgUzfwrnkWR/r0ylb3hwlOmRPxmaAiitG9OjDmu25QS/aLR56rIb+l0K/9z/57ai
	 TnQaZZtQeYD/IiZYXaj8Wj8wC4MxLffQPun8mX0OCXCOVFr3byFqy6v8TLWS62s4NYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AFC991F000DB;
	Thu, 17 Dec 2026 18:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531857;
	bh=uSzoEWcpg6tu6O2lqRhoAgbNBjnGT1ZX+PrgvhdrnH0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MtbrHNF5bhYnXgxmYqssHVsqhG/nLguASHU/WZrqvv6NA4tHyQZF1QQcPxfyw+K3A
	 ng6jvhWLZizfuSqRGO+3dFY4l1cwAnemDjEMPopb3QQu1EUlzvCctbMAiQlsG6mwRP
	 TsACdfsE7bytUQ4yBK0eyGMdM86C20XNaAEVH7b167D6jLMCs9hq3QwAnEQOktk99z
	 G9gi7oYUd8XjAxRq5D9lnvmM4c3IlcwZ8ymcc9b+Z6MaFELD9ff1hAtlZK5IhzM66m
	 pQusfkQeJxMh13tfLzy3Z9Y0TfTvRIs1JkILPa7JE7JiuHATjN6c5PVY1hX791vgFy
	 Ur3Y5Ri2BAbzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3EF78411D7;
	Thu, 17 Dec 2026 18:24:16 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Thu, 17 Dec 2026 19:23:51 +0100
Subject: [PATCH RFT v3 02/11] clk: meson: pll: add support for fractional
 mode enable bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-aml_pll_clock-v3-2-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
In-Reply-To: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2292;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=otgYA8WBQoepNDAGwJWS5sRk/xJ3JQDXifiip8LBOHg=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxpHHESFz3mUJbr/nofM08SbjBrXXMdcl/SwzDmj5R
 WX1PXrTUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAExklQsjw4W5/w6tdHOsC7h/
 cImR2vubjIncG+0ulu1fsqXn2aK3LPEM/9S3azHt8+sT/uuafa1z7gPTuc1vmMJ13lnyuS7WfVC
 rzQgA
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Some Amlogic PLLs require an explicit enable bit to be set when the
fractional divider is used.

Add a new `frac_mode` parameter to `struct meson_clk_pll_data` and
update `meson_clk_pll_set_rate()` to set or clear it depending on
whether the calculated `frac` value is non-zero.

Take frac_mode into account in meson_clk_pll_recalc_rate():
ignore the frac field when frac_mode is present and cleared.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/clk-pll.c | 15 +++++++++++----
 drivers/clk/meson/clk-pll.h |  1 +
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index c7ef84c8a23f..72092e477c69 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -74,13 +74,17 @@ static unsigned long meson_clk_pll_recalc_rate(struct clk_hw *hw,
 {
 	struct clk_regmap *clk = to_clk_regmap(hw);
 	struct meson_clk_pll_data *pll = meson_clk_pll_data(clk);
-	unsigned int m, frac;
+	unsigned int m, frac = 0;
 
 	m = meson_parm_read(clk->map, &pll->m);
 
-	frac = MESON_PARM_APPLICABLE(&pll->frac) ?
-		meson_parm_read(clk->map, &pll->frac) :
-		0;
+	if (MESON_PARM_APPLICABLE(&pll->frac)) {
+		frac = meson_parm_read(clk->map, &pll->frac);
+
+		if (MESON_PARM_APPLICABLE(&pll->frac_mode) &&
+		    !meson_parm_read(clk->map, &pll->frac_mode))
+			frac = 0;
+	}
 
 	return __pll_params_to_rate(parent_rate, m, frac, pll);
 }
@@ -490,6 +494,9 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 	if (MESON_PARM_APPLICABLE(&pll->frac)) {
 		frac = __pll_params_with_frac(rate, parent_rate, m, pll);
 		meson_parm_write(clk->map, &pll->frac, frac);
+
+		if (MESON_PARM_APPLICABLE(&pll->frac_mode))
+			meson_parm_write(clk->map, &pll->frac_mode, !!frac);
 	}
 
 	/* If the pll is stopped, bail out now */
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 1100bd795056..c8ca0a037413 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -24,6 +24,7 @@ struct meson_clk_pll_data {
 	struct parm en;
 	struct parm m;
 	struct parm frac;
+	struct parm frac_mode;
 	struct parm l;
 	struct parm rst;
 	struct parm current_en;

-- 
2.56.1



