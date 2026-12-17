Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D3A606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0e0k3s16;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgdCuodB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eMxJ+ZMXq/DTlatyJRO6CPIkVkpmdBbiiF9qbOXjlnM=; b=0e0k3s16/O48b2UFKYl6fmQhaN
	1fNBOxQjD+B/SeOPX/YGUzSZkZzA/Tq7RnJoI6033v0oAr+qXG4nMPVEoqYW+IF8VIEKMyCrl/WqA
	hz5iBNi0KYkQdtmiTMQLWo21PBzmuX/Yxo7WR98B8nhi2NElCTtp5s5kl9Uu6IQomQEDCPWsteVCP
	3MNGuF2oH0GljaoSewYjhrcYPxVU7RCSCPyIOCZpE9eVybZTbktBQiCUFdG97k/QSrr4pvm5JRclr
	cUuG6R+kEuRSwulKidEOOrXrerXgS+8K0idEigpTRjAsZZIp8ttI3CrTkcgxntgIufPXshzsd0dRm
	/jtEwggA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG9g-000000005iV-26Wf;
	Thu, 17 Dec 2026 18:24:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG9L-000000005QB-1RCJ;
	Thu, 17 Dec 2026 18:24:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C2D7661FA8;
	Thu, 17 Dec 2026 18:24:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531858;
	b=yMaf8JiZr0Bar74Yieh11michyYB+BtCiy1E5GaYDbVtngiIFByxZvNMbuW9LMKGAZ35
	 AzmcNj5bYaIbg6VKQtSitzgFBw2AoKLo4ePtm8G/iRBJ/HHOAXhqBkm9XDe/TCOecBtDg
	 bs1pmZTzSUs1OuZvLULYrdrriZAnWoKMQB17Xh9ZTOCVadtKXlJ9F8Rw7UolD6qW9AsVF
	 dxj0D8pgxKSmuYC0VFqNbZR5+loRysK07sz3hRQUMlwweIxYeq+fMAHIZsmdc8dNKXfx0
	 zeyczEJJHAAdrTrj6hCms0D2TaQPItWBEtTWBKI8K2L0Bnz7KsCszHtlr6aiWoakM7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531858;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eMxJ+ZMXq/DTlatyJRO6CPIkVkpmdBbiiF9qbOXjlnM=;
	b=GNnefwNE68ahoVVxgBd7voOyojiu4dg8yj0XZQfmkPLlbAfbh52ZYzuO9R+VYEQ5+HJX
	 HyYw8GgRGm9Cb1kW8Jt1cO1TVtxnmjsc1u6F3Xiqek83KTeu63z84qUD6yryfI/oy1d4a
	 ps1fE+v/MccsDbNJ0zHLxhXjbXALYWtNf0NE/WVNjnYq4qitmQrfmrk5CssVqRdbJGnnL
	 4mzMiCxoWfH1PmZm9Ap8vMriVM6F9TQn8ju/T1nRem0cFX+xiCdi2Zwy/ladz5ezTnR1s
	 01zvjAjhr3tg119ZQ/b9j6dW0pH25DpiBjwrO2v3LpD+eGFUHShPbCIwuuooba+Acuw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2A981F000DA;
	Thu, 17 Dec 2026 18:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531858;
	bh=eMxJ+ZMXq/DTlatyJRO6CPIkVkpmdBbiiF9qbOXjlnM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mgdCuodBtpiM2jkOBlBpXWFXuJGc/TfQFYFOQgccY0ELtWtORuBMLFcCJDUqcDVni
	 On3OV3IbNV+kWpnHi+OKBQ+5PXZazeqkKx/4dNQAR5iq4UTGKslVRDI/KUnBVkXknn
	 YlKEpMWQh3antsN/0PAmfWQeY50hX1K1ekfBuvaU1FXuargr3vrsVXzrHjroT15YyT
	 wP3B9JBEOouPzTINbr0lU2qgor96A1y4nCiVsc0dZ7KBJLwTmLtVqCHeShaOciBeRz
	 TCy30jPqNG/rjJCOB6bfRDf4QMrXRijIieYweQjx41btZE4uf6UGD3HghvIJx7Ea4p
	 tbE+pcqzvYObw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 33878411E7;
	Thu, 17 Dec 2026 18:24:17 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Thu, 17 Dec 2026 19:23:55 +0100
Subject: [PATCH RFT v3 06/11] clk: meson: gxbb: enable rate setting for
 vid_pll_div
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-aml_pll_clock-v3-6-a4a73d5a8d9a@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1633;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=kpHeoGq3FPpBPN9SyvA8my8ncudyme5z/TQSDpVjR+8=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxom3V+91fDZyOOB5YdOPjTPfSR1+uH1rfk774TXik
 22+3uGe2lHKwiDGxSArpsjSP9fyxLvLR8983aOeAjOHlQlkCAMXpwBMhCGI4X94XY/3KZ6N7ufe
 zrjCui6bec087Uezbq+8fzH/mWr7CcalDH9lDOccuRXrpOctXLBJ+UTNtC734AnGqz95nLW7cY/
 VdwcTAA==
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
 drivers/clk/meson/gxbb.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 10ffcbb72b2b..cd3bc460e042 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1969,6 +1969,11 @@ static struct clk_regmap gxbb_vid_pll_div = {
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
@@ -1977,7 +1982,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 	},
 	.hw.init = &(struct clk_init_data) {
 		.name = "vid_pll_div",
-		.ops = &meson_vid_pll_div_ro_ops,
+		.ops = &meson_vid_pll_div_ops,
 		.parent_data = &(const struct clk_parent_data) {
 			/*
 			 * Note:
@@ -1990,7 +1995,8 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_OPS_PARENT_ENABLE |
+			 CLK_SET_RATE_GATE,
 	},
 };
 

-- 
2.56.1



