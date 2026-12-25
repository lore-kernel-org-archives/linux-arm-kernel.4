Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26A3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 14:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J2Db/6Li;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLsIe7kw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z4ARcMyEw7ec8jOJgFcHzYvfYqgUca7+KukF/DSLfQg=; b=J2Db/6LiTknpX7pdRisumNbaT4
	89eVIkyuaTAu4iPtmUOedWG/rdL1UoP8pHwtvmHb3iWSL7GJlyvgv4sI8cIAaeOuD7haPiiJLrVI1
	k+Q2Cca7UVtnXCzKCFRVgCUEqFqB3qHRODZ6LC+Jqx7A+g+RdVjYy/ox0bJuZdo9QIRJ62uzyGd2a
	3dL7j5wIlQJ+e04m50A9hjZ2y2dN1PZRR9FgVo76PXpo43Mx54icNQHMD0c4cwPaQ8UZDF9P7L/Hd
	1LzkgGvs8hrqNDLcD33q1iO1GzCwtJnrq3QeXluZP1oj3kk3toaGBOGFTWWES2CkcPA2B4lXz0kwQ
	avXr0RSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh61p-0000000GQo7-39pz;
	Fri, 25 Dec 2026 14:12:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh61n-0000000GQnR-23JS;
	Fri, 25 Dec 2026 14:12:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 42EB54435B;
	Fri, 25 Dec 2026 14:12:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798207935;
	b=M0YGWBU2qVMIeTcmQ8Jcpa0D5PpKUj7Vp22QOwmLj/LKSAhY8eT+XpUUgsfyDQCPd/Pt
	 ADQ9mR5RaqTsF/uKslStU3GrLoMOXmAJsgBRU+w+GloF743ZcYEBY9xPlo9gpv+cFdPE6
	 DGd4JKEl4ZKehVtvXPnPnZ0gURbWS2yFDFGzt/5fbD6AXl2LTbKsxQ0eSVEfDbW7aCNfh
	 cKZmv7aIb8bamLkEaq+MwCRznRQwKWZaOZdYNLydBqTZed4KPMfFINtPWme/L31zWgAvq
	 zXIWx01DYaZUuSFDpiEo/zcJUfDZMWSDPT6zjkGuzh+fsyt72Ezy+4FoS3v6QdhURiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207935;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z4ARcMyEw7ec8jOJgFcHzYvfYqgUca7+KukF/DSLfQg=;
	b=SyZZ/tQZN6qgnk5yOFodXqfDmLBtDQI+XBWcwZSLcyJnYOLHdSVaXxGkFhhQvZFziXwj
	 vMYxDDwBIgZNiwajMbo0ImgRvyYjCp7VvqXZyXEbQKgIuWibLQJuGwIW7mbmahqKwG3da
	 ii9+vd+mj+RDXHXHSUTysyzPA+KZYg7QMQMnbRKCiBVNCYAhe2TXtNkHa3JbRS3qxQ7lY
	 PU0gaKcLTLBGS0wEKnPjeosm6FbMCQ39FU6yhZhm1Nf01Iteug+O9uO7546ODJgf0DzSa
	 Le+VKJmREtNzLds3zyKfnjqFzW1tSSBZzr8F+ODXtEIhY4VydWjEilCoeskSzipxpxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 280B91F000DC;
	Fri, 25 Dec 2026 14:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798207935;
	bh=Z4ARcMyEw7ec8jOJgFcHzYvfYqgUca7+KukF/DSLfQg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SLsIe7kwjAI8R05WeZDuI8lrehhB/f+g4rdqDlh1q+D1PIkJxAknMgznudjRC/VXd
	 OVqxCocOSBC6Oz6r3gNtv/OVdiKBlTL+MkV1j+MvPPR2tEC2XZklCylZuwjdolhOUR
	 nUSbZiAdXSAc7Q5A811h3ScxQUPdF09NrmyxVyl165q6YWjx5+6iIYTkuG+u7REk9G
	 26sNS54m3939s5V7OcnoIYc6zJ64XuQcMaSsJ5J4febuo6OKNJCfEChOV0Wc6wFII2
	 JqzDZBDbAGlcYhCfl7tJoNaGvBY5TWOyxJWuPsVBblA/GllqMacySWjcmjZAsgKDK2
	 6mvqlyXUdu7lw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC067579B1;
	Fri, 25 Dec 2026 14:12:13 +0000 (UTC)
From: Bobek Brzeczyszczykiewicz via B4 Relay <devnull+admin.roadbobek.com@kernel.org>
Date: Sat, 26 Dec 2026 01:13:23 +1100
Subject: [PATCH v5 2/3] phy: sun4i-usb: Assert PHY resets in
 sun4i_usb_phy_probe()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-usb-sunxi-reset-fix-v5-2-e1f66b70555d@roadbobek.com>
References: <20261226-usb-sunxi-reset-fix-v5-0-e1f66b70555d@roadbobek.com>
In-Reply-To: <20261226-usb-sunxi-reset-fix-v5-0-e1f66b70555d@roadbobek.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798208001; l=1976;
 i=admin@roadbobek.com; s=20261117; h=from:subject:message-id;
 bh=Jk67JGfwsiTmSjZoKbf36Sv7TFnLCu1BtW4YMaWyuNw=;
 b=PZewTSu/pq8Qux6ST9vAPA7Jl/PVY8o811ZF/CSybtcRfoDKBW0zAGmn8CeBZIDy+Ql5jzkKw
 Nx8dmaZZLMtBWVrkQ83fMAc08yX0ZPGPY3jkfsvnNOMGLUc4rjnlUSO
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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



