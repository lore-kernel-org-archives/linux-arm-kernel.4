Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC3A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZDLx49qd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iG252tKU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8FS+P1oxREx0CxX71qtpqnXMJF0JQkV94wNkTDl7E78=; b=ZDLx49qdn7nKdPF+vFtSFnWvR5
	Ab21lEsfNNBRtoODDKAyeD5nswAo4wk9xLLnn1VWQGdm7/lDS4iRToXTWflgy80v1M64lm0PATks2
	IhiOa+U9JwTbhrSKcRqmLCLpqsSz2kKEzRQ349jeEARrZtAbqpQeCWrGiMwYTD5wi4D70wnn0OUjm
	qfep2OZm87xn8hay7AdJcgNSG0jqImql3LfsP+A2Bh9Rpbb10/snYovfNLf1yMxfWSnNyhmJcFZ4k
	BgifXbthNq2TdlUuws5ngVOQkeClE1GC8Cn4+7hoIx75ToFpQx+gnoHEA4IgInl8GHKTxO4bTVg5Y
	vfEC7MAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6qT-0000000BZ4p-0Ell;
	Tue, 22 Dec 2026 20:52:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6pF-0000000BXuE-3NyI;
	Tue, 22 Dec 2026 20:51:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8AE2B4434E;
	Tue, 22 Dec 2026 20:51:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972673;
	b=m3wsIV4nVNxErTQSxxGnl5rb7qahH7x0hjcHWVIBbVjmHF02hfBIk+z7jIjdwnXpG/vk
	 EhpW9Vpz45hDgOCu6Y+vA1HeVRnbCDSzvgOzYBOnV8M5+mOmYiLhTRg8VBRLRCc3LH4vW
	 4nHBITmzaOOmETI1l4Jdh+62eElLOg1w+w8+q1N617UByzfU1TpHgE6q3TGZjpGbzu80W
	 AnRYojZ9olNyYBy9+XdnWJV/qQno0ErZyBze4QHkGSh9tBXCDQoMo55PeCzy0k1HWFOWv
	 oVbOEHfeznwHsVOO433EKwxbr2UXlv4s70VJzEPgCwMQgPb0cDCBfGLfWWtGZYKO0bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972673;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8FS+P1oxREx0CxX71qtpqnXMJF0JQkV94wNkTDl7E78=;
	b=qxibXUtOwi0hDwxRw2lZ6oi9FZe/qg3eQqtw7Pbd24LkCoT+iwgaERSIDI/ZkKdhfje8
	 DCNWWO6dsxCLlRoflJFgPrq+VRZLtECoMJ3JYydXfo3ZafvQk9c0u9uF2iSfBvCF2lj6l
	 Bcmh63VLgHYxbTRgXBA0Q1LkjQ/mVxhr7If1U60xbWGJW+SpxOjLYl4TACLpVgxQCHSE4
	 +GrTEBmvII4Pri+8AthAnHYX1m7AvO2rHykKSUEdmTf0V5elX/awV9IgSSInAU1TohpVt
	 kSnG4OFIv0c7ZKGTVPbvZPHByWrrnFsxdFnGIiGgpLbQClulPOmhGwzBhKbCgJ2ajeg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4D3DC1F000DA;
	Tue, 22 Dec 2026 20:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972673;
	bh=8FS+P1oxREx0CxX71qtpqnXMJF0JQkV94wNkTDl7E78=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iG252tKURte2eRftZV/FMbTtAtFVL0/VSs+WStD2lTN96/nbF9CC+1aGmM+mWpvLh
	 YTtJMSXfo6x+ioxtdgICMabZr88lCalbsdCKvfK4mh9atVETOYMOKCFv9xcI4nryCu
	 p5b7jyQ4hmCunztNJ6O8IgLC10Ls5rwz6wGSykejVFAkBbJJUJL/IREN4xitdBjx1e
	 0Hz8r/2RW46Wg4jtgQf38DPY4WJ8ugmtK3uXSzYsCx7a4H1mM6WkA7UDQZ3WM+8hl7
	 gPahV45u1iK6OS0SS9m/iAQJJOPgEIqZ+NbqwqPRBvHM1vvFU8LvCFYn6kgtLoZYhp
	 7OaiwppOdYT1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC28D56ADE;
	Tue, 22 Dec 2026 20:51:11 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:17 +0100
Subject: [PATCH RFT v4 05/13] clk: meson: gxbb: enable rate setting for GXL
 HDMI PLL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-aml_pll_clock-v4-5-ea35e7707803@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4392;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=jUUjVEkh80GLOPBUz1xijS8VRmU7Q8lq7S20fdIUaJo=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWo833ZZZaLL8l9u2pftv8vWsKT5Ueu2FZPEVObptV7
 eOjnTv2dZSyMIhxMciKKbL0z7U88e7y0TNf96inwMxhZQIZwsDFKQATcZVm+CsUNEXXWsL27+7M
 d9r73bbs8t1xXfixxYwDLR93aD7ud5VnZJhX61K+Y0rUj3aZaKeJArYFjbste4r/lqVulBYIr7+
 fyg4A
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

Like GXBB, the GXL HDMI PLL and its output dividers are currently
registered with read-only operations.

Configure the multiplier range, initialization register sequence, and
switch it along with the `gxl_hdmi_pll_od`, `gxl_hdmi_pll_od2`, and
`gxl_hdmi_pll` dividers from read-only to read-write clock ops.

Also drop `CLK_SET_RATE_PARENT` from the output dividers so they can
scale independently without always propagating rate changes up to the
DCO.

Now that init_regs is set, meson_clk_pll_init() resets the PLL and
rewrites HHI_HDMI_PLL_CNTL2..6 when the clock controller probes.

The bootloader may have already enabled the HDMI PLL, in which case the
display it set up keeps running until the display driver takes over.
Resetting the PLL at probe time would interrupt it.

Set CLK_MESON_PLL_NOINIT_ENABLED so that a PLL found enabled at probe
time is left untouched, and init_regs is only applied when it is off.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 37 +++++++++++++++++++++++++++++--------
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 9ed33ca9e96f..4d692c28f452 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -325,6 +325,19 @@ static struct clk_regmap gxl_hdmi_prediv = {
 	},
 };
 
+static const struct pll_mult_range gxl_hdmi_pll_mult_range = {
+	.min = 106,
+	.max = 247,
+};
+
+static const struct reg_sequence gxl_hdmi_pll_init_regs[] = {
+	{ .reg = HHI_HDMI_PLL_CNTL2, .def = 0x800cb000 },
+	{ .reg = HHI_HDMI_PLL_CNTL3, .def = 0x860f30c4 },
+	{ .reg = HHI_HDMI_PLL_CNTL4, .def = 0x0c8e0000 },
+	{ .reg = HHI_HDMI_PLL_CNTL5, .def = 0x001fa729 },
+	{ .reg = HHI_HDMI_PLL_CNTL6, .def = 0x01a31500 },
+};
+
 static struct clk_regmap gxl_hdmi_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -358,10 +371,15 @@ static struct clk_regmap gxl_hdmi_pll_dco = {
 			.shift   = 28,
 			.width   = 1,
 		},
+		.range = &gxl_hdmi_pll_mult_range,
+		.init_regs = gxl_hdmi_pll_init_regs,
+		.init_count = ARRAY_SIZE(gxl_hdmi_pll_init_regs),
+		.flags = CLK_MESON_PLL_ROUND_CLOSEST |
+			 CLK_MESON_PLL_NOINIT_ENABLED,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
-		.ops = &meson_clk_pll_ro_ops,
+		.ops = &meson_clk_pll_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxl_hdmi_prediv.hw
 		},
@@ -370,7 +388,7 @@ static struct clk_regmap gxl_hdmi_pll_dco = {
 		 * Display directly handle hdmi pll registers ATM, we need
 		 * NOCACHE to keep our view of the clock as accurate as possible
 		 */
-		.flags = CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
 	},
 };
 
@@ -446,15 +464,16 @@ static struct clk_regmap gxl_hdmi_pll_od = {
 		.shift = 21,
 		.width = 2,
 		.table = gxl_hdmi_pll_od_div_table,
+		.flags = CLK_DIVIDER_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxl_hdmi_pll_dco.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -464,15 +483,16 @@ static struct clk_regmap gxl_hdmi_pll_od2 = {
 		.shift = 23,
 		.width = 2,
 		.table = gxl_hdmi_pll_od_div_table,
+		.flags = CLK_DIVIDER_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od2",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxl_hdmi_pll_od.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -482,15 +502,16 @@ static struct clk_regmap gxl_hdmi_pll = {
 		.shift = 19,
 		.width = 2,
 		.table = gxl_hdmi_pll_od_div_table,
+		.flags = CLK_DIVIDER_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxl_hdmi_pll_od2.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1



