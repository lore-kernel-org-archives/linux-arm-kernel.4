Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBBB606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ivnw3mN0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXTL3q2B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MImsRmyEL7EMqjBT42wzExy6lsndaLV/k/5U8uyygII=; b=ivnw3mN0vw7S+E
	BNfEAzQtXxYAjVJzLPbo7nxdEqS7heJFgltkgg5ygfBP7oGE1Z6RwtH2k2SszE5VywA6Frp16AK65
	5dp567MtcRj+Hgo/wryo8aUJwQm84CCyLHBCHz3QDW07juyXxHDvjysvbonRTzkBcmouMbArY/qy3
	Xw0zQ1FNpk4/K5HpOHO6OHqNit/cFpH90JAZnrFoEYxQrtBlEH0MGH81E36Qzb6rqlU+3/haOh63r
	ayRn+AH2e7VNaz61sRf4ZbYrDgzkS8TfhaVjKNrbcjKKV8CbqAPrRtm1oxhwB+PlRvU//Lw2CLemI
	SBYqKP/TJ3T7ijjLbl7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0S-00000006Yew-2rUw;
	Mon, 07 Dec 2026 16:56:04 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0Q-00000006Ycy-0R4R
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:03 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4aa5833c263so2669690f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662560; x=1797267360; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MImsRmyEL7EMqjBT42wzExy6lsndaLV/k/5U8uyygII=;
        b=kXTL3q2B2UNlPvjJWAhdirc5wHytHosVI00vWtdhcw170bEw4fheTS3BZN6t30BeS6
         obyxgjkr8+iBdoBki37evZJrsbPLIu1B8f9auBd2fwZ4zI37KQ9pRJOK5qu3rhl2LKpz
         RVAhlj98Hipbu8xV3+OSFXXiE89B2RxDvLFbIMS8PWFIu+8DrZK0r9KjdZ0UzClxvX8g
         WI+AL1e1uQyWhoAwH8j0GZRpKKhW545zAiYhtaKa0Tl3Z2hXtj1nttkmuGmpNP6QpWOX
         bty++ZA940KztuKQzR8+YwYJpL3GhUnAgKYlaQOZLR/Sr1eNC2xA/eYKGCbdZylXFDU9
         xkmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662560; x=1797267360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MImsRmyEL7EMqjBT42wzExy6lsndaLV/k/5U8uyygII=;
        b=1eUmWQFjLvb+zj35VFtGuOPlj1lCkMy2DixHsl63G9ItgNtrN55HrrycuV464XiJ2G
         XI/hD8feOFYJZ7z2EJyo9+w/Tp0fXmAekSp4S7JRf9DbQKIzlgAn5w0vB6ivtrwznZKo
         1UA/rBEDJ7s6HB5O6S8qYuDBUI9tLEXUg3ETri2qWB5br6dRUeIz/BVjQGLkCOVLJArq
         5qMuP1xSmjDw4nkLqGr2ufklsz0W0GiCiZoev4LCwZa9mIGQek5sJgyqgWo6M7Ps+EzM
         64kmagcPnJcgkgLrClSqMAL266t9p/Hrw8j51vVxnAtAHxBUxsFlsomLqruLCCuFnitu
         M0zg==
X-Forwarded-Encrypted: i=1; AL+hErGr2vmjZVs7AY7bxpuPZA6AoIFSHfidA4JUKIHLoKQghhucP3YEi232lD2zq21ztOZbtcEkILBH1nNj86uCDTwo@lists.infradead.org
X-Gm-Message-State: AB4q+uG82NTNAc3NA+qmOH7WFYrnnspR8WvMcY7tGpOyYubvmHaKE51A
	ynvtm72Z4abriP9wGUpo1Cf/ZISwQ0HXvLCV7VpkUVzfzB4dxevSeIWx
X-Gm-Gg: AZFdTZfpy9Gy8m8sV/QkGza9RrQR30VwjpJmFsoIwFlPv8/PZiX7uilbekWOMuOMVGN
	AnpfmQO2IdgHwiiRmKFKdGvfylHGKREdftHxg3T3a0GRi7qVApmrIOnRjRH0l/wr/FQrzIHs949
	p4DCmvdNxwRPiCD+UiNKOMb4igV+8PlvI8+PliQjLQ8fq8s3wqkuWkEWXcGdbtdikY80baczM7p
	tT68qN/Y3PoBE2mvlt0o31GzB9cKmBoBZq68DTAYp3TBmG5wBXRTUo66R45KrxkeYq1QFr833df
	rNxXUB2VdPW46n+mClBE8W70jppTVniqNvSeqH9/NDd+vMdD4SoofcDD+aQmYNZ//7fufoicoM5
	K2Y/Su1Ea9y2iBDwelA0A3PjfiG8mLG/omdl9kMxH0X8sdGEe51aMKz1ZIuXTWqjNOSDY7mtCTs
	P7yCrdzSyA/MhzDmyDfRW5ncrFuk08yKYh5nrDz/PGbuO2kAyWr7Gx0XaBsXhP+VgUtECpwNHRZ
	x/fv+uRNptiGFuXNtFlMttFtqyt8TtuPLu1z7+J4DGm5cXWWmTe8zRLMY4/w9r/JjoVHlyak7Lh
	wDTrVkrMZHttYcU8Mlt6Gvtx7FuiMaqIm9UDT/wjx9edKuH32bibftYeaPe408B3QPT5W1VU
X-Received: by 2002:a5d:5f51:0:b0:48e:69ff:ba36 with SMTP id ffacd0b85a97d-4d1ea1d4b6emr21175782f8f.28.1796662560382;
        Mon, 07 Dec 2026 08:56:00 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:00 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:49 +0300
Subject: [PATCH 01/19] clk: mediatek: pll: Add ops for PLLs voted through
 HWV
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-1-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_085602_237676_1B19B34C 
X-CRM114-Status: GOOD (  25.87  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On MT6895 some PLLs are shared with other masters in the SoC and are
switched by the hardware voter (HWV): each master sets or clears its
own bit in the voting registers and the HWV keeps the PLL running as
long as any vote is set. Writing CON0 directly would stop the PLL under
the other users.

Add mtk_pll_hwv_ops for such PLLs. The HWV regmap is taken from the
"mediatek,hardware-voter" property, as for the MT8196 HWV muxes.

The HWV has to finish the previous transaction before it takes a new
vote: a CLR written while a SET is still running sometimes left SET_STA
stuck, so wait for DONE first.

After the write, poll the SET register, which reads back the current
votes, until it shows the new vote, as the vendor driver does. This
also makes sure that the write has reached the HWV before DONE is
checked. DONE drops and SET_STA or CLR_STA rise at the write, even when
the request is queued behind another PLL's transaction, and stay so
until the request is complete. Unlike the vendor driver, which waits
100 us before checking that a CLR is complete, the ops therefore need
no delay: in 60 prepare/unprepare pairs issued back to back on MT6895,
with up to two other PLL transactions queued in front, nothing changed
after the ack.

Enabling also waits for the CON0 enable bit; disabling does not, since
another master may keep the PLL on.

A SET takes about 33 us and a CLR about 10-13 us on MT6895, and a
request queued behind others waits for them as well (up to about 60 us
seen), so the ops sleep while polling, in prepare/unprepare, rather than
spinning in enable/disable like the HWV muxes.

There is no set_rate: the other masters running from the PLL would not
know about the change.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/clk-pll.c   | 101 ++++++++++++++++++++++++++++++++++++++-
 drivers/clk/mediatek/clk-pll.h   |  26 +++++++++-
 drivers/clk/mediatek/clk-pllfh.c |   2 +-
 3 files changed, 125 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/mediatek/clk-pll.c b/drivers/clk/mediatek/clk-pll.c
index f32b9145f256..2319da08498a 100644
--- a/drivers/clk/mediatek/clk-pll.c
+++ b/drivers/clk/mediatek/clk-pll.c
@@ -13,12 +13,17 @@
 #include <linux/module.h>
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
+#include <linux/regmap.h>
 #include <linux/slab.h>
 
+#include "clk-mtk.h"
 #include "clk-pll.h"
 
 #define MHZ			(1000 * 1000)
 
+#define MTK_WAIT_HWV_PLL_DONE_US	1000
+#define MTK_WAIT_HWV_PLL_SLEEP_US	10
+
 #define REG_CON0		0
 #define REG_CON1		4
 
@@ -377,6 +382,77 @@ static void mtk_pll_unprepare_fenc_setclr(struct clk_hw *hw)
 	writel(BIT(pll->data->pll_en_bit), pll->en_clr_addr);
 }
 
+static bool mtk_pll_hwv_done(struct clk_hw *hw, bool enable)
+{
+	struct mtk_clk_pll *pll = to_mtk_clk_pll(hw);
+	u32 mask = BIT(pll->data->hwv_bit);
+
+	if (regmap_test_bits(pll->regmap_hwv, pll->data->hwv_regs->done_ofs,
+			     mask) <= 0)
+		return false;
+
+	if (regmap_test_bits(pll->regmap_hwv,
+			     enable ? pll->data->hwv_regs->set_sta_ofs :
+				      pll->data->hwv_regs->clr_sta_ofs,
+			     mask) != 0)
+		return false;
+
+	return !enable || (readl(pll->en_addr) & BIT(pll->data->pll_en_bit));
+}
+
+static int mtk_pll_hwv_set_en(struct clk_hw *hw, bool enable)
+{
+	struct mtk_clk_pll *pll = to_mtk_clk_pll(hw);
+	u32 mask = BIT(pll->data->hwv_bit);
+	bool done;
+	u32 val;
+	int ret;
+
+	/* A request issued while one is still running may hang the HWV. */
+	ret = regmap_read_poll_timeout(pll->regmap_hwv,
+				       pll->data->hwv_regs->done_ofs, val,
+				       val & mask, MTK_WAIT_HWV_PLL_SLEEP_US,
+				       MTK_WAIT_HWV_PLL_DONE_US);
+	if (ret)
+		return ret;
+
+	regmap_write(pll->regmap_hwv,
+		     enable ? pll->data->hwv_regs->set_ofs :
+			      pll->data->hwv_regs->clr_ofs,
+		     mask);
+
+	/*
+	 * Both SET and CLR read back the current vote mask, so poll SET for
+	 * the vote to be taken (or dropped) before trusting DONE.
+	 */
+	ret = regmap_read_poll_timeout(pll->regmap_hwv,
+				       pll->data->hwv_regs->set_ofs, val,
+				       !!(val & mask) == enable,
+				       MTK_WAIT_HWV_PLL_SLEEP_US,
+				       MTK_WAIT_HWV_PLL_DONE_US);
+	if (ret)
+		return ret;
+
+	return read_poll_timeout(mtk_pll_hwv_done, done, done,
+				 MTK_WAIT_HWV_PLL_SLEEP_US,
+				 MTK_WAIT_HWV_PLL_DONE_US, false, hw, enable);
+}
+
+static int mtk_pll_hwv_prepare(struct clk_hw *hw)
+{
+	return mtk_pll_hwv_set_en(hw, true);
+}
+
+static void mtk_pll_hwv_unprepare(struct clk_hw *hw)
+{
+	mtk_pll_hwv_set_en(hw, false);
+}
+
+static bool mtk_pll_uses_hwv(const struct clk_ops *ops)
+{
+	return ops == &mtk_pll_hwv_ops;
+}
+
 const struct clk_ops mtk_pll_ops = {
 	.is_prepared	= mtk_pll_is_prepared,
 	.prepare	= mtk_pll_prepare,
@@ -406,6 +482,14 @@ const struct clk_ops mtk_pll_fenc_setclr_ops = {
 };
 EXPORT_SYMBOL_GPL(mtk_pll_fenc_setclr_ops);
 
+const struct clk_ops mtk_pll_hwv_ops = {
+	.is_prepared	= mtk_pll_is_prepared,
+	.prepare	= mtk_pll_hwv_prepare,
+	.unprepare	= mtk_pll_hwv_unprepare,
+	.recalc_rate	= mtk_pll_recalc_rate,
+};
+EXPORT_SYMBOL_GPL(mtk_pll_hwv_ops);
+
 struct clk_hw *mtk_clk_register_pll_ops(struct mtk_clk_pll *pll,
 					const struct mtk_pll_data *data,
 					void __iomem *base,
@@ -462,6 +546,11 @@ struct clk_hw *mtk_clk_register_pll_ops(struct mtk_clk_pll *pll,
 		init.parent_names = &parent_name;
 	init.num_parents = 1;
 
+	if (mtk_pll_uses_hwv(init.ops) && !pll->regmap_hwv)
+		return dev_err_ptr_probe(
+			pll->dev, -ENXIO,
+			"regmap not found for hardware voter clocks\n");
+
 	ret = clk_hw_register(pll->dev, &pll->hw);
 
 	if (ret)
@@ -472,7 +561,8 @@ struct clk_hw *mtk_clk_register_pll_ops(struct mtk_clk_pll *pll,
 
 struct clk_hw *mtk_clk_register_pll(struct device *dev,
 				    const struct mtk_pll_data *data,
-				    void __iomem *base)
+				    void __iomem *base,
+				    struct regmap *regmap_hwv)
 {
 	struct mtk_clk_pll *pll;
 	struct clk_hw *hw;
@@ -483,6 +573,7 @@ struct clk_hw *mtk_clk_register_pll(struct device *dev,
 		return ERR_PTR(-ENOMEM);
 
 	pll->dev = dev;
+	pll->regmap_hwv = regmap_hwv;
 
 	hw = mtk_clk_register_pll_ops(pll, data, base, pll_ops);
 	if (IS_ERR(hw))
@@ -511,6 +602,12 @@ int mtk_clk_register_plls(struct device *dev,
 	void __iomem *base;
 	int i;
 	struct clk_hw *hw;
+	struct regmap *regmap_hwv;
+
+	regmap_hwv = mtk_clk_get_hwv_regmap(dev->of_node);
+	if (IS_ERR(regmap_hwv))
+		return dev_err_probe(dev, PTR_ERR(regmap_hwv),
+				     "Cannot find hardware voter regmap\n");
 
 	base = of_iomap(dev->of_node, 0);
 	if (!base) {
@@ -527,7 +624,7 @@ int mtk_clk_register_plls(struct device *dev,
 			continue;
 		}
 
-		hw = mtk_clk_register_pll(dev, pll, base);
+		hw = mtk_clk_register_pll(dev, pll, base, regmap_hwv);
 
 		if (IS_ERR(hw)) {
 			pr_err("Failed to register clk %s: %pe\n", pll->name,
diff --git a/drivers/clk/mediatek/clk-pll.h b/drivers/clk/mediatek/clk-pll.h
index 296bed073290..19f015264fbc 100644
--- a/drivers/clk/mediatek/clk-pll.h
+++ b/drivers/clk/mediatek/clk-pll.h
@@ -11,12 +11,31 @@
 #include <linux/types.h>
 
 struct device;
+struct regmap;
 
 struct mtk_pll_div_table {
 	u32 div;
 	unsigned long freq;
 };
 
+/**
+ * struct mtk_pll_hwv_regs - hardware voter (HWV) registers of a PLL
+ * @set_ofs:     write to vote for the PLL; reads back the current votes
+ * @clr_ofs:     write to drop the vote; reads back the current votes
+ * @done_ofs:    set when the voter has no transaction running for the PLL
+ * @set_sta_ofs: set while a vote is still being applied
+ * @clr_sta_ofs: set while a dropped vote is still being applied
+ *
+ * Each register has one bit per PLL voted through it.
+ */
+struct mtk_pll_hwv_regs {
+	u32 set_ofs;
+	u32 clr_ofs;
+	u32 done_ofs;
+	u32 set_sta_ofs;
+	u32 clr_sta_ofs;
+};
+
 #define HAVE_RST_BAR	BIT(0)
 #define PLL_AO		BIT(1)
 #define PLL_PARENT_EN	BIT(2)
@@ -55,6 +74,8 @@ struct mtk_pll_data {
 	u8 pll_en_bit; /* Assume 0, indicates BIT(0) by default */
 	u8 pcw_chg_bit;
 	u8 fenc_sta_bit;
+	const struct mtk_pll_hwv_regs *hwv_regs; /* NULL without HWV */
+	u8 hwv_bit;
 };
 
 /*
@@ -82,6 +103,7 @@ struct mtk_clk_pll {
 	void __iomem	*rst_bar_set_addr;
 	void __iomem	*rst_bar_clr_addr;
 	const struct mtk_pll_data *data;
+	struct regmap *regmap_hwv;
 };
 
 int mtk_clk_register_plls(struct device *dev, const struct mtk_pll_data *plls,
@@ -93,6 +115,7 @@ void mtk_clk_unregister_plls(const struct mtk_pll_data *plls, int num_plls,
 extern const struct clk_ops mtk_pll_ops;
 extern const struct clk_ops mtk_pll_fenc_setclr_ops;
 extern const struct clk_ops mtk_pll_setclr_ops;
+extern const struct clk_ops mtk_pll_hwv_ops;
 
 static inline struct mtk_clk_pll *to_mtk_clk_pll(struct clk_hw *hw)
 {
@@ -123,7 +146,8 @@ struct clk_hw *mtk_clk_register_pll_ops(struct mtk_clk_pll *pll,
 					const struct clk_ops *pll_ops);
 struct clk_hw *mtk_clk_register_pll(struct device *dev,
 				    const struct mtk_pll_data *data,
-				    void __iomem *base);
+				    void __iomem *base,
+				    struct regmap *regmap_hwv);
 void mtk_clk_unregister_pll(struct clk_hw *hw);
 
 __iomem void *mtk_clk_pll_get_base(struct clk_hw *hw,
diff --git a/drivers/clk/mediatek/clk-pllfh.c b/drivers/clk/mediatek/clk-pllfh.c
index ae56d4ad66dc..0d27515936c7 100644
--- a/drivers/clk/mediatek/clk-pllfh.c
+++ b/drivers/clk/mediatek/clk-pllfh.c
@@ -288,7 +288,7 @@ int mtk_clk_register_pllfhs(struct device *dev, const u8 *fhctl_node,
 		if (use_fhctl)
 			hw = mtk_clk_register_pllfh(dev, pll, pllfh, base);
 		else
-			hw = mtk_clk_register_pll(dev, pll, base);
+			hw = mtk_clk_register_pll(dev, pll, base, NULL);
 
 		if (IS_ERR(hw)) {
 			pr_err("Failed to register %s clk %s: %ld\n",

-- 
2.56.1


