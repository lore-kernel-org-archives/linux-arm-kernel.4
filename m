Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D553606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T2ZwpkLz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIa9o2Zy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vNhwRozsqHYqS4S2dCD9USo1aRRIDUmkO6jR7vN6JG8=; b=T2ZwpkLzf6lHDJRoNRNvKwxg1O
	MtYHQeFShsoWkjIsdnd+VfZIlHnJ7qcueJ43/1VJxDNdHdVFV9MZ7LTCwxRTQpjM3NBkjVu+HM1c1
	dtvCPcJiT6AKeE4hFzUs5kWv6NXlNhqWayN4OQwUvuQStFID6G+ZWEGXzuAsoe/sxAkHqjObi+EZj
	8DD9Gl5pYMZ/dh/fljjox4yLxgZiiK0ITusQTnOf0kCRdRB/cAx5OW58VgDcWzrlNT5UVNQcbmTl4
	ulzDYfkZfMRtYc+FB4xVZc9KXeGxgTxs0aWegs94c3Slzyji75/J7O0QOpHESQXhK4Xz4IL3elv+x
	lWAZrfXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG9t-0000000061O-3m7z;
	Thu, 17 Dec 2026 18:24:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG9M-000000005RZ-1pTC;
	Thu, 17 Dec 2026 18:24:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2FC4745B07;
	Thu, 17 Dec 2026 18:24:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531860;
	b=DRxtlC2nJtse++4v3mPyjkOAPDOXn9cRVLZeAVhRIOpIitYcCgELlbH8huuxdHldXINb
	 XIzGXbER9rcse4jYC9CgeWbRRojc25HZVQTYoO317Fi8oDrWaXJ2E4Ionj9YJCDATVbkj
	 tSdDUZ/2H3ECpLCT4eaanegs12wBAddHRLxxwOfWi17FQZY5/4SBP64JTmDXgonea7PlH
	 rdV4VF8bwj7DJOruPOwPWBibrJsNKvbLkLDV/wvVTj6q0jsRUCrXRL6QpzA4YTtZvvhn5
	 Prdcv0NrkKx2AVxtqG0B54o6ggj+aAKU9IwaezBfmZy91u1FJh6fc0R0XppiJxvnWDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531860;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vNhwRozsqHYqS4S2dCD9USo1aRRIDUmkO6jR7vN6JG8=;
	b=hlbsLlJR22rawdOpv66fJjiyfak2OuxhxxTbCW/NWKBlAtiWre3BjS6nkJ4YrU45zO3d
	 8jzPemcfo0wZLX10FhdMucLnP6FXOx2jcYvvSK0pomcF7VfF0iggAIfurhmXvB7iIDUWi
	 drfhu+PYtWOtxST4wgRqMTq+T5+07ZXfpU55H3biP5dhcFMztY2cJmv0t6fdlX6ftSNJ1
	 dx/EwsR5wvCsDdKmA3S8daS5ntXaMnI0n4s2y+d72unBWuqA8Tk5Hka8w1doCrMaRFtHe
	 KkNtKa0HOuU3dvkT8Uq1DFE3IiC3nHE/UbpngTrO2cfyG9j5842Uq1KPePIlfdDPeOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C38B31F008B4;
	Thu, 17 Dec 2026 18:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531860;
	bh=vNhwRozsqHYqS4S2dCD9USo1aRRIDUmkO6jR7vN6JG8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CIa9o2ZyERsojQalJ/lDH+aSM6stdjIRARHD+BzwIDvhz6BxpkkqBMPqYg3tOewKq
	 OSMlRiPy/J9xZgRAVaRqZrahjnKgQHgq0xt7gF8jO5IiJljIuZ20RhaogiK9FNvdQr
	 y5BCnHqSHL2S3LcrYBirEjcf/cOHOPvmmQwOZkkw5SF27uvb7PMPnSFUjZ/CerH2gc
	 /Fr+NnR5GZEnpICe7qrvOioLTcP0ctrvGQL0ZlyevCVb3V51P911wHHObr9pV06kuz
	 0+T9gZoOc6GmYtjmBcydmp/ecr3y8JAKb+LSIObJ1PJb3Y+82xM+jkrNiRnODWRNai
	 dI99F4onv1HBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5847D411F8;
	Thu, 17 Dec 2026 18:24:18 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Thu, 17 Dec 2026 19:24:00 +0100
Subject: [PATCH RFT v3 11/11] clk: meson: g12a: enable rate setting for
 vid_pll_div
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-aml_pll_clock-v3-11-a4a73d5a8d9a@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1533;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=klRMxQ4Pw+xxGeVMjHMaIMKh9FH83y6uhVGOyeUhCr8=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxtkPQRo8r15/XP2/r/2XquYjU61DHX0VxX+OWs5cv
 rX1WIJkRykLgxgXg6yYIkv/XMsT7y4fPfN1j3oKzBxWJpAhDFycAjCR/NOMDE/nbb1+Qt2/uMa+
 7suZZRxdQUpTVujqFm6/XvFiYhP3GX6G/5FZ3jU7/S692eCgWzHtXT/Xn91dwsf19x6ou3bmdEC
 hKS8A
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

Now that `meson_vid_pll_div_ops` supports rate configuration, switch
`gxbb_vid_pll_div` from read-only to read-write clock operations.

Add the `preset` bitfield definition in `HHI_VID_PLL_CLK_DIV` and drop
`CLK_SET_RATE_PARENT` so the video PLL divider can adjust its ratio
independently of its parent clock.

Add CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_GATE to make sure vid_pll is
disabled and its "hdmi_pll" parent is enabled.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/g12a.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index 9eb1fdb35b65..841199981acd 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -2906,6 +2906,11 @@ static struct clk_regmap g12a_vid_pll_div = {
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
@@ -2914,10 +2919,11 @@ static struct clk_regmap g12a_vid_pll_div = {
 	},
 	.hw.init = &(struct clk_init_data) {
 		.name = "vid_pll_div",
-		.ops = &meson_vid_pll_div_ro_ops,
+		.ops = &meson_vid_pll_div_ops,
 		.parent_hws = (const struct clk_hw *[]) { &g12a_hdmi_pll.hw },
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_OPS_PARENT_ENABLE |
+			 CLK_SET_RATE_GATE,
 	},
 };
 

-- 
2.56.1



