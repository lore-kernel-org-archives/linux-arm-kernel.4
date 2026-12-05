Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C344606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 11:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1bJ39ZFT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOGTESgi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eO1j2FtWSCVbD9NJCdTxj79Mo+/MV9LxO2+zNqPpEDc=; b=1bJ39ZFTFTVGzSZEqf+FkR1oO7
	DsRniV5jtju0K5jF04+PuNM/IyfjGSLGcLqmZ7fGIszjBtrLEyVU4ZCPby9VvCw2O3ilneOMHUjvl
	quY6vHhijUGxF1QGCxIg0xUUOlN74oI8lLPYFSN0/dXnTqevS30xc96M0F+wVVhyvqMEQmYdmQlO9
	oK/MI6zwfehM3gQ5Msj5rkxbCASHlKNHZVgIWBqYARUWefKdYzYISUFzI97DJc7KARGCWa2smDS6e
	hizskQ6Bl3JUI2C+Yx1NlJej2RGTlHRgbEoKj1VHZZOHthIToxw5ogDHdMPkDKQ5TqDt1A0iwN/mo
	G8jRs2/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoES-00000002Mmc-3jKS;
	Sat, 05 Dec 2026 11:47:12 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoER-00000002MmB-1cUu
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 11:47:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 854716123C;
	Sat,  5 Dec 2026 11:47:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723E21F00936;
	Sat,  5 Dec 2026 11:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796471230;
	bh=eO1j2FtWSCVbD9NJCdTxj79Mo+/MV9LxO2+zNqPpEDc=;
	h=From:To:Cc:Subject:Date;
	b=KOGTESgi+rhOFor3NbNlW/UDhnUqno2Gy6gPprCsZONhrwvueb3T/C4D+VHiXSQBv
	 DPIQi8yi4xsWJssbOyLWl3MvzEkBRLOgNLH0UuLvWWa0A8D9mmaGqiuOmrcOht2k0v
	 Jn33oMXMxZAuy0HJaWchlSECyrxgQhRLiWjqkRoyCy7aWuYzJ/FhetZMxDehKlQj5b
	 7yLLZcZ+baHIaxNSSSnZj6H279J1LDWbUwpH18D7p4pAxq9a80ivF7fpJxvenjKoaY
	 b+jotEmn6Go9ZpptOn8MYB43+M5HM6NEb0rQ/v0iLQXAzn5xCnMQ7EVt3dHkrZgQMw
	 OVPlkvtlBsjwg==
From: Chen-Yu Tsai <wens@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Paul Kocialkowski <paulk@sys-base.io>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v2] pinctrl: sunxi: Implement function_is_gpio
Date: Sat,  5 Dec 2026 19:46:58 +0800
Message-ID: <20261205114659.1111076-1-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Paul Kocialkowski <paulk@sys-base.io>

The function_is_gpio pinmux op allows the core to find out whether a
GPIO can be safely requested from a pinctrl property and requested as a
GPIO at the same time.

This is especially useful to request a GPIO with a particular drive
strength, which would otherwise not be possible on strict sunxi pin
controllers.

Match the "gpio_in" and "gpio_out" function names explicitly.

Signed-off-by: Paul Kocialkowski <paulk@sys-base.io>
[wens@kernel.org: Match explicit function names]
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Changes since v1:
- Match explicit function names
- Link to v1:
  https://lore.kernel.org/r/20260517171405.3697469-1-paulk@sys-base.io
---
 drivers/pinctrl/sunxi/pinctrl-sunxi.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
index bf4ec4665e2b..4c37769d4226 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
@@ -828,6 +828,15 @@ static int sunxi_pmx_get_func_groups(struct pinctrl_dev *pctldev,
 	return 0;
 }
 
+static bool sunxi_pmx_function_is_gpio(struct pinctrl_dev *pctldev,
+				       unsigned int function)
+{
+	struct sunxi_pinctrl *pctl = pinctrl_dev_get_drvdata(pctldev);
+	const char *name = pctl->functions[function].name;
+
+	return !strcmp(name, "gpio_in") || !strcmp(name, "gpio_out");
+}
+
 static void sunxi_pmx_set(struct pinctrl_dev *pctldev,
 				 unsigned pin,
 				 u8 config)
@@ -974,6 +983,7 @@ static const struct pinmux_ops sunxi_pmx_ops = {
 	.get_functions_count	= sunxi_pmx_get_funcs_cnt,
 	.get_function_name	= sunxi_pmx_get_func_name,
 	.get_function_groups	= sunxi_pmx_get_func_groups,
+	.function_is_gpio	= sunxi_pmx_function_is_gpio,
 	.set_mux		= sunxi_pmx_set_mux,
 	.gpio_set_direction	= sunxi_pmx_gpio_set_direction,
 	.request		= sunxi_pmx_request,
-- 
2.53.0


