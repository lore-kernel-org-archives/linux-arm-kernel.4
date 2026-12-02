Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA2C606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 07:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZRZ88ORw;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=UtY5TxU7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uIG1qjdX9WGvLiitFg5U72UTJwgN5GQPXQWB43oHcw4=; b=ZRZ88ORwegegOXM/hu3TkNU/V3
	CwyBPipZ0SSSGJ6IjOfV5cvxR8Wbx99tfxip9JRbGNcYtQJCgUqnaiDwKj7QIhCfDquTz6CvxcrmR
	/tGztvgRJ8EC2KNqxqsADnLFAqbikWMvHaeTlN+X7zKInxiT2QCR3sqWu552ubtddO7T3cOCr5hYn
	unYVBoNe5+e+sy4eP394uUQzcEUx9cHAXmIpqJnbAkYqzFlGWNh09O91c8TZLVxZCLkajB4QpDHtp
	UFHGNE9YMQ4XapYDjRAhKseZOaA+FyKEHtVzvELSjMtGYhtNd8R8XDZYVnpgH3H93f2uob1mqXn1i
	zERzg3Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYepO-0000000AWFH-1cV4;
	Wed, 02 Dec 2026 07:32:34 +0000
Received: from cmccmta6.chinamobile.com ([111.22.67.139])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYepG-0000000AWDA-47Bu;
	Wed, 02 Dec 2026 07:32:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=UtY5TxU7H8LaUx8c5xKWh3uNmILS4aIFzaCTjN0qUxrEhD1Q5pEaRErxbuQxovVZWpfoNHDiLx8Vi
	 aRv88tE2HpenYdymuK8WEEo5Nrp0ef1e3UZn6HNIt2a8pqTNsclgNK1+YCGDCqbmfdoOl4JYFeQMIA
	 R0MsiCdN/3tZXicA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b0fc97cff2-6a2d0;
	Wed, 02 Dec 2026 15:32:12 +0800 (CST)
X-RM-TRANSID: 2ee16b0fc97cff2-6a2d0
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from [198.18.0.98] (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b0fc97badd-3c77c;
	Wed, 02 Dec 2026 15:32:12 +0800 (CST)
X-RM-TRANSID: 2ee96b0fc97badd-3c77c
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: vkoul@kernel.org, linux-phy@lists.infradead.org
Cc: neil.armstrong@linaro.org, mani@kernel.org, heiko@sntech.de,
 p.zabel@pengutronix.de, ayaka@soulik.info, kishon@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, yana06070@163.com,
 sebastian.reichel@collabora.com
Subject: [PATCH v3] phy: rockchip-usb: fix reset control leak
Date: Wed, 02 Dec 2026 15:32:10 +0800
Message-ID: <20261202073210.a9da63275a6d9eff.patch@cmss.chinamobile.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_233228_144301_6E85DAE9 
X-CRM114-Status: GOOD (  11.24  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rockchip_usb_phy_init() acquires a reset control from each PHY child
node but never releases it on probe failure or driver detach.

The leaked exclusive control prevents a later probe from acquiring
the same reset. Since lookup errors are converted to NULL, subsequent
PHY reset calls silently skip the hardware reset.

Move the lookup after devm_phy_create() and use
devm_reset_control_get_exclusive() with the PHY device. Its firmware
node is the original PHY child node,
so this keeps the lookup on the same node and releases the control
when the PHY device is released. Keep the existing handling of lookup
errors.

Found during review of reset-control lifetimes.

Build-tested the driver object directly on x86_64 with W=1 and reset
support enabled. No ARM or hardware testing.

Fixes: 0f74ab59ce87 ("phy: rockchip-usb: use rockchip_usb_phy_reset to reset phy during wakeup")
Signed-off-by: Xia Yan <yanxia@cmss.chinamobile.com>

---

Changes in v3:
- Use devm_reset_control_get_exclusive() as suggested by Sebastian
  Reichel. This replaces the deprecated wrapper used in v2 and keeps
  the same exclusive reset semantics and device-managed lifetime.

Changes in v2:
- Drop the stable Cc as requested by Manivannan Sadhasivam.
- Get the reset through the PHY device after devm_phy_create(),
  replacing the custom reset_control_put() action from v1.

v2: https://lore.kernel.org/linux-phy/20261201082805.50160d227cb63d84.patch@cmss.chinamobile.com/
Review: https://lore.kernel.org/linux-phy/aw9loPglDzKaZI6u@venus/
v1: https://lore.kernel.org/linux-phy/20261115042640.426517-1-yanxia@cmss.chinamobile.com/

 drivers/phy/rockchip/phy-rockchip-usb.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-usb.c b/drivers/phy/rockchip/phy-rockchip-usb.c
index c5a2853a63d3..b61dffd1b7a6 100644
--- a/drivers/phy/rockchip/phy-rockchip-usb.c
+++ b/drivers/phy/rockchip/phy-rockchip-usb.c
@@ -218,10 +218,6 @@ static int rockchip_usb_phy_init(struct rockchip_usb_phy_base *base,
 		return -EINVAL;
 	}
 
-	rk_phy->reset = of_reset_control_get(child, "phy-reset");
-	if (IS_ERR(rk_phy->reset))
-		rk_phy->reset = NULL;
-
 	rk_phy->reg_offset = reg_offset;
 
 	rk_phy->clk = of_clk_get_by_name(child, "phyclk");
@@ -285,6 +281,11 @@ static int rockchip_usb_phy_init(struct rockchip_usb_phy_base *base,
 	}
 	phy_set_drvdata(rk_phy->phy, rk_phy);
 
+	rk_phy->reset = devm_reset_control_get_exclusive(&rk_phy->phy->dev,
+							 "phy-reset");
+	if (IS_ERR(rk_phy->reset))
+		rk_phy->reset = NULL;
+
 	rk_phy->vbus = devm_regulator_get_optional(&rk_phy->phy->dev, "vbus");
 	if (IS_ERR(rk_phy->vbus)) {
 		if (PTR_ERR(rk_phy->vbus) == -EPROBE_DEFER)

base-commit: 9a0dd2a09484e5ba45eb8e6ab58c0effe18703a3
-- 
2.43.0




