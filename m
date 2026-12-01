Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EFC606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Msw7aa2c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjiejBzJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ginRYwmj62vvdWooMjbKmozJmFfqiq4hh0P2XvXudU4=; b=Msw7aa2cNbne3dQPIp4+r4pY0h
	Z81WP5SvLUjXUTU/4EZQNBHvqjU8yjZDmZt3NDvY2Bkjhcdb3zFhhQReyLEkNG8gSaVxcrpmHZeW7
	PmsB9tQUBFFrz6dnYQNnZilLJVmkZbk7gFW/DilCC2VAUUXMGfI44TV7Cm9hzWxL8eljj16cxIuK5
	yqCkzBBoCj/VBjNsyCOh/KpyyTmS6cDhzHrUcdRVB/il0+bbZIzxJIJ6pebQ/7+8NdV90aGsZTGQb
	21xvkVT4+2KiQGf+uDVK2Pzt7dayBPot7mEkgu2s1Duo8oWwBftiBJSfmit/hMrewSQ2qSLEfsX+0
	1cWKK3nA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTSI-00000009Cs8-2o8k;
	Tue, 01 Dec 2026 19:23:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTSG-00000009CnY-18Af;
	Tue, 01 Dec 2026 19:23:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AE28F61B78;
	Tue,  1 Dec 2026 19:23:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153034;
	b=wourXLP4tmyq0N4c2vFBY/AuHVHvhoqgaBDoeb2YAbzZzE5zSxH/TQhmxQHpevlq9tgi
	 r05/QibZn+urucSwPGXeFQcARtdCQdpCh7AD5MXLhEXl3Zt8pN3KOw8tTaE/KCSdDrchs
	 KLANHunHyayb4m++E+uBeQY4UF5A9tPkcXk62Rhu3IpPoDwOt2GmgiKcwa128R3y2nztz
	 niQ3XZ5ihLifOOMqvhrxcyEc+0OdYSbmP4m3TuCwh5kHX4J9xD6qCVzjAAulNI4wnzdB4
	 2O71K5GQdFpef6fF85gLb3ZCXq5JMRLWB4udhwpPCfGwPMAOJ11DN5kNJJOQrKiL9Bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153034;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ginRYwmj62vvdWooMjbKmozJmFfqiq4hh0P2XvXudU4=;
	b=1FddxBRUEGo8E3MEjTbanOUCxEYYSfLzzmQysY9cOdJTOHOsp+7BHhCWsPVwtB7JAL4p
	 6jTyD9p8p139xD/xXag5TEkVsoqdQoWfWyDfbfn6DIYZ+EgwpvdbJyCSX1YbfXxB5wUqf
	 speC31o3Jn+ju8qZqAlEaBpcu3pi3++HDAjwZOZivjrixG1BDce4qi0sLZBny4BoY6Fg8
	 9WYx75hRiI4EN4OcFbXgx2bYyNEgNeHpO+g4ilznP80xhral9HVV7Wk1sF7LsQPYZuzlU
	 bGBn0lNfffNppFw7E0XwjG1zvlKo2ewYAVx2NfdTsL0h+UDIoiTwZED5ofQYy4AsfCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 75D4B1F000C1;
	Tue,  1 Dec 2026 19:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153034;
	bh=ginRYwmj62vvdWooMjbKmozJmFfqiq4hh0P2XvXudU4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mjiejBzJQAQBqS4S2uifzgLdSyCH//fr7Ib1Ou0IHK3mJkNKCVf1BceyoFBTnw69b
	 SWQz1wZKISDzGI5B6YOStwVV6cP6GVdU+YRpL/MVXXoLx6/ch26aaF1VHLoxIz/jQK
	 +f40NWwAvMxji5C9+88eqdL0MKHzPCoFEk6klRXTBSG64GlzxwAIIgT/l9JxxpwN1T
	 O1qBHeikcC1NmPCcTf+bsYWwUflCBxmDVYuhh6ONdxZ2WjP5QBH1bIw4/Pyy1b0sb7
	 wNzG4tU7wXpHpM6EGUbv2dDPbXzTUDQ8z+gpUdSovd3lwHGSPc7qhD0WWcd9crhnDc
	 hkxxu4rkslyIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBD054EFEA;
	Tue,  1 Dec 2026 19:23:38 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:23:36 +0400
Subject: [PATCH 5/6] ASoC: rockchip: rockchip_pdm: Fix unbalanced clk
 disable in remove
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-asoc-misc-v1-5-eda774714731@mbzuai.ac.ae>
References: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
To: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Sameer Pujar <spujar@nvidia.com>, 
 Liam Girdwood <lgirdwood@gmail.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-tegra@vger.kernel.org, 
 Wentao Liang <vulab@iscas.ac.cn>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153016; l=1397;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=udQq+DRU6zRewThOy2P14m7ln7Frw3nzQRgVnioaid0=;
 b=xzyUyGpbocKx9zlqaNzBscvWC0NYYL/bB9+YIU9LQt/+G/yTxpREmod0kUO8r2YSKPENcC/Ed
 yt0EthlV20kAKpR8QP+EB4ZJS2WfUwFS5iw2zvP5a3cRHHngONFUe7q
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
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
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

pdm->clk is enabled only by rockchip_pdm_runtime_resume() and disabled
by rockchip_pdm_runtime_suspend(). rockchip_pdm_remove() disables
runtime PM, calls rockchip_pdm_runtime_suspend() by hand if the device
is not suspended yet, and then calls clk_disable_unprepare(pdm->clk)
once more. The driver holds no enable on that clock at this point, so
every unbind disables and unprepares it one time too many. The clk core
warns that the clock is already disabled and already unprepared, unless
another consumer still has it enabled.

Drop the extra call. The clk_disable_unprepare(pdm->hclk) that follows
stays because it pairs with the clk_prepare_enable() in
rockchip_pdm_probe().

Fixes: fc05a5b22253 ("ASoC: rockchip: add support for pdm controller")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/rockchip/rockchip_pdm.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_pdm.c b/sound/soc/rockchip/rockchip_pdm.c
index a0a89f5bddd9..cc057b47b4d0 100644
--- a/sound/soc/rockchip/rockchip_pdm.c
+++ b/sound/soc/rockchip/rockchip_pdm.c
@@ -670,7 +670,6 @@ static void rockchip_pdm_remove(struct platform_device *pdev)
 	if (!pm_runtime_status_suspended(&pdev->dev))
 		rockchip_pdm_runtime_suspend(&pdev->dev);
 
-	clk_disable_unprepare(pdm->clk);
 	clk_disable_unprepare(pdm->hclk);
 }
 

-- 
Git-157)



