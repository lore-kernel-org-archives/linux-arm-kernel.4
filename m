Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA16E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t3xQNEgu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odpjAsiY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6CNQxASRxEmKG8v2C6apNpSfi7VIUt6WIo37DSh3Q/0=; b=t3xQNEguJtClEIt6sSlUEcL19J
	iNA+ptocjK+SsJ5Qceq5G77eiRfbay5K4nOaby2gzj+8Nu0Wy+WT3/9wruuO2W7DIO2ZRjJjO2DlT
	feP8umWWl1VBLG735KZfX/a7ePJcU/OvFP+Ffs0g/qxgr/ysOBz6c+lmWwCLK5h07J3I6hDgYNFit
	W+XGrA4TVgQXVH+f27VRXGbX89DcSZYbTATJNzWjtelGQVuhfy2DgrXrYLGt3fbktFFDqpL9f9unt
	4GcnCffmKCT5AXfjxc1OvO8iSBT/+2LkWVz3NrUiFpLJPqe3nNRV9ZcQj1XM0ohZc2qsss3mB5pT/
	3wSwOGqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6qT-0000000BZ54-0vdq;
	Tue, 22 Dec 2026 20:52:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6pF-0000000BXuL-48Ym;
	Tue, 22 Dec 2026 20:51:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B94374086B;
	Tue, 22 Dec 2026 20:51:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972673;
	b=so2+77pIue2CVkz0VwE9v6ACSJ4C6GbENUy2XiLllRSxwZFwSOYp4LSp1UqG0Xx1mR4n
	 2oX6a3ZcigIcY+9PgDrCcA1n++NErRWMx9dwcXV8NPuwf6McXbfx0FWyxT7k1uWsRXWo0
	 nsZKfIefIYqvx7x3MvrU95fXSVkSCqHt219lANKnwuD8TglAWtGqhHDRLKZTpItjMEVFl
	 7Xo4xfVsvUFtoh8yeCXqsEcEMw/tG/3PtjibdWNi10QWNexJNZWNZm4bV7n7hH4jZikaR
	 fGsHEPnbnOIgx43XnsCKSpVv65xoxlLAyzOG4hdZoSefX51tdX2y8qsF+HXg4Y/voYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972673;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6CNQxASRxEmKG8v2C6apNpSfi7VIUt6WIo37DSh3Q/0=;
	b=Bij93y+H1NiMEu7fgMSod9FqlwCnv/FdhIHeWc9bIBw699L1AqQZs75YQ0xl3+frrW4K
	 7ECIj6zB0VZf8x6GvDCUGQCIATKblZ+c7LkcC6zX2e7r8WrEidtRlLrZKAOFHxWnXh75C
	 IaUPxAyD95yC+C2FxGC7s+KrrEGX2WS7E7fuKapogxGPdE3Z0lZ5zo0JvLmKaEklK0u5/
	 o3t5mBUYztXWJvoo2PskOQim0OAwPZX+D5MdUamt4tu+JOraYvOtCy1xJzPcKNFVPOec8
	 ATjpRfeaqpqED1gvCR5bGdjfm6DSl+SMpq9FHtYryHL/gYMdGj5ZAbQowCyr8BKOtYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 74BCB1F008B3;
	Tue, 22 Dec 2026 20:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972673;
	bh=6CNQxASRxEmKG8v2C6apNpSfi7VIUt6WIo37DSh3Q/0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=odpjAsiY+GbFpRr0KbcoHXTZRQSZzRYPw85yDtRHrzLs0UEjH2Lz9J/n2tljRbvaR
	 1Psul16wSSA+kK9pdz0f5YGFebo7NPPI+u/hGkzT1nZrZ5BInSYPGOIO0lH87IYf5B
	 I0IMTAQPQimbcAvazDMZsNmjtXWeze+NnIkNkZ+wnukoaoxZM+Y2t/Z7die531UiH/
	 bokehXIePZfQaK/Hvljo7D9sK612nD/qijAHeKLMGWfHsAypMAcLdocp2dW9XW4AeJ
	 vUN4EY8OyCR7ZActvZSt7dfIm1xesAiBn//kVEJhd1gLp2Fu7my0tIpa61YfIjAatg
	 418nSPq/nxtZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EFA3156AE2;
	Tue, 22 Dec 2026 20:51:11 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:18 +0100
Subject: [PATCH RFT v4 06/13] clk: meson: gxbb: enable rate setting for
 vid_pll_div
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-aml_pll_clock-v4-6-ea35e7707803@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2133;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=WK2IfkRW5NanDdU+FxBgMVZfmBDEWFjL8Qt5tFlikB8=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWoy2CSzd+SvPgyrHYptD1XLLjlBi7Dp+k157o4+Xv4
 mLPeUd1lLIwiHExyIopsvTPtTzx7vLRM1/3qKfAzGFlAhnCwMUpABPZocPwV+zz3VX3F9U4bPFg
 rlup2f/9nealy3Oifa9wVnwVahP70c3IcCTrvl/x//U6Zmyhj3/ecNj8aPbqN5ruqzuPs4i83zQ
 pjAMA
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

Now that `meson_vid_pll_div_ops` supports rate configuration, switch
`gxbb_vid_pll_div` from read-only to read-write clock operations.

Add the `preset` bitfield definition in `HHI_VID_PLL_CLK_DIV` and drop
`CLK_SET_RATE_PARENT` so the video PLL divider can adjust its ratio
independently of its parent clock.

Add CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_GATE to make sure vid_pll is
disabled and its "hdmi_pll" parent is enabled.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 4d692c28f452..b23aa413ba9a 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1974,6 +1974,11 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.shift   = 0,
 			.width   = 15,
 		},
+		.preset = {
+			.reg_off = HHI_VID_PLL_CLK_DIV,
+			.shift   = 15,
+			.width   = 1,
+		},
 		.sel = {
 			.reg_off = HHI_VID_PLL_CLK_DIV,
 			.shift   = 16,
@@ -1982,7 +1987,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 	},
 	.hw.init = &(struct clk_init_data) {
 		.name = "vid_pll_div",
-		.ops = &meson_vid_pll_div_ro_ops,
+		.ops = &meson_vid_pll_div_ops,
 		.parent_data = &(const struct clk_parent_data) {
 			/*
 			 * Note:
@@ -1995,7 +2000,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_GATE,
 	},
 };
 
@@ -2016,6 +2021,7 @@ static struct clk_regmap gxbb_vid_pll_sel = {
 		.offset = HHI_VID_PLL_CLK_DIV,
 		.mask = 0x1,
 		.shift = 18,
+		.flags = CLK_MUX_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "vid_pll_sel",
@@ -2026,7 +2032,7 @@ static struct clk_regmap gxbb_vid_pll_sel = {
 		 */
 		.parent_data = gxbb_vid_pll_parents,
 		.num_parents = ARRAY_SIZE(gxbb_vid_pll_parents),
-		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1



