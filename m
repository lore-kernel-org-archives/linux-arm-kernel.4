Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24072606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rKFxaiNq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/oeIQce
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z4ARcMyEw7ec8jOJgFcHzYvfYqgUca7+KukF/DSLfQg=; b=rKFxaiNqDN9mBGtvZ6ae4UMe/X
	tEcF6nKwHOAaOopcDoGa8gPEa1hCBf17f7fIb5YQtclg+5OoYZJTtPA6L3LrYyyjnUqlgNGXEVgCr
	UDj/sYanyBYu1HxS3QisSs6OQfQIwQjE+6nGSgtT4Kt2y4T6bpXG5+hEABWR0t8RTmR1rZUFhjgqE
	SJGqlNlMl981F8BqYzr5yK7lN5Qp1fhC+w7G0e7AwUMMEqSHJCPKzelD847bFsYRjkFhG0KAvLVgI
	yUFIg0kMU3+dFhQqyMgua3W0he5ZdIYhl0/PFWWkcFWNV+CuH2Abg9r6lZ45tl1XJsOS4USZDiton
	Wp0L7qmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgh6g-0000000EzTa-3tWf;
	Thu, 24 Dec 2026 11:35:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgh6U-0000000EzNF-24uX;
	Thu, 24 Dec 2026 11:35:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2DC804499C;
	Thu, 24 Dec 2026 11:35:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798112126;
	b=ppxCuBgRajQdQLES27sa7Oe6SsVl3oQOiae4GrUnNrN2e/8aVF0L6wRYcd0tRYzrm2mE
	 RAyz4/8Vn3IPiqGPPdrCxRV9sJZbx7TPcwyUwWygtCuuhwmpCMLuGc8TEdJzowop7XD+O
	 FTiK3dWrnfjXhC5hKBd5jQTdNe8F5gwBU3QJBUlD6Et3OdWn0UjzriKU+co9sWOVgkYcA
	 koYpvxWI5ac6SVJtLvyjX3t1pBXbWamozrCGPOfS3ub0bhXcvhMMZ1MVaABPJirvcsBT/
	 5vhXjxtno/ZGFJ9hMfq45sBBm6X9kAqIgE1BI2fSDlu18VZ5x+nR0sacfEw9sPvDJpw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798112126;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z4ARcMyEw7ec8jOJgFcHzYvfYqgUca7+KukF/DSLfQg=;
	b=0liXd6vKAOay66CE6M29aS0LhKbapVXUzSua0mnN426VTbhrHuY05pNNPB1NLhvaC340
	 /eSzP6KwOX3OuvKBf77P/ojOOgtNesStNJ6jBwJ39VSUATP3iir2BJ8+EXtuKMkoS5r+i
	 wBg/VKP7cQlwXsGmkeJUCuI1QS/BehAkqbiFJFragEt0I7JNvGrUgk8fxY6DyJj05t4Cr
	 LQYsTyy7s8hJvkpua6AqE4dturmFMd8aPKxJBpEOtedJuaPtHgsNioUXQsPt3wbPG49Bt
	 S8Wq346gK/xpcPo4f6jemC9TqgP7+qP8Z6vK+/NLCbX7RmjHb3DxhIzXDb5C1sv3hFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB21A1F000DD;
	Thu, 24 Dec 2026 11:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112126;
	bh=Z4ARcMyEw7ec8jOJgFcHzYvfYqgUca7+KukF/DSLfQg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N/oeIQceDWR9wZPEC9qouu2gvWJdZiwG7fVHmtGF6Sv95PmjVbdXio8i14yVzQNnQ
	 hIFzPspUQb78oBVb2b4LNQ2fqW9ExMtvFu6bP921IeH8A7xoe3fLFDVU60fqOrCzub
	 N/jgl5fxPv67EppSfzadWQeJ0a8ka7eq6XJyKX6shOTr80WOh64x2TSO8E5RwY2ND5
	 qvxEw607d8EnqjGQjymkpswV13JG/qnrRSdpenNYys+tlUXUfNQG1bLsnxAsDyLcut
	 ScdYNFgI7EPmIB+beGgLalPY8QpRPdpUY9a/zbZGUx2wBB4B/slDTtn+0N44R50QBQ
	 nTJC2SOWTjmcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B12F57500;
	Thu, 24 Dec 2026 11:35:24 +0000 (UTC)
From: Bobek Brzeczyszczykiewicz via B4 Relay <devnull+admin.roadbobek.com@kernel.org>
Date: Thu, 24 Dec 2026 22:36:33 +1100
Subject: [PATCH v4 2/3] phy: sun4i-usb: Assert PHY resets in
 sun4i_usb_phy_probe()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-usb-sunxi-reset-fix-v4-2-efb9ae349374@roadbobek.com>
References: <20261224-usb-sunxi-reset-fix-v4-0-efb9ae349374@roadbobek.com>
In-Reply-To: <20261224-usb-sunxi-reset-fix-v4-0-efb9ae349374@roadbobek.com>
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Felipe Balbi <balbi@ti.com>, 
 Hans de Goede <hansg@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Andre Przywara <andre.przywara@arm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, 
 Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112191; l=1976;
 i=admin@roadbobek.com; s=20261117; h=from:subject:message-id;
 bh=Jk67JGfwsiTmSjZoKbf36Sv7TFnLCu1BtW4YMaWyuNw=;
 b=2CcFySDXWFiMKtgQPgQ07yWiM6sR2LPjNrINIv88uOeuBAbVC1fM3RamLCRnbIzOZX9TvP44p
 WOg5VN41tuqA0MQyJHRzkiWHJhSq1Z/kzUL4AjSJN6X0W67ItN6/jA+
X-Developer-Key: i=admin@roadbobek.com; a=ed25519;
 pk=TcWSTwITMylwCZLYbw80sv2LQx1zButqiT90TFVvhas=
X-Endpoint-Received: by B4 Relay for admin@roadbobek.com/20261117 with
 auth_id=1548
X-Original-From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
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
Reply-To: admin@roadbobek.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>

When a bootloader initializes USB before booting Linux without first
tearing down the controller, phy->reset may already be deasserted when
Linux probes the USB PHY driver.

Because reset_control_deassert() alone is a no-op on an already
deasserted reset line, stale USB PHY state can persist across the
bootloader-to-kernel handoff. Asserting phy->reset inside
sun4i_usb_phy_init(), however, could disrupt active PHYs on SoCs with
needs_phy2_siddq (such as the Allwinner H616), where PHY0, PHY1, and
PHY3 depend on PHY2 remaining out of reset once enabled.

Assert all PHY resets in sun4i_usb_phy_probe() before registering the
PHY provider so every PHY starts from a clean reset state before any
consumer calls sun4i_usb_phy_init().

Tested on an Allwinner A33 Q8 tablet (Laser MID-786).

Fixes: ba4bdc9e1dc0 ("PHY: sunxi: Add driver for sunxi usb phy")
Signed-off-by: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index f26eed0db17e..0e9593b8de59 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -855,6 +855,23 @@ static int sun4i_usb_phy_probe(struct platform_device *pdev)
 	}
 	data->num_phys = i;
 
+	/*
+	 * Assert reset on each PHY before they get deasserted in
+	 * sun4i_usb_phy_init(), in case the bootloader left them active.
+	 */
+	for (i = 0; i < data->num_phys; i++) {
+		struct sun4i_usb_phy *phy = data->phys + i;
+
+		if (data->cfg->missing_phys & BIT(i))
+			continue;
+
+		ret = reset_control_assert(phy->reset);
+		if (ret) {
+			dev_err(dev, "Error asserting PHY reset: %d\n", ret);
+			return ret;
+		}
+	}
+
 	data->id_det_irq = gpiod_to_irq(data->id_det_gpio);
 	if (data->id_det_irq > 0) {
 		ret = devm_request_irq(dev, data->id_det_irq,

-- 
2.53.0



