Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEFFB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A87+Y153;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBfeW65z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=; b=A87+Y153e8O6Sm
	/LB3lyMR9UbhVl8zcxz2Yz8BRwwTVChKlmFKXc1gyL73gQgRvDzUjVk9hBl3uUD1m1UbxL1oI1mXk
	+xTCYPac1i6LxgHy79vYKpjNivhtruKkjM/bbNcPEtsX9zBNumZnpAaQYLEujCijw1WnpO56pzyn5
	vdwlngDD9Ud+a3JdbJHXbZbOMTGt6oXMRs/yf+hGeMrTJa1Q7d7Bc6XKLDqHLiZ2nmtKhVeypekb5
	H1yOG+ljQBz/SYagpjxOPyDlwtXrlbFc3sAkYuSwXUv8fue6p+Tz3u45Mq8PXJF9cAhv3daN3bFf5
	DRSOB4JYVVOwVETtAZ7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhz-00000008BvC-2bxt;
	Mon, 21 Dec 2026 13:45:47 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhZ-00000008BRQ-36N9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:45:26 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-3282db206d3so10559975eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860721; x=1798465521; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=;
        b=vBfeW65zP6bty7eV8JE1fQytEeqVeVgm/CKfqjRD0clRlPN4T9opsPZltUi7u0Texv
         WIYlrho3slSyCW4Z0HXgCaMkbuXIWaWtImLc6ATKuP8gUwjlB9sifr/6Q1ASQ0141OOf
         /u+pAm7OOaLC17NlBQue5xMc6AiFHP2FGNezmmm2TtMiYFJ6lXX6tqkyXppNLnw1umlc
         ZTxgq4m9rxavCcH3x5Kf9rlIw655VdFFTp+glQLw9X4sQljoPkqpI3nUgJo6oRuCG+49
         /puze7yJPZ/RptjYPofBQF5YCF+gj7qRdHPQcW0pgXLnxqU89RSLRasGVOUeQbdayd2j
         vmtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860721; x=1798465521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=;
        b=e8iH6ICJMeZ/p13szOouKwZDLGbWs+7K9ulTPPCo/aTznDjIT84UFE9KzXtMym+Q5K
         wFo0ohFLRcUJRmTAs77bq7S7JP44wCmOsxQYxPk4XyTR5+7ORtz/JVh7ehNqeHqctvw2
         EpZKyTuLj5aaQf2tObA7nP6liWoeKfU/S1K3Tu43U6ydbo8wGVcTonWRKJO6J3zyadeH
         sSo2tpWBIrgWiOMwcCwOqnW1I27eQ9s5JhyZYVEez2l8ycFRspNbC7I9Q6RvivG6/8e1
         ao9bOzVtqsnQtC1QBWPjjZbRqCGJKF+x5/XFkhGmlJPRk+56gNGd71ivYpxozfqQRNPl
         /FYQ==
X-Forwarded-Encrypted: i=1; AL+hErERzcBDFHIZB4erXZhRlakQfsHvIRK22VZyMj+yW0ucxhGEI3ZGNNkYVVTH06dpPFt/A33oA6zS8ac0sPL+QxqL@lists.infradead.org
X-Gm-Message-State: AB4q+uFfvKCZTgUCYkNtuYNWYoqD6vLNZzm/KIzK+VmsXycmbvQdV0D8
	h1QkNM98taUzGxB4xwJn3XfBfvZVYCao3ra0aU4e8GaCXfReMd6NxBtp
X-Gm-Gg: AZFdTZc+z0K3dRRiZAq55PJbwq8xDAP446ukSlXdGDEDGJNp6q+KHVqY1oKh8W5hg97
	S+0hL3gHwktwvkMF1orqh3Qut0eo1N5Vkj76CX9nhLIjAmtZu2CLKAUMR++gOXnUwFIymk8lQdE
	9Hfo+TBQRhJ2z2V7RX/x0ek65FWWT7XCE2+b1DzzNhjQW0exs5Q8RHnCWjenLxFMcADt8yWq3q0
	yKe6DR+gTT3ixTYL4GO3A3RhhToVtBrCUm/h989D1frkvclvtF37kmRNnWOI7HWuzusXIGJzJo0
	yQM5je4rQyPzZjcvUdK3Ao8BsR4yIm18YNeDiIPkNs8xkdoQoJvTJ8qANMbnVOvjvbuIq4oi6Xt
	PnHySSTy9cNOLStt11iYloCG0heW3y0+2lVR3suVdwvk/eXeCYLc7W3deEbW1nVUzH4HjHoJgm3
	TvnL5rHB07ExIiBLb5BILnfqdAXuMh9rNdAxdHRVrD9TrIFDnbLhczqMwk13MOEUfuiqHshIrSB
	ZuarSbds5v0R1SKF9FeIG9QYPVDP/4QZEBQOq09bc8Bje6ZWjiz1gcQfs1CA/lpyt4LK9tnp7Oj
	iwg9jaBLeT+Zmf/QHNNjZRMlmmGXsJFIvKguTkX57wqBMg7d7uPBGezXFp5nHSs=
X-Received: by 2002:a05:7300:72cf:b0:38a:b4f3:1e48 with SMTP id 5a478bee46e88-38ab4f325b4mr5380990eec.2.1797860720909;
        Mon, 21 Dec 2026 05:45:20 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:20 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 15/18] clk: mediatek: Fix MT6797 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:43:59 +0900
Message-ID: <20261221134402.3672780-16-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054521_796989_8BA0F920 
X-CRM114-Status: GOOD (  10.79  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Migrating the MT6797 topckgen, infracfg and apmixedsys clock drivers to
the common probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing out-of-bounds registrations due to missing dummy
slots for ID 0 and several unimplemented clock IDs.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: 2114f670b8f7 ("clk: mediatek: mt6797: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt6797.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt6797.c b/drivers/clk/mediatek/clk-mt6797.c
index 1934420375e8..feffb90e1026 100644
--- a/drivers/clk/mediatek/clk-mt6797.c
+++ b/drivers/clk/mediatek/clk-mt6797.c
@@ -21,6 +21,11 @@
 
 static DEFINE_SPINLOCK(mt6797_clk_lock);
 
+static const struct mtk_gate top_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
+	GATE_DUMMY(CLK_TOP_MUX_MEM, "topck_mux_mem_dummy"),
+};
+
 static const struct mtk_fixed_factor top_fixed_divs[] = {
 	FACTOR(CLK_TOP_SYSPLL_CK, "syspll_ck", "mainpll", 1, 1),
 	FACTOR(CLK_TOP_SYSPLL_D2, "syspll_d2", "mainpll", 1, 2),
@@ -380,6 +385,8 @@ static const struct mtk_composite top_muxes[] = {
 };
 
 static const struct mtk_clk_desc topckgen_desc = {
+	.clks = top_clks,
+	.num_clks = ARRAY_SIZE(top_clks),
 	.factor_clks = top_fixed_divs,
 	.num_factor_clks = ARRAY_SIZE(top_fixed_divs),
 	.composite_clks = top_muxes,
@@ -427,6 +434,7 @@ static const struct mtk_gate_regs infra2_cg_regs = {
  * We mark them as critical as otherwise the system will hang after boot.
  */
 static const struct mtk_gate infra_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG0(CLK_INFRA_PMIC_TMR, "infra_pmic_tmr", "ulposc", 0),
 	GATE_ICG0(CLK_INFRA_PMIC_AP, "infra_pmic_ap", "pmicspi_sel", 1),
 	GATE_ICG0(CLK_INFRA_PMIC_MD, "infra_pmic_md", "pmicspi_sel", 2),
@@ -584,7 +592,13 @@ static const struct mtk_pll_data plls[] = {
 	    0x2B4, 4, 0x2BC, 0x2B8, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixedsys_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.1


