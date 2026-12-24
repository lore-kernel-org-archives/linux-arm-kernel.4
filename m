Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F88A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DmnquJBg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEoBhOUA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=op0saHtB19+3sgEC6weHO9Q43JK6rouUNr0WcAfWZwA=; b=DmnquJBglra/jC5+gyZmdUlKDh
	iPHAFARhgMOUfrTZFxvgR4U4w/sQJ7y7pw6HBU9b8VkLkJbp1l13sQsYBIoMA8oaqUGHfS36n4lOm
	RY464Fo7SNxj3rULF9dvQsILUpFC2msmY40oxBQ5wyHbr+D9e0vwT+5G8+2lei467O1PgQ4suJd2D
	DtZBGazGboQ9B11xqczYNQlXEZCwLRz4IifDtQONBNDwRFWfFezGLg6Q7qzE7z/uOcZaSpOoBgfgY
	LG6qaFf+3w8YEXGWQD/A5UG9pmHxMKtYhsh8gxLWtcAnzCHpgewImvDYE3cGYqYzZm8JoyFx48Vfl
	ityXXPHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgh6e-0000000EzSQ-3mgw;
	Thu, 24 Dec 2026 11:35:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgh6U-0000000EzND-1lWZ;
	Thu, 24 Dec 2026 11:35:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E867343B80;
	Thu, 24 Dec 2026 11:35:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798112125;
	b=0wMlZRrOE5kyMQXfxZhXMnsETIbrydKF+mO4yAjNaTE9GCx/+6pxL9z4zLV62HROQKcp
	 sxO/23YXP13mF6rv80HzPLsZJ/dRCjb8LpWkXLk4HhxvcIL2rt5cOgVg8+YMxd+1VZ6eu
	 gOgW/dbTmXEMsIfdqLstyyREfkPI5VRmlr9rsDmWdbwBk/PYw7dqZyTho2UpiYqGvkiKv
	 RYOrVWqivz6QaeZTiXMM+L2FXJGO4ndSQTksmcHToDOQPlVpNNElftz3T5IJ2QZpMyhkl
	 64CxrjhK0KfFPTA3lz0TzBNTMlBkPk5hJnuyn67FR7k7CxB69e9v9y+TAnWLwa0ZlMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798112125;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=op0saHtB19+3sgEC6weHO9Q43JK6rouUNr0WcAfWZwA=;
	b=qivUgeJPIzLu3kF7krAU+7feGgCleGZbtfpFn6hhY2SlG6muW3r+egLtkO4V0yBHpC7d
	 a0PqZlhgSPVxhYm6y7di8IIfgJus36QRZMMAUULOlL7/iQi5iwnbhKqvZ+ZwN6rkpMfEv
	 hNp55Nn6Tocgk3tv5VM9GV/NXlRSwlsnYXcawH+iYHr4DsJR1279WsFigyrb1NJPw/SFI
	 DRFG/HG9TSACWOK+tWk5W3mfr+va6AXdeCq9BvsWDkIhOVtnExizxT/WS/+Wi94W+8X0v
	 dURjNM/MgsHvH5tJW2bfTKtbeTYWsjKVAsFdgFEx6pSQ4NZxBRoXw9BueyD6h/ydF6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2FD271F000E4;
	Thu, 24 Dec 2026 11:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112125;
	bh=op0saHtB19+3sgEC6weHO9Q43JK6rouUNr0WcAfWZwA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iEoBhOUAxgviaDuJnEsX+fIF7p+8iBlNaoXOgpgyKkKujV7Ms2zpcBvbdsv79SRJo
	 gCFDfWp6Wy9Up4mcaS9t1KojC43MDFEi4JjzGzWxmmnhz3o9b2eULRabi9cmGzBS1e
	 LVNb1qCzLxdpgtPR6UpNtn4KUhUrXMutCwcynmU6rWhywKcBDDt1KcngT+uNZraMhK
	 MXn7k0ICxkhPpAP3PI3fLD51k5BvQ5daLQuwgPmR77WHo8j3yk9QYUbtw/huN7Xc3F
	 c8meV2rYSx9EB/tpBtjoiCEVmj2J4lg/ZLGaUQTSiXAfPO0DxmYACyAbiHydJiEO3Z
	 LMnJ43je9GLVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B19B157504;
	Thu, 24 Dec 2026 11:35:24 +0000 (UTC)
From: Bobek Brzeczyszczykiewicz via B4 Relay <devnull+admin.roadbobek.com@kernel.org>
Date: Thu, 24 Dec 2026 22:36:34 +1100
Subject: [PATCH v4 3/3] phy: sun4i-usb: Fix phy2->clk2 reference imbalance
 in sun4i_usb_phy_init()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-usb-sunxi-reset-fix-v4-3-efb9ae349374@roadbobek.com>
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
 Bobek Brzeczyszczykiewicz <admin@roadbobek.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112191; l=1226;
 i=admin@roadbobek.com; s=20261117; h=from:subject:message-id;
 bh=GLxa3Fjus1j6ZfHOPQlZuxkiaGTAMM5sFRXCFjcZrKs=;
 b=fNGLiqwaOXFOfWIYi92CkXwrB68kwN0Ck30uLqhVHK1e4hyyQWWlLeH6k9tbmOntKcGTbr9wF
 PHXHIneMVOWCCLpvrrvW2oc1O0yFnSuFbce6U0JlVitfZKd+6hx6Ufn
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

In sun4i_usb_phy_init(), the needs_phy2_siddq path enables phy2->clk2
to access the REG_HCI_PHY_CTL PMU register for PHY2, but then disables
phy->clk2 instead of phy2->clk2.

This leaks a prepare/enable reference on phy2->clk2 while prematurely
disabling phy->clk2, causing a clock disable/unprepare underflow when
sun4i_usb_phy_exit() later runs.

Disable and unprepare phy2->clk2 instead of phy->clk2.

Fixes: b45c6d80325b ("phy: sun4i-usb: Introduce port2 SIDDQ quirk")
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index 0e9593b8de59..be84c799237b 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -318,7 +318,7 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 			writel(val, phy2->pmu + REG_HCI_PHY_CTL);
 		}
 
-		clk_disable_unprepare(phy->clk2);
+		clk_disable_unprepare(phy2->clk2);
 	}
 
 	if (phy->pmu && data->cfg->hci_phy_ctl_clear) {

-- 
2.53.0



